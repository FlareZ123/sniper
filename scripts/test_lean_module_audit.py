#!/usr/bin/env python3
"""Regression checks for exact-pinned flat module bundles."""
import base64
import gzip
import json
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

from audit_lean_axioms import blob_sha
from audit_lean_module_bundle import MAX_MODULES, MAX_SOURCE, parse_request, prepare, prepare_chunks, run
from materialize_source_chunks import CHUNK, SCHEMA, REPO, assemble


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
            "BundleFinal.lean": b"import BundleBase\nnamespace BundleFixture\ntheorem final (n : Nat) : P n := base n\ntheorem second : True := True.intro\naxiom externalEvidence : 0 = 0\ntheorem extra : 0 = 0 := externalEvidence\nend BundleFixture\n",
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

    def inventory_request(self, **selection):
        self.request.pop("declarations", None)
        self.request.pop("expected_statements", None)
        self.request["inventory"] = selection

    def test_inventory_request_validation(self):
        self.inventory_request()
        self.assertEqual(parse_request(json.dumps(self.request).encode())[2:], ([], [], None))
        self.prepared("inventory-default")
        good = dict(self.request)
        for extra in ({"declarations": ["BundleFixture.final"]}, {"allowed_axioms": []},
                      {"expected_statements": {}}, {"statement_subset": False},
                      {"declaration_modules": {}}, {"inventory": {"module": "Missing"}},
                      {"inventory": {"module": []}}, {"inventory": {"offset": True}},
                      {"inventory": {"limit": 33}}, {"inventory": {"unexpected": 0}}):
            with self.subTest(extra=extra):
                with self.assertRaises(ValueError):
                    parse_request(json.dumps(dict(good, **extra)).encode())

    @unittest.skipUnless(shutil.which("lean"), "real Lean not installed")
    def test_real_inventory_origin_page_and_axioms(self):
        self.inventory_request(offset=1, limit=2)
        prepared, out = self.prepared("inventory-final"), self.root / "inventory-final-audit"
        self.assertEqual(run(prepared, out), 0)
        record = json.loads((out / "manifest.json").read_text())
        self.assertEqual(record["status"], "inventoried-not-statement-checked")
        self.assertEqual(record["inventory_request"], dict(module="BundleFinal", offset=1, limit=2))
        page = record["inventory_page"]
        self.assertEqual(page["total"], 4)
        self.assertEqual(page["next_offset"], 3)
        self.assertEqual([x["name"] for x in page["rows"]], ["BundleFixture.extra", "BundleFixture.final"])
        self.assertEqual([x["axioms"] for x in page["rows"]], [["BundleFixture.externalEvidence"], []])
        self.assertTrue(all(x["compile"]["status"] == x["kernel_replay"]["status"] == "pass"
                            for x in record["modules"]))
        self.assertEqual(record["results"], [])
        self.assertIsNone(record["statement_check"])
        # The same inventory mode is available from exact connector pages, and
        # can intentionally select the earlier defining module, not the target.
        self.inventory_request(module="BundleBase", limit=2)
        request, pages = self.chunk_inputs("inventory-base")
        prepared, out = self.root / "inventory-base-prepared", self.root / "inventory-base-audit"
        prepare_chunks(request, pages, prepared)
        self.assertEqual(run(prepared, out), 0)
        record = json.loads((out / "manifest.json").read_text())
        self.assertEqual(record["inventory_request"]["module"], "BundleBase")
        self.assertEqual(record["input_kind"], "connector-source-chunks")
        self.assertEqual([x["name"] for x in record["inventory_page"]["rows"]], ["BundleFixture.base"])
        self.assertIsNone(record["inventory_page"]["next_offset"])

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

    def extend_fixture(self, count):
        """Create a real transitive dependency chain of the requested length."""
        def git(*args):
            return subprocess.check_output(["git", "-C", str(self.repo), *args]).decode().strip()
        modules = self.request["modules"]
        prev = "BundleFinal"
        for i in range(2, count):
            name = f"BundleLink{i}"
            previous_theorem = "final" if i == 2 else f"link{i - 1}"
            data = (f"import {prev}\nnamespace BundleFixture\n"
                    f"theorem link{i} (n : Nat) : P n := {previous_theorem} n\n"
                    "end BundleFixture\n").encode()
            path = "problems/fixture/sims/" + name + ".lean"
            (self.repo / path).write_bytes(data)
            modules.append(dict(source=path, blob=blob_sha(data)))
            prev = name
        git("add", ".")
        git("commit", "-qm", "extend module chain")
        self.request["revision"] = git("rev-parse", "HEAD")
        theorem = f"BundleFixture.link{count - 1}"
        self.request["declarations"] = [theorem]
        self.request["expected_statements"] = {theorem: "forall n : Nat, n = n"}

    def test_extended_module_bounds_and_pages(self):
        self.extend_fixture(MAX_MODULES)
        self.prepared("eight")
        request, pages = self.chunk_inputs("eight-pages")
        # Ordinary source materialization keeps its original four-file bound.
        with self.assertRaises(ValueError):
            assemble(pages)
        out = self.root / "eight-prepared-pages"
        prepare_chunks(request, pages[::-1], out)
        self.assertEqual(len(list(out.glob("*.lean"))), MAX_MODULES)
        self.request["modules"].append(dict(
            source="problems/fixture/sims/BundleExtra.lean", blob="0" * 40))
        with self.assertRaises(ValueError):
            parse_request(json.dumps(self.request).encode())

    @unittest.skipUnless(shutil.which("lean"), "real Lean not installed")
    def test_real_five_module_chain(self):
        self.extend_fixture(5)
        request, pages = self.chunk_inputs("five-pages")
        prepared, out = self.root / "five-prepared", self.root / "five-audit"
        prepare_chunks(request, pages, prepared)
        self.assertEqual(run(prepared, out), 0)
        record = json.loads((out / "manifest.json").read_text())
        self.assertEqual(record["status"], "statements-match-within-allowlist")
        self.assertEqual(len(record["modules"]), 5)
        self.assertTrue(all(x["compile"]["status"] == x["kernel_replay"]["status"] == "pass"
                            for x in record["modules"]))
        self.assertEqual(record["results"][0]["axioms"], [])
        self.assertEqual(record["target_module"], "BundleLink4")
        # Omit an interior dependency: no successful audit or silent fallback.
        self.request["modules"].pop(2)
        rejected = self.root / "missing-interior-audit"
        self.assertEqual(run(self.prepared("missing-interior"), rejected), 1)
        self.assertEqual(json.loads((rejected / "manifest.json").read_text())["status"],
                         "compile-failed")

    def compress_fixture(self, indices=(0, 1)):
        def git(*args):
            return subprocess.check_output(["git", "-C", str(self.repo), *args]).decode().strip()
        for i in indices:
            spec = self.request["modules"][i]
            path = self.repo / spec["source"]
            archive = gzip.compress(path.read_bytes(), mtime=0)
            path.unlink()
            spec["source"] += ".gz"
            spec["blob"] = blob_sha(archive)
            (self.repo / spec["source"]).write_bytes(archive)
        git("add", "-A")
        git("commit", "-qm", "compressed fixture")
        self.request["revision"] = git("rev-parse", "HEAD")

    def test_gzip_preparation_and_pin_guards(self):
        self.compress_fixture()
        good = self.prepared("gzip")
        for spec in self.request["modules"]:
            name = Path(spec["source"][:-3]).name
            archive = (self.repo / spec["source"]).read_bytes()
            self.assertEqual((good / (name + ".gz")).read_bytes(), archive)
            self.assertEqual((good / name).read_bytes(), gzip.decompress(archive))
        request, pages = self.chunk_inputs("gzip-pages")
        # Ordinary text materialization stays text-only; only exact module
        # requests opt in to archive transport.
        with self.assertRaises(ValueError):
            assemble(pages)
        from_pages = self.root / "gzip-chunks"
        prepare_chunks(request, pages[::-1], from_pages)
        for path in good.glob("*.lean*"):
            self.assertEqual((from_pages / path.name).read_bytes(), path.read_bytes())
        self.assertEqual(len(list((from_pages / "chunks").glob("*.json"))), len(pages))
        with self.assertRaises(ValueError):
            prepare_chunks(request, pages[:-1], self.root / "gzip-missing-page")
        wrong = json.loads(request.read_text())
        wrong["modules"][0]["blob"] = "0" * 40
        request.write_text(json.dumps(wrong))
        with self.assertRaisesRegex(ValueError, "blob differs"):
            prepare_chunks(request, pages, self.root / "gzip-page-wrong-pin")
        self.request["modules"][0]["blob"] = "0" * 40
        with self.assertRaisesRegex(ValueError, "pin mismatch"):
            self.prepared("gzip-wrong-pin")
        self.request["modules"][1]["source"] = "problems/fixture/BundleBase.lean"
        with self.assertRaisesRegex(ValueError, "distinct"):
            parse_request(json.dumps(self.request).encode())

    def test_gzip_corrupt_and_expanded_aggregate(self):
        self.compress_fixture((1,))
        spec = self.request["modules"][1]
        path = self.repo / spec["source"]
        def replace(data, label):
            path.write_bytes(data)
            subprocess.check_call(["git", "-C", str(self.repo), "add", "-A"])
            subprocess.check_call(["git", "-C", str(self.repo), "commit", "-qm", label])
            spec["blob"] = blob_sha(data)
            self.request["revision"] = subprocess.check_output(
                ["git", "-C", str(self.repo), "rev-parse", "HEAD"]).decode().strip()
        def reject_pages(label, message):
            request, pages = self.chunk_inputs(label)
            out = self.root / (label + "-rejected")
            with self.assertRaisesRegex(ValueError, message):
                prepare_chunks(request, pages, out)
            self.assertFalse(out.exists())
        replace(b"not gzip", "bad archive")
        with self.assertRaisesRegex(ValueError, "gzip source archive"):
            self.prepared("corrupt")
        reject_pages("corrupt-pages", "gzip source archive")
        replace(b"\x1f\x8b\x08", "truncated archive")
        reject_pages("truncated-pages", "incomplete gzip")
        replace(gzip.compress(b"x" * (MAX_SOURCE + 1), mtime=0), "expanded oversized")
        with self.assertRaisesRegex(ValueError, "expanded gzip"):
            self.prepared("expanded")
        reject_pages("expanded-pages", "expanded gzip")
        replace(gzip.compress(b"x" * MAX_SOURCE, mtime=0), "aggregate oversized")
        with self.assertRaisesRegex(ValueError, "aggregate 2 MiB decoded"):
            self.prepared("aggregate")
        self.assertFalse((self.root / "aggregate-prepared").exists())
        reject_pages("aggregate-pages", "aggregate 2 MiB decoded")

    @unittest.skipUnless(shutil.which("lean"), "real Lean not installed")
    def test_real_mixed_gzip_bundle_and_tamper(self):
        self.compress_fixture((1,))
        prepared = self.prepared("mixed-gzip")
        out = self.root / "mixed-gzip-audit"
        self.assertEqual(run(prepared, out), 0)
        record = json.loads((out / "manifest.json").read_text())
        self.assertEqual(record["status"], "statements-match-within-allowlist")
        self.assertTrue(all(x["compile"]["status"] == x["kernel_replay"]["status"] == "pass"
                            for x in record["modules"]))
        self.assertNotIn("source_transport", record["modules"][0])
        spec = self.request["modules"][1]
        transport = record["modules"][1]["source_transport"]
        archive = (self.repo / spec["source"]).read_bytes()
        self.assertEqual(transport["archive_blob"], spec["blob"])
        self.assertEqual(transport["decoded_blob"], blob_sha(gzip.decompress(archive)))
        self.assertEqual((out / "BundleFinal.lean.gz").read_bytes(), archive)
        (prepared / "BundleFinal.lean").write_bytes(b"import Lean")
        with self.assertRaisesRegex(ValueError, "decoded Lean module changed"):
            run(prepared, self.root / "tampered-decoded")
        (prepared / "BundleFinal.lean").write_bytes(gzip.decompress(archive))
        (prepared / "BundleFinal.lean.gz").write_bytes(gzip.compress(b"import Lean", mtime=0))
        with self.assertRaisesRegex(ValueError, "mismatched gzip"):
            run(prepared, self.root / "tampered-archive")

    @unittest.skipUnless(shutil.which("lean"), "real Lean not installed")
    def test_real_mixed_gzip_connector_pages(self):
        self.compress_fixture((1,))
        request, pages = self.chunk_inputs("mixed-gzip-pages")
        prepared, out = self.root / "mixed-page-prepared", self.root / "mixed-page-audit"
        prepare_chunks(request, pages[::-1], prepared)
        self.assertEqual(run(prepared, out), 0)
        record = json.loads((out / "manifest.json").read_text())
        self.assertEqual(record["status"], "statements-match-within-allowlist")
        self.assertEqual(record["input_kind"], "connector-source-chunks")
        self.assertEqual(record["source_transport"]["revision"], self.request["revision"])
        self.assertTrue(all(x["compile"]["status"] == x["kernel_replay"]["status"] == "pass"
                            for x in record["modules"]))
        spec = self.request["modules"][1]
        transport = record["modules"][1]["source_transport"]
        archive = (self.repo / spec["source"]).read_bytes()
        self.assertEqual(transport["archive_blob"], spec["blob"])
        self.assertEqual(transport["decoded_blob"], blob_sha(gzip.decompress(archive)))
        self.assertEqual(record["source_transport"]["files"][spec["source"]]["blob_sha"], spec["blob"])
        self.assertEqual((out / "BundleFinal.lean.gz").read_bytes(), archive)
        self.assertEqual((out / "BundleFinal.lean").read_bytes(), gzip.decompress(archive))
        self.assertEqual(len(list((out / "chunks").glob("*.json"))), len(pages))
        # The retained compressed page is mandatory even with intact flat copies.
        for page in (prepared / "chunks").glob("*.json"):
            if json.loads(page.read_text())["path"] == spec["source"]:
                page.write_text("{}")
                break
        rejected = self.root / "mixed-page-rejected"
        with self.assertRaises(ValueError):
            run(prepared, rejected)
        self.assertFalse(rejected.exists())

    def test_exact_pins(self):
        self.prepared("good")
        self.request["modules"][0]["blob"] = "0" * 40
        with self.assertRaises(ValueError):
            self.prepared("bad")
        self.assertFalse((self.root / "bad-prepared").exists())

    def test_explicit_declaration_origins_parser(self):
        self.request["declarations"].append("BundleFixture.base")
        self.request.pop("expected_statements")
        good = {"BundleFixture.final": "BundleFinal", "BundleFixture.base": "BundleBase"}
        for bad in (None, [], {}, {"BundleFixture.final": "BundleFinal"},
                    dict(good, foreign="BundleBase"),
                    dict(good, **{"BundleFixture.base": "Lean"}),
                    dict(good, **{"BundleFixture.base": []})):
            self.request["declaration_modules"] = bad
            with self.assertRaisesRegex(ValueError, "declaration_modules"):
                parse_request(json.dumps(self.request).encode())
        self.request["declaration_modules"] = good
        self.prepared("explicit-origins")

    @unittest.skipUnless(shutil.which("lean"), "real Lean not installed")
    def test_real_explicit_declaration_origins(self):
        self.request["declarations"].append("BundleFixture.base")
        self.request["declaration_modules"] = {
            "BundleFixture.final": "BundleFinal", "BundleFixture.base": "BundleBase"}
        self.request["expected_statements"]["BundleFixture.base"] = {
            "universes": [], "proposition": "forall n : Nat, n = n"}
        out = self.root / "multi-origin-strict"
        self.assertEqual(run(self.prepared("multi-origin-strict"), out), 0)
        record = json.loads((out / "manifest.json").read_text())
        self.assertEqual(record["status"], "statements-match-within-allowlist")
        self.assertEqual(record["declaration_modules"], self.request["declaration_modules"])
        self.assertEqual(set(record["matched_declarations"]), set(self.request["declarations"]))
        self.assertTrue(all(x["kernel_replay"]["status"] == "pass" for x in record["modules"]))

        # A supplied module is not interchangeable with another supplied module.
        self.request["declaration_modules"]["BundleFixture.base"] = "BundleFinal"
        out = self.root / "multi-origin-wrong"
        self.assertEqual(run(self.prepared("multi-origin-wrong"), out), 1)
        self.assertEqual(json.loads((out / "manifest.json").read_text())["status"],
                         "audit-failed-or-input-changed")

        # Restore the correct origin, but do not weaken the exact type check.
        self.request["declaration_modules"]["BundleFixture.base"] = "BundleBase"
        self.request["expected_statements"]["BundleFixture.base"] = "True"
        out = self.root / "multi-origin-type"
        self.assertEqual(run(self.prepared("multi-origin-type"), out), 1)
        self.assertEqual(json.loads((out / "manifest.json").read_text())["status"],
                         "statement-check-failed-or-input-changed")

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

    def test_mixed_scope_parser(self):
        self.request["declarations"].append("BundleFixture.second")
        for flag in (None, False, "true", 1, []):
            if flag is None:
                self.request.pop("statement_subset", None)
            else:
                self.request["statement_subset"] = flag
            with self.assertRaises(ValueError):
                self.prepared("bad-scope")
        self.request["statement_subset"] = True
        self.prepared("proper-scope")
        self.request["expected_statements"]["BundleFixture.second"] = "True"
        with self.assertRaises(ValueError):
            self.prepared("not-proper")
        self.request["statement_subset"] = False
        self.prepared("full-scope")
        self.request["statement_subset"] = True
        self.request["expected_statements"] = {"BundleFixture.foreign": "True"}
        with self.assertRaises(ValueError):
            self.prepared("foreign-scope")
        self.request["expected_statements"] = {}
        with self.assertRaises(ValueError):
            self.prepared("empty-scope")
        self.request.pop("expected_statements")
        with self.assertRaises(ValueError):
            self.prepared("missing-scope")

    @unittest.skipUnless(shutil.which("lean"), "real Lean not installed")
    def test_real_mixed_scope(self):
        self.request["statement_subset"] = True
        self.request["declarations"].append("BundleFixture.second")
        out = self.root / "mixed-good"
        self.assertEqual(run(self.prepared("mixed-good"), out), 0)
        record = json.loads((out / "manifest.json").read_text())
        self.assertEqual(record["status"], "subset-statements-match-within-allowlist")
        self.assertEqual(record["statement_scope"], "proper-subset")
        self.assertEqual(record["statement_declarations"], ["BundleFixture.final"])
        self.assertEqual(record["matched_declarations"], ["BundleFixture.final"])
        self.assertEqual(record["named_only_declarations"], ["BundleFixture.second"])
        self.assertEqual(len(record["results"]), 2)
        self.assertEqual([x["kernel_replay"]["status"] for x in record["modules"]], ["pass", "pass"])
        self.assertEqual(set(record["statement_dependencies"]), {"BundleFixture.final"})

        # A named-only dependency outside the allowlist still fails the whole audit.
        self.request["declarations"].append("BundleFixture.extra")
        out = self.root / "mixed-extra"
        self.assertEqual(run(self.prepared("mixed-extra"), out), 2)
        record = json.loads((out / "manifest.json").read_text())
        self.assertEqual(record["status"], "subset-statements-match-outside-allowlist")
        self.assertEqual(record["matched_declarations"], ["BundleFixture.final"])
        self.assertIn("BundleFixture.externalEvidence", record["results"][-1]["outside_allowlist"])

        # A wrong expected statement must still fail, not degrade to a named audit.
        self.request["declarations"].pop()
        self.request["expected_statements"]["BundleFixture.final"] = "forall n : Nat, n = n + 1"
        out = self.root / "mixed-wrong"
        self.assertEqual(run(self.prepared("mixed-wrong"), out), 1)
        record = json.loads((out / "manifest.json").read_text())
        self.assertEqual(record["status"], "statement-check-failed-or-input-changed")
        self.assertNotIn("matched_declarations", record)

        # Named-only declarations must also originate in the target module.
        self.request["expected_statements"]["BundleFixture.final"] = "forall n : Nat, n = n"
        self.request["declarations"].append("BundleFixture.base")
        out = self.root / "mixed-foreign"
        self.assertEqual(run(self.prepared("mixed-foreign"), out), 1)
        self.assertNotIn("matched_declarations", json.loads((out / "manifest.json").read_text()))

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
