#!/usr/bin/env bash
set -euo pipefail

# Resolve each lock independently because node IDs can change between updates.
echo '## Flake inputs'
echo
jq -sr '
  def inputs_by_name:
    . as $lock | .nodes[.root].inputs
    | with_entries(select(.value | type == "string")
        | .value = $lock.nodes[.value].locked);
  def revision: if . == null then "—" else "`\((.rev // .narHash // "unknown")[:8])`" end;
  (.[0] | inputs_by_name) as $old | (.[1] | inputs_by_name) as $new
  | [($old + $new | keys[]) as $name
     | $old[$name] as $a | $new[$name] as $b
     | select($a != $b)
     | (if $a == null then "Added"
        elif $b == null then "Removed"
        elif $a.type == "github" and $b.type == "github"
          and $a.owner == $b.owner and $a.repo == $b.repo
          and $a.rev and $b.rev and $a.rev != $b.rev
        then "[Compare](https://github.com/\($b.owner)/\($b.repo)/compare/\($a.rev)...\($b.rev))"
        else "Updated" end) as $change
     | "| \($name) | \($a | revision) | \($b | revision) | \($change) |"]
  | if length == 0 then "No direct input changes."
    else "| Input | Previous | Current | Changes |", "|---|---|---|---|", .[] end
' "$1" "$2"

printf '\n## System changes\n'
# Reserve space in the PR body for the input table and new warnings.
hosts=$(wc -l < "$3")
(( hosts > 0 ))
limit=$((48000 / hosts))
paste "$3" "$4" | while read -r host old new_host new; do
  if [[ $host != "$new_host" || -z $new ]]; then
    echo "Mismatched machine builds for $host and $new_host" >&2
    exit 1
  fi
  printf '\n<details>\n<summary>%s</summary>\n\n```text\n' "$host"
  nix store diff-closures "$old" "$new" | jq -Rrs --argjson limit "$limit" '
    gsub("\u001b\\[[0-9;]*m"; "") | rtrimstr("\n")
    | if length == 0 then "No package changes."
      elif length > $limit then .[:$limit] | sub("[^\n]*$"; "") + "… diff truncated"
      else . end'
  printf '```\n\n</details>\n'
done
