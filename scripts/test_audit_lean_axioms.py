#!/usr/bin/env python3
"""Offline regression tests for exact-source axiom audit (no Lean required)."""
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

from audit_lean_axioms import audit, blob_sha, parse_audit
from test_lean_missing_name_hints import HintsTests  # included in existing audit test suite


def diagnostic(line, data, severity="information"):
    return json.dumps({"pos": {"line": line}, "severity": severity, "data": data}).encode() + b"\n"


def report():
    return (diagnostic(2, "A.clean : True") + diagnostic(3, "'A.clean' does not depend on any axioms") +
            diagnostic(4, "A.native : True") + diagnostic(5, "'A.native' depends on axioms: [propext, A.native._native.native_decide.ax_1_1]"))


class ParseTests(unittest.TestCase):
    def test_explicit_native_dependency(self):
        rows = parse_audit(report(), ["A.clean", "A.native"], {"propext"})
        self.assertEqual(rows[0]["axioms"], [])
        self.assertEqual(rows[1]["outside_allowlist"], ["A.native._native.native_decide.ax_1_1"])
        self.assertEqual(rows[1]["type_diagnostic"], "A.native : True")

    def test_reject_incomplete_ambiguous_or_unrecognized(self):
        variants = [b"", b"not JSON\n", report() + diagnostic(2, "extra"),
                    report() + diagnostic(6, "error", "error"),
                    report().replace(b"'A.native'", b"'Other.native'"),
                    report().replace(b"propext, A.native._native.native_decide.ax_1_1", b"propext, propext"),
                    report().replace(b"propext, A.native._native.native_decide.ax_1_1", b"unparsed axiom")]
        for raw in variants:
            with self.subTest(raw=raw), self.assertRaises(ValueError):
                parse_audit(raw, ["A.clean", "A.native"], set())


class RunnerTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.root = Path(self.tmp.name)
        self.source = self.root / "proof.lean"
        self.data = b"import Std\ntheorem a : True := True.intro\n"
        self.source.write_bytes(self.data)
        self.out = self.root / "out"

    def test_preconditions_before_output(self):
        for names, kwargs in [(["A.clean\n#eval 0"], {}), (["A.clean", "A.clean"], {}),
                              (["A.clean"], {"expected_blob": "0" * 40})]:
            with self.subTest(names=names, kwargs=kwargs), self.assertRaises(ValueError):
                audit(self.source, names, self.out, **kwargs)
            self.assertFalse(self.out.exists())

    def fake_execute(self, lean, args, out, log_name, timeout):
        if log_name == "compile.log":
            self.assertEqual((out / "SniperAuditSource.lean").read_bytes(), self.data)
            (out / "SniperAuditSource.olean").write_bytes(b"mock compiled artifact")
            (out / log_name).write_bytes(b"")
        else:
            self.assertEqual((out / "SniperAxiomAudit.lean").read_text(),
                             "import SniperAuditSource\n#check @A.clean\n#print axioms A.clean\n#check @A.native\n#print axioms A.native\n")
            (out / log_name).write_bytes(report())
        return {"status": "pass", "exit_code": 0, "log": log_name}

    def invoke(self, allow):
        with patch("audit_lean_axioms.subprocess.check_output", return_value="Lean (version 4.36.0-rc2, fake)"), \
             patch("audit_lean_axioms.execute", side_effect=self.fake_execute):
            code = audit(self.source, ["A.clean", "A.native"], self.out,
                         expected_blob=blob_sha(self.data), allow=allow)
        return code, json.loads((self.out / "manifest.json").read_text())

    def test_expanded_named_audit_one_compile_all_diagnostics(self):
        names = [f"n{i}" for i in range(32)]
        with self.assertRaises(ValueError):
            audit(self.source, names + ["overflow"], self.out)
        self.assertFalse(self.out.exists())
        def fake(lean, args, out, log_name, timeout):
            if log_name == "compile.log":
                (out / "SniperAuditSource.olean").write_bytes(b"mock compiled artifact")
                raw = b""
            else:
                self.assertEqual(log_name, "audit.log")
                self.assertEqual((out / "SniperAxiomAudit.lean").read_text(),
                                 "import SniperAuditSource\n" + "".join(
                                     f"#check @{n}\n#print axioms {n}\n" for n in names))
                raw = b"".join(diagnostic(2+2*i, f"{n} : True") +
                               diagnostic(3+2*i, f"'{n}' does not depend on any axioms")
                               for i, n in enumerate(names))
                raw = raw.replace(b"'n31' does not depend on any axioms",
                                  b"'n31' depends on axioms: [Unexpected.ax]")
            (out / log_name).write_bytes(raw)
            return {"status": "pass", "exit_code": 0}
        with patch("audit_lean_axioms.subprocess.check_output", return_value="Lean (version 4.36.0-rc2, fake)"), \
             patch("audit_lean_axioms.execute", side_effect=fake) as execute:
            self.assertEqual(audit(self.source, names, self.out), 2)
        self.assertEqual(execute.call_count, 2)
        record = json.loads((self.out / "manifest.json").read_text())
        self.assertEqual([r["declaration"] for r in record["results"]], names)
        self.assertEqual(record["results"][-1]["outside_allowlist"], ["Unexpected.ax"])

    def test_success_and_outside_allowlist(self):
        code, manifest = self.invoke(["propext"])
        self.assertEqual(code, 2)
        self.assertEqual(manifest["status"], "audited-outside-allowlist")
        self.assertEqual(manifest["source_blob"], blob_sha(self.data))
        self.assertEqual(manifest["results"][1]["outside_allowlist"], ["A.native._native.native_decide.ax_1_1"])

    def test_explicit_allowlist(self):
        code, manifest = self.invoke(["propext", "A.native._native.native_decide.ax_1_1"])
        self.assertEqual(code, 0)
        self.assertEqual(manifest["status"], "audited-within-allowlist")

    def test_unknown_names_keep_failure_and_add_navigation(self):
        names = ["good", "hidden"]
        def fake(lean, args, out, log_name, timeout):
            if log_name == "compile.log":
                (out / "SniperAuditSource.olean").write_bytes(b"mock compiled artifact")
                (out / log_name).write_bytes(b"")
            elif log_name == "audit.log":
                (out / log_name).write_bytes(diagnostic(2, "Unknown identifier `good`", "error") +
                                             diagnostic(5, "Unknown constant `hidden`", "error"))
                return {"status": "fail", "exit_code": 1}
            else:
                self.assertEqual(log_name, "name-hints.log")
                self.assertEqual(timeout, 20)
                rows = [{"requested": "good", "count": 2, "matches": ["A.good", "B.good"]},
                        {"requested": "hidden", "count": 0, "matches": []}]
                (out / log_name).write_bytes(b"".join(diagnostic(7, "SNIPER_NAME_HINT " + json.dumps(row)) for row in rows))
            return {"status": "pass", "exit_code": 0}
        with patch("audit_lean_axioms.subprocess.check_output", return_value="Lean (version 4.36.0-rc2, fake)"), \
             patch("audit_lean_axioms.execute", side_effect=fake):
            self.assertEqual(audit(self.source, names, self.out), 1)
        record = json.loads((self.out / "manifest.json").read_text())
        self.assertEqual(record["status"], "audit-failed-or-input-changed")
        self.assertEqual(record["declarations"], names)
        self.assertEqual(record["results"], [])
        self.assertEqual(record["name_hints"]["status"], "navigation-only")
        self.assertEqual(record["name_hints"]["rows"][0]["matches"], ["A.good", "B.good"])
        self.assertEqual(record["name_hints"]["rows"][1]["count"], 0)

    def test_failed_compile_not_audit(self):
        with patch("audit_lean_axioms.subprocess.check_output", return_value="Lean (version 4.36.0-rc2, fake)"), \
             patch("audit_lean_axioms.execute", return_value={"status": "timeout"}) as execute:
            self.assertEqual(audit(self.source, ["A.clean"], self.out), 1)
        self.assertEqual(execute.call_count, 1)
        record = json.loads((self.out / "manifest.json").read_text())
        self.assertEqual(record["status"], "compile-failed-or-source-changed")
        self.assertEqual(record["results"], [])


if __name__ == "__main__":
    unittest.main()
