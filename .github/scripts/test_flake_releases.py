import unittest

from flake_releases import latest, pins, replace_pin


class ReleaseTests(unittest.TestCase):
    def test_only_root_versions(self):
        lock = {
            "root": "root",
            "nodes": {
                "root": {"inputs": {"foo": "foo_2", "bar": "bar", "alias": ["foo"]}},
                "foo_2": {"original": dict(type="github", owner="a", repo="b", ref="v1.0.0")},
                "bar": {"original": dict(type="github", ref="master")},
                "nested": {"original": dict(type="github", ref="v2.0.0")},
            },
        }
        self.assertEqual(dict(pins(lock)), {"foo": ("a/b", "v1.0.0")})

    def test_numeric_order_and_stability(self):
        self.assertEqual(latest("v1.0.0", ["v1.10.0", "v1.9.0", "v2.0.0-rc1"]), "v1.10.0")
        self.assertEqual(latest("v2.0.0", ["v1.0.0", "2.0.0"]), "v2.0.0")
        self.assertEqual(latest("v1.0.0", []), "v1.0.0")

    def test_preserve_url_style_and_require_unique_match(self):
        for prefix in ["", "?ref="]:
            source = f'url = "github:a/b/{prefix}v1.0.0";'
            self.assertEqual(
                replace_pin(source, "a/b", "v1.0.0", "v2.0.0"),
                source.replace("v1.0.0", "v2.0.0"),
            )
            for invalid in ["", source * 2]:
                with self.assertRaises(ValueError):
                    replace_pin(invalid, "a/b", "v1.0.0", "v2.0.0")
