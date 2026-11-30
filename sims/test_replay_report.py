#!/usr/bin/env python3
"""Exercise the report runner against a tiny committed certificate registry."""
import contextlib
import hashlib
import io
import json
from pathlib import Path
import subprocess
import tempfile
import unittest

from replay_report import environment, registry, replay

FIXTURE = '''import sys
NAMES = ["first", "bad", "last"]
QUICK = ["first", "last"]
GRAPH_PACKING = ["bad"]
if __name__ == "__main__":
    print("fixture " + sys.argv[1])
    raise SystemExit(7 if sys.argv[1] == "bad" else 0)
'''


class ReportTest(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        (self.root / "sims").mkdir()
        (self.root / "sims/reproduce.py").write_text(FIXTURE, encoding="utf-8")
        for args in (["init", "-q"], ["add", "."],
                     ["-c", "user.name=Test", "-c", "user.email=test@example.invalid",
                      "commit", "-qm", "fixture"]):
            subprocess.run(["git", *args], cwd=self.root, check=True)

    def run_report(self, selection, keep_going=False):
        out = self.root / "report"
        with contextlib.redirect_stdout(io.StringIO()):
            rc = replay(self.root, selection, out, keep_going=keep_going)
        data = json.loads((out / "manifest.json").read_text())
        self.assertEqual(len(data["revision"]), 40)
        self.assertEqual(data["tracked_changes"], "")
        self.assertFalse((out / "manifest.tmp").exists())
        for r in data["results"]:
            if "log" in r:
                raw = (out / r["log"]).read_bytes()
                self.assertEqual(r["log_sha256"], hashlib.sha256(raw).hexdigest())
                self.assertIn(("fixture " + r["name"]).encode(), raw)
        return rc, data

    def test_group_pass(self):
        rc, data = self.run_report("quick")
        self.assertEqual(rc, 0)
        self.assertEqual(data["selected"], ["first", "last"])
        self.assertEqual([r["status"] for r in data["results"]], ["pass", "pass"])

    def test_fail_fast_preserves_unrun(self):
        rc, data = self.run_report("all")
        self.assertEqual(rc, 1)
        self.assertEqual([r["status"] for r in data["results"]], ["pass", "fail", "not-run"])
        self.assertEqual(data["results"][1]["exit_code"], 7)

    def test_continue_after_failure(self):
        rc, data = self.run_report("all", keep_going=True)
        self.assertEqual(rc, 1)
        self.assertEqual([r["status"] for r in data["results"]], ["pass", "fail", "pass"])

    def test_reject_unknown_and_existing_directory(self):
        out = self.root / "report"
        with self.assertRaises(ValueError):
            replay(self.root, "unknown", out)
        self.assertFalse(out.exists())
        out.mkdir()
        with self.assertRaises(FileExistsError):
            replay(self.root, "first", out)

    def test_dirty_status_preserves_index_column(self):
        path = self.root / "sims/reproduce.py"
        path.write_text(FIXTURE + "\n# changed\n", encoding="utf-8")
        self.assertEqual(environment(self.root)["tracked_changes"], " M sims/reproduce.py")

    def test_registry_reuses_existing_names(self):
        names, groups = registry(self.root)
        self.assertEqual(groups["all"], names)
        self.assertEqual(groups["graph-packing"], ["bad"])


if __name__ == "__main__":
    unittest.main()
