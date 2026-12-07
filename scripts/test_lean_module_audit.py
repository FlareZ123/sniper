#!/usr/bin/env python3
"""Regression checks for exact-pinned flat module bundles."""
import json
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

from audit_lean_axioms import blob_sha
from audit_lean_module_bundle import parse_request, prepare, run


class BundleTest(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.repo = self.root / "repo"
        self.repo.mkdir()
        def git(*args):
            return subprocess.check_output(["git", "-C", str(self.repo), *args]).decode().strip()
        git("init", "-q")
        git("config", "user.name", "Test")
        git("config", "user.email", "test@example.com")
        sources = {
            "BundleBase.lean": b"import Std\nnamespace BundleFixture\ndef P (n : Nat) : Prop := n = n\ntheorem base (n : Nat) : P n := rfl\nend BundleFixture\n",
            "BundleFinal.lean": b"import BundleBase\nnamespace BundleFixture\ntheorem final (n : Nat) : P n := base n\nend BundleFixture\n",
        }
        modules = []
        for name, data in sources.items():
            path = "problems/fixture/sims/" + name
            f = self.repo / path
            f.parent.mkdir(parents=True, exist_ok=True)
            f.write_bytes(data)
            modules.append(dict(source=path, blob=blob_sha(data)))
        git("add", ".")
        git("commit", "-qm", "fixture")
        self.request = dict(revision=git("rev-parse", "HEAD"), modules=modules,
                            declarations=["BundleFixture.final"],
                            expected_statements={"BundleFixture.final": "forall n : Nat, n = n"})

    def prepared(self, label):
        request = self.root / (label + ".json")
        request.write_text(json.dumps(self.request), encoding="utf-8")
        out = self.root / (label + "-prepared")
        prepare(self.repo, request, out)
        return out

    def test_exact_pins(self):
        self.prepared("good")
        self.request["modules"][0]["blob"] = "0" * 40
        with self.assertRaises(ValueError):
            self.prepared("bad")
        self.assertFalse((self.root / "bad-prepared").exists())

    def test_parser(self):
        self.request["modules"][1]["source"] = "problems/other/BundleFinal.lean"
        with self.assertRaises(ValueError):
            parse_request(json.dumps(self.request).encode())
        self.request["modules"][1]["source"] = "problems/fixture/BundleBase.lean"
        with self.assertRaises(ValueError):
            parse_request(json.dumps(self.request).encode())

    @unittest.skipUnless(shutil.which("lean"), "real Lean not installed")
    def test_real_kernel_and_statement(self):
        prepared = self.prepared("strict")
        out = self.root / "strict-out"
        self.assertEqual(run(prepared, out), 0)
        record = json.loads((out / "manifest.json").read_text())
        self.assertEqual(record["status"], "statements-match-within-allowlist")
        self.assertEqual([x["kernel_replay"]["status"] for x in record["modules"]], ["pass", "pass"])
        graph = record["statement_dependencies"]["BundleFixture.final"]
        self.assertIn("BundleFixture.P", graph["source"]["direct"])
        self.assertEqual(graph["reviewer"]["direct"], [])
        self.assertEqual(record["results"][0]["axioms"], [])

    @unittest.skipUnless(shutil.which("lean"), "real Lean not installed")
    def test_fail_closed(self):
        self.request["modules"].reverse()
        self.assertEqual(run(self.prepared("order"), self.root / "order-out"), 1)
        self.request["modules"].reverse()
        self.request["expected_statements"]["BundleFixture.final"] = "forall n : Nat, n = n + 1"
        self.assertEqual(run(self.prepared("type"), self.root / "type-out"), 1)
        self.request.pop("expected_statements")
        self.request["declarations"] = ["BundleFixture.base"]
        self.assertEqual(run(self.prepared("foreign"), self.root / "foreign-out"), 1)


if __name__ == "__main__":
    unittest.main()
