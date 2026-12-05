#!/usr/bin/env python3
"""Offline strict statement-audit regressions; opt in to the pinned real Lean."""
import json
import os
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

from audit_lean_axioms import blob_sha
from audit_lean_statements import check_markers, generate, parse_statements, strict_audit


def diagnostic(line, data, severity="information"):
    return json.dumps({"pos": {"line": line}, "severity": severity, "data": data}).encode() + b"\n"


class StatementTests(unittest.TestCase):
    def test_validate_and_generate(self):
        statements = parse_statements(b'{"N.a":"True", "N.b":"forall n : Nat,\\n n = n"}')
        text, lines = generate(statements)
        self.assertIn(b"#sniper_statement N.a : (\n  True\n)", text)
        self.assertIn(b"#sniper_statement N.b : (\n  forall n : Nat,\n   n = n\n)", text)
        for line, marker in lines.items():
            self.assertIn(marker.split()[-1].encode(), text.splitlines()[line - 1])
        log = b"".join(diagnostic(line, marker) for line, marker in lines.items())
        check_markers(log, lines)
        for bad in (b"", log + log, log + diagnostic(1, "error", "error"), log + b"not json\n",
                    diagnostic(1, next(iter(lines.values()))), log + diagnostic(1, "SNIPER_STATEMENT_OK Fake")):
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                check_markers(bad, lines)

    def test_reject_bad_input(self):
        for bad in (b"{}", b"[]", b'{"N.a":"True","N.a":"False"}', b'{"bad name":"True"}',
                    b'{"N.a":1}', b'{"N.a":" "}', b'{"N.a":"\\u0000"}', b"x" * 65537):
            with self.subTest(bad=bad[:100]), self.assertRaises(ValueError):
                parse_statements(bad)

    def test_bad_pin_precedes_any_audit(self):
        with tempfile.TemporaryDirectory() as tmp:
            source = Path(tmp) / "proof.lean"
            source.write_text("theorem a : True := True.intro\n")
            out = Path(tmp) / "out"
            with patch("audit_lean_statements.audit") as audit, self.assertRaises(ValueError):
                strict_audit(source, b'{"a":"True"}', out, expected_blob="0" * 40)
            audit.assert_not_called()
            self.assertFalse(out.exists())


@unittest.skipUnless(os.environ.get("SNIPER_LEAN_STATEMENT_LIVE") == "1", "requires pinned Lean")
class LiveStatementTests(unittest.TestCase):
    def test_real_kernel_and_statement_distinctions(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            source = root / "proof.lean"
            source.write_text("""import Std
namespace Sample
theorem exactProof (n : Nat) : n + 0 = n := Nat.add_zero n
def proofDef : True := True.intro
theorem polyProof (a : Type u) (x : a) : x = x := rfl
axiom extra : False
theorem usesExtra : False := extra
end Sample
""", encoding="utf-8")
            pin = blob_sha(source.read_bytes())
            cases = [
                ("correct", {"Sample.exactProof": "forall n : Nat, n = n"}, 0, "statements-match-within-allowlist"),
                ("wrong", {"Sample.exactProof": "forall n : Nat, n + 1 = n"}, 1, "statement-check-failed-or-input-changed"),
                ("imported", {"Nat.add_zero": "forall n : Nat, n + 0 = n"}, 1, "statement-check-failed-or-input-changed"),
                ("definition", {"Sample.proofDef": "True"}, 1, "statement-check-failed-or-input-changed"),
                ("polymorphic", {"Sample.polyProof": "forall (a : Type) (x : a), x = x"}, 1, "statement-check-failed-or-input-changed"),
                ("outside", {"Sample.usesExtra": "False"}, 2, "statements-match-outside-allowlist"),
                ("multi", {"Sample.exactProof": "forall n : Nat,\n n + 0 = n", "Sample.usesExtra": "False"}, 2, "statements-match-outside-allowlist"),
            ]
            for label, statements, code, status in cases:
                with self.subTest(label=label):
                    out = root / label
                    result = strict_audit(source, json.dumps(statements).encode(), out, expected_blob=pin,
                                          allow=["propext", "Classical.choice", "Quot.sound"])
                    self.assertEqual(result, code)
                    self.assertEqual(json.loads((out / "manifest.json").read_text())["status"], status)
                    named = json.loads((out / "named-audit/manifest.json").read_text())
                    self.assertEqual(named["kernel_replay"]["status"], "pass")
                    if label in {"wrong", "imported", "definition", "polymorphic"}:
                        # The former named audit accepts these as declarations;
                        # exact statement checking must independently reject them.
                        self.assertEqual(named["status"], "audited-within-allowlist")


if __name__ == "__main__":
    unittest.main()
