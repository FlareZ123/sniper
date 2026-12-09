#!/usr/bin/env python3
"""Parser regressions and opt-in real Lean inventory checks."""
import json
import os
from pathlib import Path
import tempfile
import unittest
from inventory_lean_declarations import (COUNT, MARKER, TEMPLATE, inventory,
                                         page_spec, parse_inventory)
from audit_lean_axioms import blob_sha

LINE = TEMPLATE[:TEMPLATE.index("run_cmd")].count("\n") + 1


def diagnostic(data, line=LINE, severity="information"):
    return json.dumps({"pos": {"line": line}, "severity": severity, "data": data}).encode() + b"\n"


def row(name="A.clean", **kwargs):
    obj = dict(name=name, kind="theorem", private=False, universes=[], type="True",
               type_truncated=False, axioms=[])
    obj.update(kwargs)
    return diagnostic(MARKER + json.dumps(obj))


class ParserTests(unittest.TestCase):
    def test_selectors(self):
        self.assertIsNone(page_spec("A.clean"))
        self.assertEqual(page_spec("@inventory"), {"offset": 0, "limit": 16})
        self.assertEqual(page_spec("@inventory:32:8"), {"offset": 32, "limit": 8})
        for selector in ("@inventory:1", "@inventoryx", "@inventory:-1:8", "@inventory:0:33", "@inventory:1:0"):
            with self.subTest(selector=selector), self.assertRaises(ValueError):
                page_spec(selector)

    def test_page(self):
        count = diagnostic(COUNT + "3")
        p = parse_inventory(row() + row("A.native", axioms=["A.native.ax"]) + count, 0, 2)
        self.assertEqual(p["next_offset"], 2)
        self.assertEqual(p["rows"][1]["axioms"], ["A.native.ax"])
        p = parse_inventory(row("_private.A.hidden", private=True) + count, 2, 2)
        self.assertFalse(p["rows"][0]["simple_nonprivate_name"])
        self.assertIsNone(p["next_offset"])
        self.assertEqual(parse_inventory(diagnostic(COUNT + "0"), 0, 16)["rows"], [])

    def test_bad_evidence(self):
        count = diagnostic(COUNT + "2")
        for raw in (row(), row() + count, row() + row() + count,
                    row("Z") + row("A") + count, row() + row("B", axioms=["Z", "A"]) + count,
                    row() + row("B", type_truncated=True) + count,
                    row() + row("B") + count + count,
                    row() + row("B") + diagnostic(COUNT + "2", line=LINE + 1),
                    row() + row("B") + count + diagnostic("error", severity="error")):
            with self.subTest(raw=raw), self.assertRaises(ValueError):
                parse_inventory(raw, 0, 2)


@unittest.skipUnless(os.environ.get("SNIPER_LEAN_INVENTORY_LIVE") == "1", "opt-in pinned Lean replay")
class LiveTests(unittest.TestCase):
    def test_module_origin_and_transitive_axioms(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            src = root / "sample.lean"
            src.write_text("""module
public import Std
namespace Sample
private axiom assumption : False
private theorem hidden : False := assumption
public theorem clean : True := True.intro
public theorem poly (A : Type u) (x : A) : x = x := rfl
public theorem usesAxiom : False := hidden
public def computed : Nat := 7
end Sample
""", encoding="utf-8")
            pages = []
            for offset in (0, 3):
                out = root / f"page{offset}"
                self.assertEqual(inventory(src, out, expected_blob=blob_sha(src.read_bytes()),
                                           offset=offset, limit=3), 0)
                report = json.loads((out / "manifest.json").read_text())
                self.assertEqual(report["kernel_replay"]["status"], "pass")
                self.assertEqual(report["status"], "inventoried-not-statement-checked")
                pages.append(report["page"])
            self.assertEqual(pages[0]["total"], 5)
            self.assertEqual(pages[0]["next_offset"], 3)
            self.assertIsNone(pages[1]["next_offset"])
            rows = {r["name"]: r for p in pages for r in p["rows"]}
            self.assertEqual(set(rows), {"Sample.clean", "Sample.poly", "Sample.usesAxiom",
                                        "_private.SniperAuditSource.0.Sample.hidden",
                                        "_private.SniperAuditSource.0.Sample.assumption"})
            self.assertEqual(rows["Sample.poly"]["universes"], ["u"])
            self.assertEqual(rows["Sample.clean"]["axioms"], [])
            self.assertEqual(rows["Sample.usesAxiom"]["axioms"],
                             ["_private.SniperAuditSource.0.Sample.assumption"])
            self.assertEqual(rows["_private.SniperAuditSource.0.Sample.assumption"]["kind"], "axiom")
            self.assertTrue(rows["_private.SniperAuditSource.0.Sample.hidden"]["private"])
            with self.assertRaises(ValueError):
                inventory(src, root / "bad", expected_blob="0" * 40)
            self.assertFalse((root / "bad").exists())


if __name__ == "__main__":
    unittest.main()
