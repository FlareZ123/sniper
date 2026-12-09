#!/usr/bin/env python3
"""Offline regressions; opt into real Lean tests with SNIPER_LEAN_KERNEL_LIVE=1."""
import json
import os
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

from audit_lean_axioms import audit, compiled_hashes, kernel_recheck, MODULE


class KernelReplayTests(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)
        self.source = self.root / "proof.lean"
        self.source.write_text("theorem clean : True := True.intro\n")
        self.out = self.root / "out"

    def fake_execute(self, lean, args, out, log_name, timeout):
        if log_name == "compile.log":
            (out / (MODULE + ".olean")).write_bytes(b"public")
            (out / (MODULE + ".olean.private")).write_bytes(b"private")
        else:
            self.assertEqual(log_name, "audit.log")
            (out / log_name).write_text(
                json.dumps({"pos": {"line": 2}, "severity": "information", "data": "clean : True"}) + "\n" +
                json.dumps({"pos": {"line": 3}, "severity": "information",
                            "data": "'clean' does not depend on any axioms"}) + "\n")
        return {"status": "pass", "log": log_name, "exit_code": 0}

    def run_audit(self, kernel):
        with patch("audit_lean_axioms.subprocess.check_output", return_value="Lean (version 4.36.0-rc2, fake)"), \
             patch("audit_lean_axioms.execute", side_effect=self.fake_execute) as execute, \
             patch("audit_lean_axioms.kernel_recheck", side_effect=kernel):
            code = audit(self.source, ["clean"], self.out, kernel_replay=True)
        record = json.loads((self.out / "manifest.json").read_text())
        return code, record, execute.call_count

    def test_pass_requires_both_replay_and_named_audit(self):
        code, record, calls = self.run_audit(lambda *args: {"status": "pass"})
        self.assertEqual((code, calls), (0, 2))
        self.assertEqual(record["kernel_replay"]["status"], "pass")
        self.assertEqual(record["status"], "audited-within-allowlist")
        self.assertEqual(record["olean_parts_sha256"], compiled_hashes(self.out))
        self.assertIn(MODULE + ".olean.private", record["olean_parts_sha256"])

    def test_failed_or_timed_out_kernel_does_not_audit(self):
        for status in ("fail", "timeout", "error"):
            with self.subTest(status=status):
                self.out = self.root / status
                code, record, calls = self.run_audit(lambda *args: {"status": status})
                self.assertEqual((code, calls), (1, 1))
                self.assertEqual(record["status"], "kernel-replay-failed-or-input-changed")
                self.assertIsNone(record["audit"])
                self.assertEqual(record["results"], [])

    def test_private_part_change_fails_closed(self):
        def change(lean, out, timeout):
            (out / (MODULE + ".olean.private")).write_bytes(b"changed")
            return {"status": "pass"}
        code, record, calls = self.run_audit(change)
        self.assertEqual((code, calls), (1, 1))
        self.assertEqual(record["status"], "kernel-replay-failed-or-input-changed")

    def test_missing_checker_is_not_pass(self):
        self.out.mkdir()
        with patch("audit_lean_axioms.shutil.which", return_value=str(self.root / "lean")):
            result = kernel_recheck("lean", self.out, 1)
        self.assertEqual(result["status"], "error")


@unittest.skipUnless(os.environ.get("SNIPER_LEAN_KERNEL_LIVE") == "1", "requires explicit pinned Lean runtime")
class LiveKernelReplayTests(unittest.TestCase):
    def test_split_module_and_intentionally_invalid_declaration(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            good = root / "Good.lean"
            good.write_text("module\npublic import Std\npublic theorem clean : True := True.intro\n"
                            "private theorem hidden : True := True.intro\n")
            self.assertEqual(audit(good, ["clean"], root / "good", kernel_replay=True), 0)
            good_record = json.loads((root / "good" / "manifest.json").read_text())
            self.assertEqual(good_record["kernel_replay"]["status"], "pass")
            self.assertIn(MODULE + ".olean.private", good_record["olean_parts_sha256"])
            # This deliberately ill-typed fixture is not a mathematical theorem.
            bad = root / "Bad.lean"
            bad.write_text("import Lean\nopen Lean Elab Command\nset_option debug.skipKernelTC true\n"
                           "run_cmd do\n  liftCoreM <| Lean.addDecl (.thmDecl {name := `invalidFalse, "
                           "levelParams := [], type := mkConst ``False, value := mkConst ``True.intro})\n")
            # Axiom enumeration alone cannot distinguish this invalid declaration.
            self.assertEqual(audit(bad, ["invalidFalse"], root / "unchecked"), 0)
            self.assertEqual(audit(bad, ["invalidFalse"], root / "checked", kernel_replay=True), 1)
            bad_record = json.loads((root / "checked" / "manifest.json").read_text())
            self.assertEqual(bad_record["compile"]["status"], "pass")
            self.assertEqual(bad_record["kernel_replay"]["status"], "fail")
            self.assertIn("declaration type mismatch", (root / "checked" / "kernel.log").read_text())
            self.assertEqual(bad_record["results"], [])


if __name__ == "__main__":
    unittest.main()
