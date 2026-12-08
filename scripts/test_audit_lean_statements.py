#!/usr/bin/env python3
"""Offline strict statement-audit regressions; opt in to the pinned real Lean."""
import json
import os
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

from audit_lean_axioms import blob_sha
from audit_lean_statements import (check_markers, generate, parse_statements, strict_audit,
                                   parse_dependency_markers, validate_inventory)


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

    def test_dependency_markers_and_graphs(self):
        empty = {"direct": [], "nodes": {}, "frontier": []}
        graph = {"direct": ["A"], "nodes": {
            "A": {"kind": "definition", "local_edges": ["B"]},
            "B": {"kind": "inductive", "local_edges": ["A"]},
        }, "frontier": []}
        row = {"declaration": "N.a", "source": graph, "reviewer": empty}
        log = diagnostic(8, "SNIPER_STATEMENT_DEPS " + json.dumps(row))
        locations = {8: "SNIPER_STATEMENT_OK N.a"}
        self.assertEqual(parse_dependency_markers(log, locations),
                         {"N.a": {"source": graph, "reviewer": empty}})
        for bad in (b"", log + log, diagnostic(7, "SNIPER_STATEMENT_DEPS " + json.dumps(row)),
                    diagnostic(8, "SNIPER_STATEMENT_DEPS " + json.dumps({**row, "declaration": "N.b"}))):
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                parse_dependency_markers(bad, locations)
        for bad in ({**graph, "frontier": ["C"]}, {**graph, "direct": ["A", "A"]},
                    {**graph, "direct": []}, {**graph, "nodes": {"A": graph["nodes"]["A"]}},
                    {**graph, "nodes": {"A": {"kind": [], "local_edges": []}}}):
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                validate_inventory(bad)
        bounded = {"direct": ["n0"], "nodes": {
            f"n{i}": {"kind": "definition", "local_edges": [f"n{i+1}"]} for i in range(256)
        }, "frontier": ["n256"]}
        validate_inventory(bounded)
        with self.assertRaises(ValueError):
            validate_inventory({**bounded, "frontier": []})

    def test_reject_bad_input(self):
        for bad in (b"{}", b"[]", b'{"N.a":"True","N.a":"False"}', b'{"bad name":"True"}',
                    b'{"N.a":1}', b'{"N.a":" "}', b'{"N.a":"\\u0000"}', b"x" * 65537):
            with self.subTest(bad=bad[:100]), self.assertRaises(ValueError):
                parse_statements(bad)

    def test_explicit_universes_and_marker_locations(self):
        statements = parse_statements(json.dumps({
            "N.poly": {"universes": ["u", "v"], "proposition": "forall (A : Sort u) (B : Sort v), True"},
            "N.mono": "True",
            "N.other": {"universes": ["u"], "proposition": "forall (A : Type u), True"},
        }).encode())
        text, lines = generate(statements)
        self.assertIn(b"section\nuniverse u v\n#sniper_statement_poly N.poly (u v) : (", text)
        self.assertIn(b"section\nuniverse u\n#sniper_statement_poly N.other (u) : (", text)
        self.assertEqual(text.count(b"\nend\n"), 2)
        for line, marker in lines.items():
            self.assertIn(marker.split()[-1].encode(), text.splitlines()[line - 1])
        check_markers(b"".join(diagnostic(line, marker) for line, marker in lines.items()), lines)

    def test_explicit_empty_universes_equals_monomorphic_string(self):
        legacy = parse_statements(b'{"N.a":"True"}')
        explicit = parse_statements(b'{"N.a":{"universes":[],"proposition":"True"}}')
        self.assertEqual(generate(legacy), generate(explicit))
        self.assertIn(b"#sniper_statement N.a : (", generate(explicit)[0])

    def test_invalid_universe_records(self):
        bad_levels = [None, "u", ["u", "u"], ["u.v"], ["_"], ["u\nend"], [1],
                      [f"u{i}" for i in range(17)]]
        for levels in bad_levels:
            with self.subTest(levels=levels), self.assertRaises(ValueError):
                parse_statements(json.dumps({"N.a": {"universes": levels, "proposition": "True"}}).encode())
        for value in ({"universes": ["u"]}, {"universes": ["u"], "proposition": ""},
                      {"universes": ["u"], "proposition": "True", "extra": 0}):
            with self.subTest(value=value), self.assertRaises(ValueError):
                parse_statements(json.dumps({"N.a": value}).encode())
        with self.assertRaises(ValueError):
            parse_statements(b'{"N.a":{"universes":["u"],"universes":["v"],"proposition":"True"}}')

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
def hidden (n : Nat) : Prop := n = n
def wrapper (n : Nat) : Prop := hidden n
def unused (n : Nat) : Prop := n = n
theorem wrapperProof (n : Nat) : wrapper n := (show unused n from rfl)
inductive LocalChoice where
  | left (n : Nat)
  | right
