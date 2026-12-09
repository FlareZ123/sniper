"""Offline regression tests for transported Lean sources and replay evidence."""
import base64
import hashlib
import json
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest.mock import patch

import replay_lean as runner

NAME = "problems/a/sims/check.lean"
SOURCE = "example : True := True.intro\n-- unicode: \u03b1\n".encode()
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
        data = {"schema": runner.BUNDLE_SCHEMA, "repository": runner.BUNDLE_REPO,
                "revision": REV, "files": [entry()] if files is None else files}
        data.update(changes)
        self.bundle.write_text(json.dumps(data), encoding="utf-8")
        return self.bundle

    def test_exact_unicode_source_and_git_hash(self):
        rev, sources, pins, raw = runner.load_bundle(self.write())
        self.assertEqual(rev, REV)
        self.assertEqual(sources, {NAME: SOURCE})
        self.assertEqual(pins, {NAME: entry()["blob_sha"]})
        self.assertEqual(raw, self.bundle.read_bytes())

    def test_bad_metadata_and_transfer_fail_closed(self):
        bad = [[], [entry(), entry()], [entry("problems/a/../x.lean")],
               [entry(NAME + "\n")], [entry(), entry("problems/b/x.lean")],
               [entry("problems/a/x.lean"), entry("problems/a/x.lean/y.lean")],
               [dict(entry(), blob_sha="2"*40)], [dict(entry(), size=1)],
               [dict(entry(), content_base64="?bad")], [dict(entry(), size=True)],
               [entry(content=b"\xff")], [entry(content=b"x"*8001)],
               [entry(content=b"version https://git-lfs.github.com/spec/v1\n")],
               [entry(content=b"x"*5000), entry("problems/a/y.lean", b"x"*4000)]]
        for files in bad:
            with self.subTest(files=str(files)[:150]), self.assertRaises(ValueError):
                runner.load_bundle(self.write(files))
        for changes in ({"repository": "other/repo"}, {"revision": "main"}, {"schema": 1}):
            with self.subTest(changes=changes), self.assertRaises(ValueError):
                runner.load_bundle(self.write(**changes))

    def test_runner_uses_no_git_and_preserves_input(self):
        self.write()
        def fake_run(args, **kw):
            self.assertEqual(args, ["lean", "--json", "--error=hasSorry", NAME])
            self.assertEqual((kw["cwd"] / NAME).read_bytes(), SOURCE)
            kw["stdout"].write(b"diagnostic\n")
            return subprocess.CompletedProcess(args, 0)
        argv = ["replay_lean.py", "--bundle", str(self.bundle), "--out", str(self.out)]
        with patch("sys.argv", argv), patch.object(runner, "git", side_effect=AssertionError("no Git")), \
             patch.object(runner.subprocess, "check_output", return_value="Lean (version 4.36.0-rc2, fake)"), \
             patch.object(runner.subprocess, "run", side_effect=fake_run):
            self.assertEqual(runner.main(), 0)
        manifest = json.loads((self.out / "manifest.json").read_text())
        self.assertEqual(manifest["revision"], REV)
        self.assertIsNone(manifest["tracked_changes"])
        self.assertEqual(manifest["source_blobs"], {NAME: entry()["blob_sha"]})
        self.assertEqual(manifest["results"][0]["status"], "pass")
        self.assertEqual(manifest["bundle_sha256"], runner.digest(self.bundle))
        self.assertEqual((self.out / "bundle.json").read_bytes(), self.bundle.read_bytes())
        self.assertEqual(manifest["results"][0]["sha256"], hashlib.sha256(SOURCE).hexdigest())

    def test_mutation_before_replay_is_not_executed(self):
        self.out.mkdir()
        source = self.root / NAME
        source.parent.mkdir(parents=True)
        source.write_bytes(b"changed")
        with patch.object(runner.subprocess, "run", side_effect=AssertionError("must not execute")):
            self.assertEqual(runner.run_replays("lean", [NAME], self.out, 1, {}, root=self.root,
                                               expected_hashes={NAME: hashlib.sha256(SOURCE).hexdigest()}), 1)
        self.assertEqual(json.loads((self.out / "manifest.json").read_text())["results"][0]["status"], "source-changed")


if __name__ == "__main__":
    unittest.main()
