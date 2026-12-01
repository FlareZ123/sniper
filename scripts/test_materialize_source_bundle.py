"""Offline regression tests; no checkout, network, or source execution."""
import base64
import hashlib
import json
from pathlib import Path
import tempfile
import unittest
import materialize_source_bundle as m

NAME = "problems/a/sims/check.py"
SOURCE = "# alpha: \u03b1\r\nraise RuntimeError('must never execute')\r\n".encode()
REV = "1" * 40


def entry(name=NAME, content=SOURCE):
    return {"path": name, "blob_sha": hashlib.sha1(f"blob {len(content)}\0".encode() + content).hexdigest(),
            "size": len(content), "content_base64": base64.b64encode(content).decode()}


class BundleTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        self.bundle = self.root / "bundle.json"
        self.out = self.root / "out"

    def write(self, files=None, **changes):
        data = {"schema": m.SCHEMA, "repository": m.REPOSITORY, "revision": REV,
                "files": [entry()] if files is None else files}
        data.update(changes)
        self.bundle.write_text(json.dumps(data), encoding="utf-8")
        return self.bundle

    def test_exact_bytes_and_no_execution(self):
        self.write([entry(), entry("problems/a/im-results/data.json", b"{}\n")])
        manifest = m.materialize(self.bundle, self.out)
        self.assertEqual((self.out / "sources" / NAME).read_bytes(), SOURCE)
        self.assertEqual((self.out / "bundle.json").read_bytes(), self.bundle.read_bytes())
        self.assertEqual(manifest["files"][NAME]["blob_sha"], entry()["blob_sha"])
        self.assertEqual(manifest["files"][NAME]["sha256"], hashlib.sha256(SOURCE).hexdigest())
        self.assertEqual(manifest["execution"], "not-run")
        self.assertEqual(json.loads((self.out / "manifest.json").read_text()), manifest)
        with self.assertRaises(FileExistsError):
            m.materialize(self.bundle, self.out)

    def test_invalid_bundles_never_create_output(self):
        bad = [[], [entry(), entry()], [entry("problems/a/../escape.py")],
               [entry(NAME + "\n")], [entry(), entry("problems/b/x.py")],
               [entry("problems/a/x"), entry("problems/a/x/y")],
               [dict(entry(), blob_sha="2"*40)], [dict(entry(), size=True)],
               [dict(entry(), content_base64="?bad")], [entry(content=b"\xff")],
               [entry(content=b"\x00")], [entry(content=b"version https://git-lfs.github.com/spec/v1\n")],
               [entry(content=b"x"*5000), entry("problems/a/y", b"x"*4000)]]
        for files in bad:
            with self.subTest(files=str(files)[:100]), self.assertRaises(ValueError):
                m.materialize(self.write(files), self.out)
            self.assertFalse(self.out.exists())
        for changes in ({"repository": "other/repo"}, {"revision": "main"}, {"schema": 1}):
            with self.subTest(changes=changes), self.assertRaises(ValueError):
                m.materialize(self.write(**changes), self.out)
            self.assertFalse(self.out.exists())

    def test_duplicate_json_keys(self):
        self.bundle.write_text('{"schema":1,"schema":2}', encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "duplicate JSON key"):
            m.materialize(self.bundle, self.out)
        self.assertFalse(self.out.exists())


if __name__ == "__main__":
    unittest.main()