theorem localType (x : LocalChoice) : x = x := rfl
theorem polyProof (a : Type u) (x : a) : x = x := rfl
theorem twoProof.{u,v} (a : Sort u) (b : Sort v) (x : a) (y : b) : x = x ∧ y = y := ⟨rfl,rfl⟩
theorem maxProof.{u,v} (a : Type (max u v)) (b : Type u) (x : a) (y : b) : x = x ∧ y = y := ⟨rfl,rfl⟩
axiom extra : False
theorem usesExtra : False := extra
end Sample
""", encoding="utf-8")
            pin = blob_sha(source.read_bytes())
            cases = [
                ("correct", {"Sample.exactProof": "forall n : Nat, n = n"}, 0, "statements-match-within-allowlist"),
                ("explicit-mono", {"Sample.exactProof": {"universes": [], "proposition": "forall n : Nat, n = n"}},
                    0, "statements-match-within-allowlist"),
                ("wrong-empty-arity", {"Sample.polyProof": {"universes": [], "proposition": "forall (a : Type) (x : a), x = x"}},
                    1, "statement-check-failed-or-input-changed"),
                ("dependencies", {"Sample.wrapperProof": "forall n : Nat, n = n",
                                  "Sample.localType": "forall x : Sample.LocalChoice, x = x"},
                    0, "statements-match-within-allowlist"),
                ("wrong", {"Sample.exactProof": "forall n : Nat, n + 1 = n"}, 1, "statement-check-failed-or-input-changed"),
                ("imported", {"Nat.add_zero": "forall n : Nat, n + 0 = n"}, 1, "statement-check-failed-or-input-changed"),
                ("definition", {"Sample.proofDef": "True"}, 1, "statement-check-failed-or-input-changed"),
                ("polymorphic", {"Sample.polyProof": "forall (a : Type) (x : a), x = x"}, 1, "statement-check-failed-or-input-changed"),
                ("symbolic", {
                    "Sample.polyProof": {"universes": ["w"], "proposition": "forall (a : Type w) (x : a), x = x"},
                    "Sample.twoProof": {"universes": ["x", "y"], "proposition":
                        "forall (a : Sort x) (b : Sort y) (p : a) (q : b), p = p ∧ q = q"},
                    "Sample.maxProof": {"universes": ["x", "y"], "proposition":
                        "forall (a : Type (max y x)) (b : Type x) (p : a) (q : b), p = p ∧ q = q"},
                    "Sample.exactProof": "forall n : Nat, n = n",
                }, 0, "statements-match-within-allowlist"),
                ("wrong-arity", {"Sample.twoProof": {"universes": ["w"], "proposition":
                    "forall (a b : Sort w) (p : a) (q : b), p = p ∧ q = q"}},
                    1, "statement-check-failed-or-input-changed"),
                ("fixed-level", {"Sample.polyProof": {"universes": ["w"], "proposition":
                    "forall (a : Type) (x : a), x = x"}}, 1, "statement-check-failed-or-input-changed"),
                ("permuted-levels", {"Sample.twoProof": {"universes": ["x", "y"], "proposition":
                    "forall (a : Sort y) (b : Sort x) (p : a) (q : b), p = p ∧ q = q"}},
                    1, "statement-check-failed-or-input-changed"),
                ("wrong-poly-type", {"Sample.polyProof": {"universes": ["w"], "proposition":
                    "forall (a : Type w) (x y : a), x = y"}}, 1, "statement-check-failed-or-input-changed"),
                ("outside", {"Sample.usesExtra": "False"}, 2, "statements-match-outside-allowlist"),
                ("multi", {"Sample.exactProof": "forall n : Nat,\n n + 0 = n", "Sample.usesExtra": "False"}, 2, "statements-match-outside-allowlist"),
            ]
            for label, statements, code, status in cases:
                with self.subTest(label=label):
                    out = root / label
                    result = strict_audit(source, json.dumps(statements).encode(), out, expected_blob=pin,
                                          allow=["propext", "Classical.choice", "Quot.sound"])
                    self.assertEqual(result, code)
                    manifest = json.loads((out / "manifest.json").read_text())
                    self.assertEqual(manifest["status"], status)
                    self.assertEqual(manifest["universe_parameters"], {
                        name: value["universes"] if isinstance(value, dict) else []
                        for name, value in statements.items()
                    })
                    named = json.loads((out / "named-audit/manifest.json").read_text())
                    self.assertEqual(named["kernel_replay"]["status"], "pass")
                    if label == "dependencies":
                        deps = manifest["statement_dependencies"]
                        source = deps["Sample.wrapperProof"]["source"]
                        self.assertEqual(source["direct"], ["Sample.wrapper"])
                        self.assertEqual(set(source["nodes"]), {"Sample.wrapper", "Sample.hidden"})
                        self.assertEqual(source["nodes"]["Sample.wrapper"]["local_edges"], ["Sample.hidden"])
                        self.assertEqual(deps["Sample.wrapperProof"]["reviewer"]["nodes"], {})
                        local = deps["Sample.localType"]["source"]
                        self.assertEqual(set(local["nodes"]), {"Sample.LocalChoice", "Sample.LocalChoice.left", "Sample.LocalChoice.right"})
                        self.assertEqual(local, deps["Sample.localType"]["reviewer"])
                        self.assertFalse(local["frontier"])
                    if label in {"wrong", "imported", "definition", "polymorphic"}:
                        # The former named audit accepts these as declarations;
                        # exact statement checking must independently reject them.
                        self.assertEqual(named["status"], "audited-within-allowlist")


if __name__ == "__main__":
    unittest.main()
