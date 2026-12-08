#!/usr/bin/env python3
"""Regression checks for exact-pinned flat module bundles."""
import base64
import json
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

from audit_lean_axioms import blob_sha
from audit_lean_module_bundle import parse_request, prepare, prepare_chunks, run
from materialize_source_chunks import CHUNK, SCHEMA, REPO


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

    def chunk_inputs(self, label):
        request = self.root / (label + ".json")
        request.write_text(json.dumps(self.request), encoding="utf-8")
        pages = []
        for j, spec in enumerate(self.request["modules"]):
            data = (self.repo / spec["source"]).read_bytes()
            total = max(1, (len(data) + CHUNK - 1) // CHUNK)
            for i in range(total):
                page = self.root / f"{label}-{j}-{i}.json"
                page.write_text(json.dumps(dict(schema=SCHEMA, repository=REPO,
                    revision=self.request["revision"], path=spec["source"],
                    blob_sha=blob_sha(data), size=len(data), chunk_bytes=CHUNK,
                    index=i, total_chunks=total,
                    content_base64=base64.b64encode(data[i*CHUNK:(i+1)*CHUNK]).decode())),
                    encoding="utf-8")
                pages.append(page)
        return request, pages

    def test_connector_chunk_preparation(self):
        request, pages = self.chunk_inputs("pages")
        good = self.root / "connector-prepared"
        prepare_chunks(request, pages[::-1], good)
        self.assertEqual(len(list((good / "chunks").glob("*.json"))), len(pages))
        for spec in self.request["modules"]:
            self.assertEqual((good / Path(spec["source"]).name).read_bytes(),
                             (self.repo / spec["source"]).read_bytes())
        for label, inputs in (("missing", pages[:1]), ("duplicate", pages + pages[:1])):
            out = self.root / label
            with self.assertRaises(ValueError):
                prepare_chunks(request, inputs, out)
            self.assertFalse(out.exists())
        request_data = json.loads(request.read_text())
        request_data["revision"] = "1" * 40
        request.write_text(json.dumps(request_data))
        with self.assertRaises(ValueError):
            prepare_chunks(request, pages, self.root / "wrong-revision")
        request_data["revision"] = self.request["revision"]
        request_data["modules"][0]["blob"] = "2" * 40
        request.write_text(json.dumps(request_data))
        with self.assertRaises(ValueError):
            prepare_chunks(request, pages, self.root / "wrong-blob")

    @unittest.skipUnless(shutil.which("lean"), "real Lean not installed")
    def test_real_connector_kernel_and_statement(self):
        request, pages = self.chunk_inputs("real-chunks")
        prepared, out = self.root / "chunk-prepared", self.root / "chunk-audit"
        prepare_chunks(request, pages, prepared)
        self.assertEqual(run(prepared, out), 0)
        record = json.loads((out / "manifest.json").read_text())
        self.assertEqual(record["status"], "statements-match-within-allowlist")
        self.assertEqual(record["input_kind"], "connector-source-chunks")
        self.assertEqual(record["source_transport"]["revision"], self.request["revision"])
        self.assertEqual([x["kernel_replay"]["status"] for x in record["modules"]], ["pass", "pass"])
        self.assertEqual(len(list((out / "chunks").glob("*.json"))), len(pages))
        # A corrupt page must fail even with unchanged flat module copies.
        first = next((prepared / "chunks").glob("*.json"))
        first.write_text("{}")
        rejected = self.root / "chunk-rejected"
        with self.assertRaises(ValueError):
            run(prepared, rejected)
        self.assertFalse(rejected.exists())

    def test_exact_pins(self):
        self.prepared("good")
        self.request["modules"][0]["blob"] = "0" * 40
        with self.assertRaises(ValueError):
            self.prepared("bad")
        self.assertFalse((self.root / "bad-prepared").exists())

    def test_explicit_empty_universe_request(self):
        self.request["expected_statements"]["BundleFixture.final"] = {
            "universes": [], "proposition": "forall n : Nat, n = n"}
        self.assertEqual(parse_request(json.dumps(self.request).encode())[-1],
                         self.request["expected_statements"])
        self.prepared("explicit-mono")

    def test_parser(self):
        self.request["modules"][1]["source"] = "problems/other/BundleFinal.lean"
        with self.assertRaises(ValueError):
            parse_request(json.dumps(self.request).encode())
        self.request["modules"][1]["source"] = "problems/fixture/BundleBase.lean"
        with self.assertRaises(ValueError):
            parse_request(json.dumps(self.request).encode())

    @unittest.skipUnless(shutil.which("lean"), "real Lean not installed")
    def test_real_kernel_and_statement(self):
        self.request["expected_statements"]["BundleFixture.final"] = {
            "universes": [], "proposition": "forall n : Nat, n = n"}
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
