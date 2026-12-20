"""Discover versioned root inputs and prepare one release update."""

import json
import os
import re
import subprocess
import sys
from pathlib import Path


def version(tag):
    match = re.fullmatch(r"v?(\d+)\.(\d+)\.(\d+)", tag)
    return tuple(map(int, match.groups())) if match else None


def pins(lock):
    nodes = lock["nodes"]
    for name, key in nodes[lock["root"]]["inputs"].items():
        if not isinstance(key, str):  # follows
            continue
        source = nodes[key].get("original", {})
        if source.get("type") == "github" and version(source.get("ref", "")):
            yield name, (f"{source['owner']}/{source['repo']}", source["ref"])


def latest(current, tags):
    return max([current] + [tag for tag in tags if version(tag)], key=version)


def replace_pin(source, repo, old, new):
    pattern = rf'("github:{re.escape(repo)}/(?:\?ref=)?){re.escape(old)}"'
    updated, count = re.subn(pattern, lambda m: m[1] + new + '"', source)
    if count != 1:
        raise ValueError(f"Expected one URL for {repo} at {old}, found {count}")
    return updated


def main():
    inputs = dict(pins(json.loads(Path("flake.lock").read_text())))
    if len(sys.argv) == 1:
        print(json.dumps(list(inputs)))
        return

    repo, old = inputs[sys.argv[1]]
    tags = subprocess.check_output(
        [
            "gh", "api", "--paginate", f"repos/{repo}/releases?per_page=100",
            "--jq", ".[] | select(.draft == false and .prerelease == false) | .tag_name",
        ],
        text=True,
    ).splitlines()
    new = latest(old, tags)
    if version(new) <= version(old):
        print(f"{repo} has no newer stable release than {old}")
        return

    flake = Path("flake.nix")
    flake.write_text(replace_pin(flake.read_text(), repo, old, new))
    with open(os.environ["GITHUB_OUTPUT"], "a") as output:
        print(f"repo={repo}\nold={old}\nnew={new}", file=output)


if __name__ == "__main__":
    main()
