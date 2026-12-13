#!/usr/bin/env python3
"""Exercise real Git objects, historical pins, scope and bounded pagination."""
from pathlib import Path
import hashlib
import json
import sys
from unittest import mock
import subprocess
import tempfile
import unittest

import bounded_research_lookup as bounded
import research_lookup as lookup
import result_record_lookup as result_lookup


class TestBoundedLookup(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.repo = Path(self.temp.name)
        self.git("init", "-q")
        self.git("config", "user.name", "Fixture")
        self.git("config", "user.email", "fixture@example.invalid")
        for path in lookup.INDEXES[:5]:
            self.write(path, "# Empty\n")
        self.write("problems/alpha/README.md", "problem\n")
        self.write("problems/alpha-extra/README.md", "other\n")
        self.write("problems/README.md",
                   "[Alpha](alpha/README.md) [twice](alpha/README.md) NEEDLE\n"
                   "[Other](alpha-extra/README.md)\n"
                   "~~~md\n[Hidden](alpha/README.md) needle\n~~~\n")
        self.write("results/README.md",
                   "x" * 1500 + " Needle " + "y" * 1500 +
                   " [Alpha](../problems/alpha/README.md)\n"
                   "[Detail](catalog-details-20261206-fixture.md#entry-fixture)\n")
        self.write("results/catalog-details-20261206-fixture.md",
                   "[Alpha](../problems/alpha/README.md) needle café\n"
                   "[Nested](catalog-details-20261206-nested.md)\n")
        self.write("results/catalog-details-20261206-nested.md", "needle\n")
        self.git("add", ".")
        self.git("commit", "-qm", "fixture")
        self.rev = self.git("rev-parse", "HEAD")

    def git(self, *args):
        return subprocess.check_output(["git", *args], cwd=self.repo, text=True).strip()

    def write(self, path, content):
        target = self.repo / path
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_text(content, encoding="utf-8")

    def page(self, kind, query, **kwargs):
        return bounded.lookup_page(self.repo, self.rev, kind, query, **kwargs)

    def test_exact_slug_and_page(self):
        a = self.page("slug", "alpha", limit=1)
        self.assertEqual(a["total_matching_lines"], 2)
        self.assertEqual(a["next_offset"], 1)
        self.assertTrue(a["problem_directory_tracked"])
        self.assertEqual(a["rows"][0]["source"], "problems/README.md")
        self.assertEqual(a["rows"][0]["line"], 1)
        b = self.page("slug", "alpha", offset=1, limit=1)
        self.assertIsNone(b["next_offset"])
        row = b["rows"][0]
        self.assertEqual(row["blob"], self.git("rev-parse", self.rev + ":results/README.md"))
        self.assertIn(self.rev, row["url"])
        self.assertLessEqual(len(row["preview"]), 360)
        self.assertEqual(self.page("slug", "absent")["total_matching_lines"], 0)
        self.assertFalse(self.page("slug", "absent")["problem_directory_tracked"])
        self.assertEqual(self.page("slug", "alpha", offset=100)["rows"], [])

    def test_literal_and_linked_shards(self):
        base = self.page("literal", "needle")
        self.assertEqual(base["total_matching_lines"], 2)
        row = base["rows"][1]
        self.assertIn("Needle", row["preview"])
        self.assertTrue(row["truncated_before"])
        self.assertTrue(row["truncated_after"])
        expanded = self.page("literal", "needle", include_details=True)
        self.assertEqual(expanded["total_matching_lines"], 3)
        self.assertEqual(expanded["detail_source_count"], 1)
        self.assertEqual(self.page("literal", "CAFÉ", include_details=True)["total_matching_lines"], 1)
        self.assertEqual(self.page("literal", "x.*y")["total_matching_lines"], 0)
        self.assertEqual(self.page("slug", "alpha", include_details=True)["total_matching_lines"], 3)

    def test_historical_and_invalid_inputs(self):
        old = self.page("literal", "needle", include_details=True)
        self.write("results/README.md", "unrelated replacement\n")
        self.git("add", ".")
        self.git("commit", "-qm", "new head")
        self.assertEqual(self.page("literal", "needle", include_details=True), old)
        new = bounded.lookup_page(self.repo, self.git("rev-parse", "HEAD"), "literal", "needle")
        self.assertEqual(new["total_matching_lines"], 1)
        for args in [("slug", "../alpha"), ("literal", ""), ("literal", "a\nb")]:
            with self.assertRaises(ValueError):
                self.page(*args)
        with self.assertRaises(ValueError):
            self.page("literal", "a", limit=21)
        with self.assertRaises(ValueError):
            self.page("literal", "a", offset=-1)
        with self.assertRaises(ValueError):
            bounded.lookup_page(self.repo, "HEAD", "literal", "a")


    def test_exact_record_reconstruction_and_historical_pin(self):
        found = self.page("literal", "needle")["rows"][1]
        source, line, pin = found["source"], found["line"], found["blob"]
        expected = "x" * 1500 + " Needle " + "y" * 1500 + " [Alpha](../problems/alpha/README.md)"
        pieces = []
        offset = 0
        while offset is not None:
            result = bounded.record_page(self.repo, self.rev, source, line, pin,
                                         offset=offset, limit=1200)
            pieces.append(result["text"])
            self.assertEqual(result["line_sha256"], hashlib.sha256(expected.encode()).hexdigest())
            self.assertEqual(result["line_characters"], len(expected))
            self.assertEqual(result["line_ending"], "\n")
            self.assertEqual(result["physical_line_sha256"], hashlib.sha256((expected + "\n").encode()).hexdigest())
            self.assertEqual(result["blob"], pin)
            self.assertLessEqual(len(result["text"]), 1200)
            offset = result["next_offset"]
        self.assertEqual("".join(pieces), expected)
        self.write(source, "replacement\n")
        self.git("add", ".")
        self.git("commit", "-qm", "changed source")
        self.assertEqual(bounded.record_page(self.repo, self.rev, source, line, pin)["text"],
                         expected[:1200])
        with self.assertRaises(ValueError):
            bounded.record_page(self.repo, self.git("rev-parse", "HEAD"), source, line, pin)

    def test_record_beyond_connector_ceiling(self):
        source = "results/README.md"
        text = "x" * (4 * 1024 * 1024 + 1) + " suffix😀"
        self.write(source, text + "\n")
        self.git("add", ".")
        self.git("commit", "-qm", "oversized canonical source")
        rev = self.git("rev-parse", "HEAD")
        pin = self.git("rev-parse", rev + ":" + source)
        page = bounded.record_page(self.repo, rev, source, 1, pin,
                                   offset=len(text)-8, limit=8)
        self.assertGreater(page["blob_bytes"], 4 * 1024 * 1024)
        self.assertEqual(page["text"], " suffix😀")
        self.assertEqual(page["line_sha256"], hashlib.sha256(text.encode()).hexdigest())
        self.assertIsNone(page["next_offset"])

    def test_record_unicode_empty_and_invalid_inputs(self):
        source = "results/catalog-details-20261206-fixture.md"
        pin = self.git("rev-parse", self.rev + ":" + source)
        record = "[Alpha](../problems/alpha/README.md) needle café"
        result = bounded.record_page(self.repo, self.rev, source, 1, pin,
                                     offset=len(record)-4, limit=4)
        self.assertEqual(result["text"], "café")
        self.assertIsNone(result["next_offset"])
        # CRLF, non-BMP text, an empty line, and no trailing newline.
        (self.repo / source).write_bytes("a😀\r\n\r\nz".encode())
        self.git("add", ".")
        self.git("commit", "-qm", "unicode")
        rev = self.git("rev-parse", "HEAD")
        new_pin = self.git("rev-parse", rev + ":" + source)
        self.assertEqual(bounded.record_page(self.repo, rev, source, 1, new_pin,
                                              offset=1, limit=1)["text"], "😀")
        self.assertEqual(bounded.record_page(self.repo, rev, source, 2, new_pin)["text"], "")
        self.assertEqual(bounded.record_page(self.repo, rev, source, 3, new_pin)["text"], "z")
        for line, physical, ending in ((1, "a😀\r\n", "\r\n"), (2, "\r\n", "\r\n"), (3, "z", "")):
            page = bounded.record_page(self.repo, rev, source, line, new_pin, limit=1)
            self.assertEqual(page["line_ending"], ending)
            self.assertEqual(page["physical_line_sha256"], hashlib.sha256(physical.encode()).hexdigest())
        for kwargs in ({"offset": -1}, {"offset": 3}, {"limit": 0}, {"limit": 2001}):
            with self.assertRaises(ValueError):
                bounded.record_page(self.repo, rev, source, 1, new_pin, **kwargs)
        for args in ((rev, source, 0, new_pin), (rev, source, 4, new_pin),
                     (rev, source, 1, pin), ("HEAD", source, 1, new_pin),
                     (rev, "problems/alpha/README.md", 1, new_pin),
                     (rev, "results/../results/README.md", 1, new_pin),
                     (rev, "results/catalog-details-20261206-missing.md", 1, new_pin)):
            with self.assertRaises(ValueError):
                bounded.record_page(self.repo, *args)
        # A tracked symlink is a blob but not an ordinary research source.
        (self.repo / source).unlink()
        (self.repo / source).symlink_to("README.md")
        self.git("add", ".")
        self.git("commit", "-qm", "symlink")
        rev = self.git("rev-parse", "HEAD")
        new_pin = self.git("rev-parse", rev + ":" + source)
        with self.assertRaises(ValueError):
            bounded.record_page(self.repo, rev, source, 1, new_pin)


    def test_batch_mixed_pages_share_snapshot_and_record_source(self):
        found = self.page("literal", "needle")["rows"][1]
        source, line, pin = found["source"], found["line"], found["blob"]
        cases = [
            {"kind": "slug", "query": "alpha", "limit": 1},
            {"kind": "record", "query": source, "line": line, "expected_blob": pin, "limit": 1200},
            {"kind": "literal", "query": "CAFÉ", "limit": 2},
            {"kind": "record", "query": source, "line": line, "expected_blob": pin,
             "offset": 1200, "limit": 1200},
            {"kind": "slug", "query": "alpha", "offset": 1, "limit": 1},
        ]
        original = subprocess.check_output
        with mock.patch.object(lookup, "research_documents", wraps=lookup.research_documents) as load:
            with mock.patch.object(subprocess, "check_output", wraps=original) as git:
                result = bounded.batch_page(self.repo, self.rev, json.dumps(cases), include_details=True)
                self.assertEqual(load.call_count, 1)
                self.assertEqual(sum(call.args[0] == ["git", "cat-file", "blob", pin]
                                     for call in git.call_args_list), 1)
        self.assertEqual(result["case_count"], 5)
        self.assertEqual([c["index"] for c in result["cases"]], list(range(5)))
        pages = [c["page"] for c in result["cases"]]
        self.assertEqual(pages[0], self.page("slug", "alpha", limit=1, include_details=True))
        self.assertEqual(pages[2], self.page("literal", "CAFÉ", limit=2, include_details=True))
        self.assertEqual(pages[4], self.page("slug", "alpha", offset=1, limit=1, include_details=True))
        for index, offset in ((1, 0), (3, 1200)):
            self.assertEqual(pages[index], bounded.record_page(self.repo, self.rev, source, line, pin,
                                                               offset=offset, limit=1200))
        self.assertEqual(pages[1]["next_offset"], 1200)
        self.assertEqual(pages[1]["line_sha256"], pages[3]["line_sha256"])

    def test_batch_limits_and_invalid_inputs(self):
        valid = {"kind": "literal", "query": "needle", "limit": 1}
        invalid = [
            "[]", "{}", "not JSON", json.dumps([valid] * 9),
            json.dumps([dict(valid, offset=True)]),
            json.dumps([dict(valid, extra=1)]),
            json.dumps([dict(valid, kind="batch")]),
            json.dumps([dict(valid, query=5)]),
            json.dumps([dict(valid, limit=20)] * 3),
            json.dumps([{"kind": "record", "query": "results/README.md",
                         "line": 1, "expected_blob": "0" * 40}]),
            '[{"kind":"literal","query":"needle","query":"other"}]',
        ]
        for query in invalid:
            with self.subTest(query=query), self.assertRaises(ValueError):
                bounded.batch_page(self.repo, self.rev, query)
        # Exact record-only batch also validates the real source pin.
        pin = self.git("rev-parse", self.rev + ":results/README.md")
        case = {"kind": "record", "query": "results/README.md", "line": 1,
                "expected_blob": pin, "limit": 10}
        result = bounded.batch_page(self.repo, self.rev, json.dumps([case]))
        self.assertEqual(result["cases"][0]["page"]["text"], "x" * 10)

    def make_records(self, count=3):
        for i in range(count):
            status = "Verified" if i % 2 else "Candidate"
            checks = "priority pending" if i % 4 == 0 else "second review pending"
            self.write(f"results/records/card-{i:04d}.md",
                       f"# Card {i}\n\n**Status:** {status}  \n"
                       "**Dossier:** [Alpha problem dossier](../../problems/alpha/README.md)  \n"
                       "**Result:** priority pending (not a Checks match)  \n"
                       "**Proof:** proof link  \n"
                       f"**Checks:** {checks}\n")
        self.git("add", ".")
        self.git("commit", "-qm", "modern records")
        self.rev = self.git("rev-parse", "HEAD")

    def test_literal_lookup_batches_modern_records(self):
        self.make_records(1005)
        path = "results/records/card-1004.md"
        text = (self.repo / path).read_text(encoding="utf-8").replace(
            "**Result:** priority pending", "**Result:** café priority pending")
        (self.repo / path).write_bytes(text.replace("\n", "\r\n").encode("utf-8"))
        self.git("add", ".")
        self.git("commit", "-qm", "CRLF record")
        self.rev = self.git("rev-parse", "HEAD")
        with mock.patch.object(subprocess, "check_output",
                               wraps=subprocess.check_output) as git:
            page = self.page("literal", "**Result:**", offset=1004, limit=1)
            calls = [call.args[0] for call in git.call_args_list]
        self.assertEqual(page["total_matching_lines"], 1005)
        self.assertEqual(page["result_record_source_count"], 1005)
        self.assertEqual(page["rows"][0]["source"], path)
        self.assertIn("café", page["rows"][0]["preview"])
        self.assertIsNone(page["next_offset"])
        self.assertEqual(sum(call == ["git", "cat-file", "--batch"] for call in calls), 8)
        self.assertFalse(any(call[:2] == ["git", "show"] for call in calls))

    def test_pinned_blob_batch_integrity_and_optional_sources(self):
        path = "results/README.md"
        raw = "café\r\n\r\nlast😀".encode("utf-8")
        (self.repo / path).write_bytes(raw)
        self.write("results/empty.md", "")
        self.git("add", ".")
        self.git("commit", "-qm", "exact blob batch fixture")
        rev = self.git("rev-parse", "HEAD")
        absent = "results/absent.md"
        expected = {path: raw, "results/empty.md": b""}
        self.assertEqual(lookup.read_pinned_blobs(
            rev, [path, absent, "results/empty.md"], repo=self.repo, optional=[absent]), expected)
        self.write(path, "new HEAD")
        self.git("add", ".")
        self.git("commit", "-qm", "later revision")
        self.assertEqual(lookup.read_pinned_blobs(rev, expected, repo=self.repo), expected)
        for names, optional in (([absent], []), (["results"], []),
                                ([path, path], []), ([path], [absent]), (["bad\npath"], [])):
            with self.subTest(names=names), self.assertRaises(ValueError):
                lookup.read_pinned_blobs(rev, names, repo=self.repo, optional=optional)
        with self.assertRaises(ValueError):
            lookup.read_pinned_blobs("HEAD", [path], repo=self.repo)
        pin = hashlib.sha1(b"blob 0\0").hexdigest().encode("ascii")
        valid = pin + b" blob 0\n\n"
        for payload in (b"", b"0" * 40 + b" blob 0\n\n",
                        pin + b" blob 2\nX\n", valid + b"extra",
                        pin + b" tree 0\n\n"):
            with self.subTest(payload=payload), mock.patch.object(
                    subprocess, "check_output", return_value=payload):
                with self.assertRaises(ValueError):
                    lookup.read_pinned_blobs(rev, [path], repo=self.repo)

    def test_result_status_exact_fields_and_paging_past_contents_cap(self):
        self.make_records(1005)
        with mock.patch.object(lookup, "research_documents", side_effect=AssertionError("unnecessary corpus read")):
            page = self.page("result-status", "Candidate:PRIORITY PENDING", limit=2)
            self.assertEqual(page["direct_entries"], 1005)
            self.assertEqual(page["parsed_counts"], {"Candidate": 503, "Verified": 502})
            self.assertEqual(page["total_matching_records"], 252)
            self.assertEqual(page["unclassified_count"], 0)
            self.assertEqual(page["next_offset"], 2)
            self.assertEqual([x["title"] for x in page["rows"]], ["Card 0", "Card 4"])
            row = page["rows"][0]
            self.assertEqual(row["blob"], self.git("rev-parse", self.rev + ":" + row["source"]))
            self.assertEqual(row["proof_line"], 6)
            self.assertEqual(row["checks_line"], 7)
            self.assertEqual(row["checks_preview"], "priority pending")
            next_page = self.page("result-status", page["query"], offset=250, limit=2)
            self.assertEqual([x["title"] for x in next_page["rows"]], ["Card 1000", "Card 1004"])
            self.assertIsNone(next_page["next_offset"])
            self.assertEqual(self.page("result-status", "Verified")["total_matching_records"], 502)
        exact = bounded.record_page(self.repo, self.rev, row["source"], row["checks_line"], row["blob"])
        self.assertEqual(exact["text"], "**Checks:** priority pending")

    def test_result_status_malformed_historical_and_batch(self):
        historical = self.rev
        with self.assertRaises(ValueError):
            self.page("result-status", "Candidate")
        self.make_records()
        pinned = self.rev
        before = self.page("result-status", "Candidate")
        self.write("results/records/card-0000.md", "# not a valid card\n")
        self.write("results/records/card-fenced.md",
                   "# Fenced\n" + chr(96)*3 + "\n**Status:** Candidate\n"
                   "**Dossier:** [Problem dossier](../../problems/alpha/README.md)\n"
                   "**Result:** r\n**Proof:** p\n**Checks:** c\n" + chr(96)*3 + "\n")
        (self.repo / "results/records/card-link.md").symlink_to("card-0001.md")
        self.git("add", ".")
        self.git("commit", "-qm", "bad cards")
        self.rev = self.git("rev-parse", "HEAD")
        page = self.page("result-status", "Candidate")
        self.assertEqual(page["unclassified_count"], 3)
        self.assertEqual(page["total_matching_records"], 1)
        self.assertEqual(bounded.lookup_page(self.repo, pinned, "result-status", "Candidate"), before)
        for query in ("candidate", "Candidate:", "Candidate:\ninvalid", "Other"):
            with self.assertRaises(ValueError):
                self.page("result-status", query)
        requests = [{"kind": "result-status", "query": "Candidate", "limit": 1},
                    {"kind": "literal", "query": "needle", "limit": 1},
                    {"kind": "result-status", "query": "Verified", "limit": 1}]
        with mock.patch.object(result_lookup, "load_result_records",
                               wraps=result_lookup.load_result_records) as load:
            batch = bounded.batch_page(self.repo, self.rev, json.dumps(requests))
            self.assertEqual(load.call_count, 1)
        self.assertEqual([case["page"]["kind"] for case in batch["cases"]],
                         ["result-status", "literal", "result-status"])
        self.assertEqual(batch["cases"][2]["page"]["total_matching_records"], 1)

    def test_unclassified_pages_pin_and_explain_every_entry(self):
        self.make_records()
        pinned_clean = self.rev
        # More than five malformed records: the old examples were not pageable.
        for i in range(7):
            self.write(f"results/records/issue-{i:02}.md",
                       "# Missing fields\n**Status:** Candidate; review pending\n")
        self.write("results/records/issue-fenced.md",
                   "# Fenced\n" + chr(96)*3 + "\n**Status:** Candidate\n"
                   "**Dossier:** [Problem dossier](../../problems/alpha/README.md)\n"
                   "**Result:** r\n**Proof:** p\n**Checks:** c\n" + chr(96)*3 + "\n")
        self.write("results/records/issue-big.md", "x" * (64 * 1024 + 1))
        (self.repo / "results/records/issue-binary.md").write_bytes(b"\xff")
        (self.repo / "results/records/issue-link.md").symlink_to("card-0001.md")
        self.git("add", ".")
        self.git("commit", "-qm", "unclassified fixtures")
        self.rev = self.git("rev-parse", "HEAD")
        dirty = self.rev
        with mock.patch.object(lookup, "research_documents", side_effect=AssertionError("unnecessary corpus read")):
            first = self.page("result-status", "Unclassified", limit=3)
            self.assertEqual(first["unclassified_count"], 11)
            self.assertEqual(first["selection"], "Unclassified")
            self.assertNotIn("status", first)
            self.assertEqual(first["next_offset"], 3)
            all_rows = self.page("result-status", "Unclassified", limit=20)["rows"]
            self.assertEqual(len(all_rows), 11)
            self.assertEqual([r["source"] for r in all_rows], sorted(r["source"] for r in all_rows))
            self.assertEqual(self.page("result-status", "Unclassified", offset=3, limit=3)["rows"], all_rows[3:6])
            self.assertIsNone(self.page("result-status", "Unclassified", offset=9, limit=3)["next_offset"])
            self.assertEqual(self.page("result-status", "Unclassified", offset=99)["rows"], [])
            ordinary = next(r for r in all_rows if r["source"].endswith("issue-00.md"))
            self.assertIn("Status: expected exactly one bare Candidate or Verified", ordinary["diagnostic"])
            self.assertIn("Dossier:", ordinary["diagnostic"])
            self.assertEqual(ordinary["blob"], self.git("rev-parse", dirty + ":" + ordinary["source"]))
            self.assertIn(dirty, ordinary["url"])
            by_name = {r["source"].split("/")[-1]: r for r in all_rows}
            self.assertEqual(by_name["issue-binary.md"]["diagnostic"], "invalid UTF-8")
            self.assertIn("outside fenced code", by_name["issue-fenced.md"]["diagnostic"])
            self.assertEqual(by_name["issue-link.md"]["mode"], "120000")
            self.assertEqual(by_name["issue-big.md"]["bytes"], 64 * 1024 + 1)
            self.assertNotIn("diagnostic", by_name["issue-link.md"])
            cases = [{"kind": "result-status", "query": "Unclassified", "limit": 3},
                     {"kind": "result-status", "query": "Candidate", "limit": 3}]
            with mock.patch.object(result_lookup, "load_result_records",
                                   wraps=result_lookup.load_result_records) as load:
                batch = bounded.batch_page(self.repo, dirty, json.dumps(cases))
                self.assertEqual(load.call_count, 1)
                self.assertEqual(batch["cases"][0]["page"], first)
        self.assertEqual(bounded.lookup_page(self.repo, pinned_clean, "result-status", "Unclassified")["rows"], [])
        self.write("results/records/issue-00.md", "# changed after pin\n")
        self.git("add", ".")
        self.git("commit", "-qm", "moved live revision")
        self.assertEqual(bounded.lookup_page(self.repo, dirty, "result-status", "Unclassified", limit=3), first)
        for query in ("unclassified", "Unclassified:pending", "Unclassified@Checks:pending"):
            with self.assertRaises(ValueError):
                self.page("result-status", query)

    def test_result_status_explicit_evidence_fields(self):
        self.make_records(5)
        for i, proof, checks in (
                (0, "x" * 340 + " [Lean](../../problems/alpha/sims/P.lean)", "review pending"),
                (2, "analytic proof", "[Lean](../../problems/alpha/sims/Q.lean)"),
                (4, "Both.lean", "also both.lean"),
                (1, "verified.lean", "verified.lean")):
            path = f"results/records/card-{i:04d}.md"
            card = (self.repo / path).read_text(encoding="utf-8")
            card = card.replace("**Proof:** proof link", "**Proof:** " + proof)
            card = card[:card.index("**Checks:** ")] + "**Checks:** " + checks + "\n"
            self.write(path, card)
        # A match in Result alone is not evidence; nor may it cross fields.
        path = "results/records/card-0006.md"
        self.write(path, "# Result only\n\n**Status:** Candidate\n"
                   "**Dossier:** [Problem dossier](../../problems/alpha/README.md)\n"
                   "**Result:** false.lean\n**Proof:** ends.\n**Checks:** lean begins\n")
        self.git("add", ".")
        self.git("commit", "-qm", "explicit evidence fixture")
        self.rev = self.git("rev-parse", "HEAD")
        p = self.page("result-status", "Candidate@Evidence:.LEAN", limit=2)
        self.assertEqual(p["total_matching_records"], 3)
        self.assertEqual(p["field_selector"], "Evidence")
        self.assertEqual(p["field_literal"], ".LEAN")
        self.assertEqual(p["next_offset"], 2)
        a, b = p["rows"]
        self.assertEqual([a["title"], b["title"]], ["Card 0", "Card 2"])
        self.assertEqual(a["matched_fields"], ["Proof"])
        self.assertEqual(b["matched_fields"], ["Checks"])
        self.assertTrue(a["proof_truncated_before"])
        self.assertIn("P.lean", a["proof_preview"])
        self.assertLessEqual(len(a["proof_preview"]), 240)
        self.assertNotIn("proof", a)
        self.assertNotIn("checks", a)
        self.assertNotIn("checks_preview", a)
        self.assertEqual(a["match_line"], a["proof_line"])
        self.assertTrue(a["url"].endswith("#L" + str(a["proof_line"])))
        self.assertEqual(b["match_line"], b["checks_line"])
        exact = bounded.record_page(self.repo, self.rev, a["source"], a["match_line"], a["blob"])
        self.assertTrue(exact["text"].startswith("**Proof:** "))
        page2 = self.page("result-status", p["query"], offset=p["next_offset"], limit=2)
        self.assertEqual(page2["rows"][0]["matched_fields"], ["Proof", "Checks"])
        self.assertEqual(page2["rows"][0]["match_field"], "Proof")
        self.assertIsNone(page2["next_offset"])
        for query, n in (("Candidate@Proof:.lean", 2), ("Candidate@Checks:.lean", 2),
                         ("Candidate:.lean", 2), ("Verified@Evidence:.lean", 1),
                         ("Candidate@Evidence:ends.lean", 0)):
            self.assertEqual(self.page("result-status", query)["total_matching_records"], n)
        for query in ("Candidate@Proof", "Candidate@Evidence:", "Candidate@Result:.lean",
                      "Candidate@proof:.lean", "Candidate@@Proof:.lean"):
            with self.assertRaises(ValueError):
                self.page("result-status", query)
        # Explicit selectors are also valid in the existing bounded batch mode.
        cases = [{"kind": "result-status", "query": "Candidate@Proof:.lean", "limit": 1},
                 {"kind": "result-status", "query": "Candidate@Evidence:.lean", "limit": 1}]
        with mock.patch.object(result_lookup, "load_result_records",
                               wraps=result_lookup.load_result_records) as load:
            batch = bounded.batch_page(self.repo, self.rev, json.dumps(cases))
            self.assertEqual(load.call_count, 1)
        self.assertEqual([c["page"]["total_matching_records"] for c in batch["cases"]], [2, 3])

    def test_result_status_checks_any_literal_union(self):
        self.make_records(7)
        for i, proof, checks in (
                (0, "proof link", "x" * 350 + " second independent; REVIEW A pending"),
                (2, "proof link", "review B pending"),
                (4, "proof link", "one further independent [literal.*]"),
                (6, "second independent", "no outstanding item"),
                (1, "proof link", "second independent")):
            path = f"results/records/card-{i:04d}.md"
            card = (self.repo / path).read_text(encoding="utf-8")
            card = card.replace("**Proof:** proof link", "**Proof:** " + proof)
            card = card[:card.index("**Checks:** ")] + "**Checks:** " + checks + "\n"
            self.write(path, card)
        self.git("add", ".")
        self.git("commit", "-qm", "ChecksAny fixture")
        self.rev = self.git("rev-parse", "HEAD")
        terms = ["review A pending", "second independent", "review B pending",
                 "one further independent"]
        query = "Candidate@ChecksAny:" + json.dumps(terms)
        page = self.page("result-status", query, limit=2)
        self.assertEqual(page["field_selector"], "ChecksAny")
        self.assertEqual(page["field_literals"], terms)
        self.assertEqual(page["total_matching_records"], 3)
        self.assertEqual(page["next_offset"], 2)
        self.assertEqual([row["title"] for row in page["rows"]], ["Card 0", "Card 2"])
        first, second = page["rows"]
        self.assertEqual(first["matched_literal_indices"], [0, 1])
        self.assertEqual(second["matched_literal_indices"], [2])
        self.assertEqual(first["matched_fields"], ["Checks"])
        self.assertEqual(first["match_line"], first["checks_line"])
        self.assertTrue(first["checks_truncated_before"])
        self.assertIn("second independent", first["checks_preview"])
        self.assertLessEqual(len(first["checks_preview"]), 240)
        exact = bounded.record_page(self.repo, self.rev, first["source"],
                                    first["match_line"], first["blob"])
        self.assertIn("REVIEW A pending", exact["text"])
        tail = self.page("result-status", query, offset=page["next_offset"], limit=2)
        self.assertEqual([row["title"] for row in tail["rows"]], ["Card 4"])
        self.assertEqual(tail["rows"][0]["matched_literal_indices"], [3])
        self.assertIsNone(tail["next_offset"])
        self.assertEqual(self.page("result-status", query.replace("Candidate", "Verified"))
                         ["total_matching_records"], 1)
        self.assertEqual(self.page("result-status", 'Candidate@ChecksAny:["[literal.*]","not present"]')
                         ["total_matching_records"], 1)
        self.assertEqual(self.page("result-status", 'Candidate@ChecksAny:["x.*second","no match"]')
                         ["total_matching_records"], 0)
        self.assertEqual(self.page("result-status", "Candidate:review A pending")
                         ["total_matching_records"], 1)
        for suffix in ("", "[]", '["a"]', '["A","a"]', '["a"," "]',
                       '["a",3]', '["a","b\\n"]', '["a","\\ud800"]',
                       json.dumps([str(i) for i in range(9)]), '{"a":"b"}',
                       '["a","b"', '["a","' + "z" * 200 + '"]'):
            with self.subTest(suffix=suffix), self.assertRaises(ValueError):
                self.page("result-status", "Candidate@ChecksAny:" + suffix)
        cases = [{"kind": "result-status", "query": query, "limit": 20},
                 {"kind": "result-status", "query": "Candidate:review A pending", "limit": 20}]
        with mock.patch.object(result_lookup, "load_result_records",
                               wraps=result_lookup.load_result_records) as load:
            batch = bounded.batch_page(self.repo, self.rev, json.dumps(cases))
            self.assertEqual(load.call_count, 1)
        self.assertEqual([c["page"]["total_matching_records"] for c in batch["cases"]], [3, 1])

    def test_result_status_lean_paths_exact_pins_and_batch(self):
        self.make_records(5)
        for i, field, target in ((0, "Proof", "P.lean"), (2, "Checks", "Q.lean#theorem")):
            path = f"results/records/card-{i:04d}.md"
            card = (self.repo / path).read_text(encoding="utf-8")
            lines = card.splitlines()
            prefix = f"**{field}:** "
            lines = [prefix + f"[Lean](../../problems/alpha/sims/{target})"
                     if line.startswith(prefix) else line for line in lines]
            self.write(path, "\n".join(lines) + "\n")
        p = "problems/alpha/sims/P.lean"
        q = "problems/alpha/sims/Q.lean"
        self.write(p, "theorem p : True := trivial\n")
        self.write(q, "theorem q : True := trivial\n")
        self.write("problems/alpha-extra/sims/Other.lean", "not in selected dossier\n")
        self.write("sims/Shared.lean", "outside selected dossier\n")
        (self.repo / "problems/alpha/sims/Link.lean").symlink_to("P.lean")
        self.git("add", ".")
        self.git("commit", "-qm", "Lean metadata fixture")
        self.rev = self.git("rev-parse", "HEAD")
        pinned = self.rev
        self.write("problems/alpha/sims/Untracked.lean", "not committed\n")
        with mock.patch.object(subprocess, "check_output",
                               wraps=subprocess.check_output) as git:
            page = self.page("result-status", "Candidate@Lean", limit=3)
            calls = [call.args[0] for call in git.call_args_list]
        self.assertEqual(page["total_matching_pairs"], 6)
        self.assertEqual(page["total_matching_records"], 3)
        self.assertEqual(page["total_matching_files"], 2)
        self.assertEqual(page["total_matching_dossiers"], 1)
        self.assertEqual(page["skipped_nonordinary_lean_entries"], 1)
        self.assertEqual(page["next_offset"], 3)
        self.assertEqual([row["lean_path"] for row in page["rows"]], [p, q, p])
        self.assertEqual(page["rows"][0]["linked_fields"], ["Proof"])
        self.assertEqual(page["rows"][1]["linked_fields"], [])
        self.assertEqual(page["rows"][0]["lean_blob"], self.git("rev-parse", pinned + ":" + p))
        self.assertIn(pinned, page["rows"][0]["lean_url"])
        self.assertEqual(len([c for c in calls if c[:5] ==
                              ["git", "ls-tree", "-r", "-z", "--full-tree"]]), 1)
        tail = self.page("result-status", "Candidate@Lean", offset=3, limit=3)
        self.assertEqual(tail["rows"][0]["linked_fields"], ["Checks"])
        self.assertIsNone(tail["next_offset"])
        filtered = self.page("result-status", "Candidate@Lean:q.LEAN")
        self.assertEqual(filtered["total_matching_pairs"], 3)
        self.assertTrue(all(row["lean_path"] == q for row in filtered["rows"]))
        self.assertEqual(self.page("result-status", "Verified@Lean")["total_matching_pairs"], 4)
        self.assertEqual(self.page("result-status", "Candidate@Lean:no-such")["rows"], [])
        self.assertEqual(self.page("result-status", "Candidate@Lean", offset=100)["rows"], [])
        for query in ("Candidate@Lean:", "Candidate@lean", "Candidate@Lean:\n"):
            with self.assertRaises(ValueError):
                self.page("result-status", query)
        cases = [{"kind": "result-status", "query": "Candidate@Lean", "limit": 1},
                 {"kind": "result-status", "query": "Candidate@Lean:q.lean", "limit": 1}]
        with mock.patch.object(result_lookup, "load_lean_inventory",
                               wraps=result_lookup.load_lean_inventory) as inventory:
            batch = bounded.batch_page(self.repo, pinned, json.dumps(cases))
            self.assertEqual(inventory.call_count, 1)
        self.assertEqual([c["page"]["total_matching_pairs"] for c in batch["cases"]], [6, 3])
        self.write(p, "theorem p : True := by trivial\n")
        self.git("add", p)
        self.git("commit", "-qm", "new Lean revision")
        self.rev = self.git("rev-parse", "HEAD")
        self.assertEqual(bounded.lookup_page(self.repo, pinned, "result-status",
                                            "Candidate@Lean", limit=3), page)
        self.assertNotEqual(self.page("result-status", "Candidate@Lean")["rows"][0]["lean_blob"],
                            page["rows"][0]["lean_blob"])


    def test_result_status_linked_lean_with_checks_conjunction(self):
        self.make_records(7)
        root = "problems/alpha/sims/"
        p, q = root + "P.lean", root + "Q.lean.gz"
        self.write(p, "theorem p : True := trivial\n")
        # Metadata only: deliberately not a valid gzip archive.
        self.write(q, "not gzip\n")
        link = lambda name: f"[source](../../{root}{name})"
        for i, proof, checks in (
                (0, link("P.lean") + " " + link("Q.lean.gz#theorem"),
                 "x" * 350 + " ACCEPT; second independent review pending [literal.*]"),
                (2, "analytic proof", "second independent review pending " + link("P.lean")),
                (4, "ACCEPT " + link("P.lean"), "second independent review pending"),
                (6, "analytic proof", "ACCEPT; second independent review pending"),
                (1, link("Q.lean.gz"), "ACCEPT; second independent review pending")):
            path = f"results/records/card-{i:04d}.md"
            card = (self.repo / path).read_text(encoding="utf-8")
            card = card.replace("**Proof:** proof link", "**Proof:** " + proof)
            card = card[:card.index("**Checks:** ")] + "**Checks:** " + checks + "\n"
            self.write(path, card)
        self.git("add", ".")
        self.git("commit", "-qm", "linked Lean Checks fixture")
        self.rev = self.git("rev-parse", "HEAD")
        pinned = self.rev
        terms = ["accept", "SECOND", "pending"]
        query = "Candidate@LeanLinkedChecks:" + json.dumps(terms)
        page = self.page("result-status", query, limit=1)
        self.assertEqual(page["field_selector"], "LeanLinkedChecks")
        self.assertEqual(page["checks_literals"], terms)
        self.assertEqual(page["total_matching_records"], 1)
        self.assertEqual(page["total_matching_pairs"], 2)
        self.assertEqual(page["total_matching_files"], 2)
        self.assertEqual(page["next_offset"], 1)
        row = page["rows"][0]
        self.assertEqual(row["title"], "Card 0")
        self.assertEqual(row["lean_path"], p)
        self.assertEqual(row["lean_blob"], self.git("rev-parse", pinned + ":" + p))
        self.assertEqual(row["linked_fields"], ["Proof"])
        self.assertTrue(row["checks_truncated_before"])
        self.assertIn("ACCEPT", row["checks_preview"])
        self.assertLessEqual(len(row["checks_preview"]), 240)
        self.assertTrue(row["checks_url"].endswith("#L" + str(row["checks_line"])))
        self.assertIn(pinned, row["checks_url"])
        exact = bounded.record_page(self.repo, pinned, row["source"], row["checks_line"], row["blob"])
        self.assertIn("second independent review pending", exact["text"])
        tail = self.page("result-status", query, offset=1, limit=1)
        self.assertEqual(tail["rows"][0]["lean_path"], q)
        self.assertEqual(tail["rows"][0]["lean_transport"], "gzip")
        self.assertIsNone(tail["next_offset"])
        self.assertEqual(self.page("result-status", query.replace("Candidate", "Verified"))
                         ["total_matching_records"], 1)
        self.assertEqual(self.page("result-status", 'Candidate@LeanLinkedChecks:["[literal.*]"]')
                         ["total_matching_records"], 1)
        self.assertEqual(self.page("result-status", 'Candidate@LeanLinkedChecks:["literal.Z"]')
                         ["total_matching_records"], 0)
        self.assertEqual(self.page("result-status", 'Candidate@LeanLinkedChecks:["second","absent"]')
                         ["total_matching_pairs"], 0)
        for suffix in ("", "[]", '["a","A"]', '["a",3]', '["a","b\\n"]',
                       '["\\ud800"]', json.dumps([str(i) for i in range(9)])):
            with self.subTest(suffix=suffix), self.assertRaises(ValueError):
                self.page("result-status", "Candidate@LeanLinkedChecks:" + suffix)
        cases = [{"kind": "result-status", "query": "Candidate@LeanLinked", "limit": 1},
                 {"kind": "result-status", "query": query, "limit": 1}]
        with mock.patch.object(result_lookup, "load_lean_inventory",
                               wraps=result_lookup.load_lean_inventory) as inventory:
            batch = bounded.batch_page(self.repo, pinned, json.dumps(cases))
            self.assertEqual(inventory.call_count, 1)
        self.assertEqual([case["page"]["total_matching_pairs"] for case in batch["cases"]], [4, 2])
        self.assertNotIn("checks_literals", batch["cases"][0]["page"])
        self.write(p, "theorem p : True := by trivial\n")
        self.git("add", p)
        self.git("commit", "-qm", "new source")
        self.rev = self.git("rev-parse", "HEAD")
        self.assertEqual(bounded.lookup_page(self.repo, pinned, "result-status", query, limit=1), page)
        self.assertNotEqual(self.page("result-status", query)["rows"][0]["lean_blob"], row["lean_blob"])

    def test_result_status_linked_artifacts_literal_pins_and_batch(self):
        self.make_records(5)
        root = "problems/alpha/sims/"
        paths = [root + "check.py", root + "proof.cpp", root + "space [1].py",
                 root + "check.py.gz", root + "unlinked.py"]
        for p in paths:
            self.write(p, "not executed\n")
        self.write("problems/other/foreign.py", "not executed\n")
        (self.repo / (root + "symlink.py")).symlink_to("check.py")
        self.write(root + "directory.py/child.txt", "not executed\n")
        def link(path):
            return f"[artifact](../../{path})"
        for i, proof, checks in (
                (0, " ".join(map(link, [paths[0], paths[1], root + "missing.py",
                                         root + "symlink.py", root + "directory.py",
                                         paths[3], "problems/other/foreign.py"])),
                 "ACCEPT; second review pending " + link(paths[0]) + " " +
                 link(root + "space%20%5B1%5D.py")),
                (1, link(paths[0]), "ACCEPT; second review pending"),
                (2, link(paths[0]), "priority pending"),
                (4, "unlinked.py and check.py", "ACCEPT; second review pending")):
            path = f"results/records/card-{i:04d}.md"
            card = (self.repo / path).read_text(encoding="utf-8")
            card = card.replace("**Proof:** proof link", "**Proof:** " + proof)
            card = card[:card.index("**Checks:** ")] + "**Checks:** " + checks + "\n"
            self.write(path, card)
        self.git("add", ".")
        self.git("commit", "-qm", "explicit linked artifact fixture")
        self.rev = self.git("rev-parse", "HEAD")
        pinned = self.rev
        query = 'Candidate@LinkedArtifacts:{"suffixes":[".py",".cpp"],"checks":["SECOND","pending"]}'
        page = self.page("result-status", query, limit=2)
        self.assertEqual(page["field_selector"], "LinkedArtifacts")
        self.assertEqual(page["total_matching_records"], 1)
        self.assertEqual(page["total_matching_pairs"], 3)
        self.assertEqual(page["total_matching_files"], 3)
        self.assertEqual(page["unresolved_link_pairs"], 3)
        self.assertEqual(page["next_offset"], 2)
        first = page["rows"][0]
        self.assertEqual(first["artifact_path"], paths[0])
        self.assertEqual(first["artifact_blob"], self.git("rev-parse", pinned + ":" + paths[0]))
        self.assertEqual(first["linked_fields"], ["Proof", "Checks"])
        self.assertIn(pinned, first["artifact_url"])
        self.assertIn("second review pending", first["checks_preview"])
        tail = self.page("result-status", query, offset=2)
        self.assertEqual(tail["rows"][0]["artifact_path"], paths[2])
        self.assertIsNone(tail["next_offset"])
        self.assertEqual(self.page("result-status", query.replace("Candidate", "Verified"))
                         ["total_matching_pairs"], 1)
        broad = 'Candidate@LinkedArtifacts:{"suffixes":[".py.gz"],"checks":[]}'
        self.assertEqual(self.page("result-status", broad)["rows"][0]["artifact_path"], paths[3])
        cases = [{"kind": "result-status", "query": query, "limit": 1},
                 {"kind": "result-status", "query": broad, "limit": 1}]
        batch = bounded.batch_page(self.repo, pinned, json.dumps(cases))
        self.assertEqual([case["page"]["total_matching_pairs"] for case in batch["cases"]], [3, 1])
        for bad in ('{}', '{"suffixes":["*.py"],"checks":[]}',
                    '{"suffixes":[".py",".py"],"checks":[]}',
                    '{"suffixes":[".py"],"checks":["a","A"]}',
                    '{"suffixes":[".py"],"checks":null}',
                    '{"suffixes":[".py"],"checks":[],"checks":[]}'):
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                self.page("result-status", "Candidate@LinkedArtifacts:" + bad)
        self.write(paths[0], "changed\n")
        self.git("add", paths[0])
        self.git("commit", "-qm", "new checker")
        self.rev = self.git("rev-parse", "HEAD")
        self.assertEqual(bounded.lookup_page(self.repo, pinned, "result-status", query, limit=2), page)
        self.assertNotEqual(self.page("result-status", query)["rows"][0]["artifact_blob"],
                            first["artifact_blob"])

    def test_result_status_lean_archive_and_record_link_filter(self):
        import gzip

        self.make_records(5)
        root = "problems/alpha/sims/"
        archive = root + "G.lean.gz"
        plain = root + "P.lean"
        other = root + "Z.lean.gz"
        self.write(plain, "theorem p : True := trivial\n")
        (self.repo / archive).write_bytes(gzip.compress(b"theorem g : True := trivial\n", mtime=0))
        # Metadata-only lookup must not decode or certify an archive.
        (self.repo / other).write_bytes(b"not gzip")
        self.write(root + "Ignored.lean.gz.bak", "not a source\n")
        self.write("problems/alpha-extra/sims/Other.lean.gz", "outside dossier\n")
        self.write("sims/Shared.lean.gz", "outside dossier\n")
        (self.repo / (root + "Link.lean.gz")).symlink_to("G.lean.gz")

        def set_field(i, field, target):
            path = f"results/records/card-{i:04d}.md"
            body = (self.repo / path).read_text(encoding="utf-8")
            prefix = f"**{field}:** "
            self.write(path, "\n".join(prefix + target if line.startswith(prefix) else line
                                        for line in body.splitlines()) + "\n")

        link = lambda name: f"[source](../../{root}{name})"
        set_field(0, "Proof", link("G.lean.gz#theorem") + " " + link("P.lean"))
        set_field(0, "Checks", link("G.lean.gz"))
        set_field(2, "Checks", link("P.lean"))
        set_field(1, "Checks", link("G.lean.gz"))
        self.git("add", ".")
        self.git("commit", "-qm", "archive and link fixture")
        self.rev = self.git("rev-parse", "HEAD")
        pinned = self.rev
        old_blob = self.git("rev-parse", pinned + ":" + archive)
        (self.repo / (root + "Untracked.lean.gz")).write_bytes(b"untracked")

        all_page = self.page("result-status", "Candidate@Lean")
        self.assertEqual(all_page["total_matching_pairs"], 9)
        self.assertEqual(all_page["total_matching_files"], 3)
        self.assertEqual(all_page["total_matching_records"], 3)
        self.assertEqual(all_page["skipped_nonordinary_lean_entries"], 1)
        self.assertEqual(all_page["inventory_formats"], ["plain", "gzip"])
        self.assertEqual([r["lean_path"] for r in all_page["rows"][:3]],
                         [archive, plain, other])
        self.assertEqual([r["lean_transport"] for r in all_page["rows"][:3]],
                         ["gzip", "plain", "gzip"])

        page = self.page("result-status", "Candidate@LeanLinked", limit=2)
        self.assertEqual(page["field_selector"], "LeanLinked")
        self.assertEqual(page["total_matching_pairs"], 3)
        self.assertEqual(page["total_matching_records"], 2)
        self.assertEqual(page["total_matching_files"], 2)
        self.assertEqual(page["next_offset"], 2)
        self.assertEqual([r["lean_path"] for r in page["rows"]], [archive, plain])
        self.assertEqual(page["rows"][0]["linked_fields"], ["Proof", "Checks"])
        self.assertEqual(page["rows"][1]["linked_fields"], ["Proof"])
        self.assertEqual(page["rows"][0]["lean_blob"], old_blob)
        self.assertIn(pinned, page["rows"][0]["lean_url"])
        tail = self.page("result-status", "Candidate@LeanLinked", offset=2)
        self.assertEqual(tail["rows"][0]["lean_path"], plain)
        self.assertEqual(tail["rows"][0]["linked_fields"], ["Checks"])
        self.assertIsNone(tail["next_offset"])
        self.assertEqual(self.page("result-status", "Candidate@Lean:.LEAN.GZ")
                         ["total_matching_pairs"], 6)
        self.assertEqual(self.page("result-status", "Candidate@LeanLinked:.LEAN.GZ")
                         ["total_matching_pairs"], 1)
        self.assertEqual(self.page("result-status", "Verified@LeanLinked")
                         ["total_matching_pairs"], 1)
        self.assertEqual(self.page("result-status", "Candidate@LeanLinked:no-match")["rows"], [])
        for bad in ("Candidate@LeanLinked:", "Candidate@leanlinked", "Candidate@LeanLinked:\n"):
            with self.assertRaises(ValueError):
                self.page("result-status", bad)

        cases = [{"kind": "result-status", "query": "Candidate@Lean:.lean.gz"},
                 {"kind": "result-status", "query": "Candidate@LeanLinked"}]
        with mock.patch.object(result_lookup, "load_lean_inventory",
                               wraps=result_lookup.load_lean_inventory) as inventory:
            batch = bounded.batch_page(self.repo, pinned, json.dumps(cases))
        self.assertEqual(inventory.call_count, 1)
        self.assertEqual([c["page"]["total_matching_pairs"] for c in batch["cases"]], [6, 3])
        (self.repo / archive).write_bytes(gzip.compress(b"theorem g2 : True := trivial\n", mtime=0))
        self.git("add", archive)
        self.git("commit", "-qm", "new archive bytes")
        self.rev = self.git("rev-parse", "HEAD")
        self.assertEqual(bounded.lookup_page(self.repo, pinned, "result-status",
                                            "Candidate@LeanLinked", limit=2), page)
        self.assertNotEqual(self.page("result-status", "Candidate@LeanLinked")["rows"][0]["lean_blob"],
                            old_blob)


    def test_result_status_portfolio_exact_links_and_pins(self):
        self.make_records(7)
        header = "| Problem | Status | Current result / next obligation |\n|---|---|---|\n"
        table = (
            header +
            "| [Alpha](alpha/README.md) | Awaiting verification | "
            "[one](../results/records/card-0000.md) [repeat](../results/records/card-0000.md) "
            "[six](../results/records/card-0006.md) [old](../results/records/card-0001.md) "
            "[missing](../results/records/no-such.md) a\\|b |\n"
            "| [Other](alpha-extra/README.md) | Open for research | "
            "[cross](../results/records/card-0002.md) [also](../results/records/card-0006.md) |\n"
            "| [Alpha again](alpha/README.md) | Open for research | companion |\n")
        self.write("problems/README.md", table)
        self.git("add", ".")
        self.git("commit", "-qm", "compact portfolio fixture")
        self.rev = self.git("rev-parse", "HEAD")
        pinned = self.rev
        page = self.page("result-status", "Candidate@Portfolio", limit=2)
        self.assertEqual(page["relation_counts"], {"linked": 2, "unlinked": 1, "cross-dossier-only": 1})
        self.assertEqual(page["portfolio_blob"], self.git("rev-parse", pinned + ":problems/README.md"))
        self.assertEqual(page["portfolio_row_count"], 3)
        self.assertEqual(page["dangling_record_target_examples"], ["results/records/no-such.md"])
        self.assertEqual(page["next_offset"], 2)
        first, second = page["rows"]
        self.assertEqual(first["relation"], "linked")
        self.assertEqual(first["dossier_row_count"], 2)
        self.assertEqual(first["linked_row_count"], 1)
        self.assertEqual(first["linked_rows"][0]["line"], 3)
        self.assertEqual(first["linked_rows"][0]["status"], "Awaiting verification")
        self.assertEqual(second["relation"], "cross-dossier-only")
        self.assertEqual(second["same_dossier_link_count"], 0)
        tail = self.page("result-status", page["query"], offset=2, limit=2)
        self.assertEqual([x["relation"] for x in tail["rows"]], ["unlinked", "linked"])
        self.assertEqual(tail["rows"][1]["linked_row_count"], 2)
        self.assertEqual(tail["rows"][1]["same_dossier_link_count"], 1)
        self.assertIsNone(tail["next_offset"])
        self.assertEqual(self.page("result-status", "Verified@Portfolio:linked")["total_matching_records"], 1)
        queries = [{"kind": "result-status", "query": q, "limit": 1} for q in
                   ("Candidate@Portfolio:not-linked", "Candidate@Portfolio:unlinked")]
        with mock.patch.object(result_lookup, "load_portfolio_index",
                               wraps=result_lookup.load_portfolio_index) as load:
            batch = bounded.batch_page(self.repo, pinned, json.dumps(queries))
            self.assertEqual(load.call_count, 1)
        self.assertEqual([x["page"]["total_matching_records"] for x in batch["cases"]], [2, 1])
        for query in ("Candidate@Portfolio:", "Candidate@Portfolio:invalid", "Candidate@portfolio"):
            with self.assertRaises(ValueError):
                self.page("result-status", query)
        # Invalid live table must not be interpreted as an empty queue. Historical
        # exact-revision lookup remains reproducible after changing the worktree.
        self.write("problems/README.md", table.replace("a\\|b", "a|b"))
        self.git("add", "problems/README.md")
        self.git("commit", "-qm", "bad row")
        self.rev = self.git("rev-parse", "HEAD")
        with self.assertRaises(ValueError):
            self.page("result-status", "Candidate@Portfolio")
        self.assertEqual(bounded.lookup_page(self.repo, pinned, "result-status",
                                            "Candidate@Portfolio", limit=2), page)

    def test_dossier_coverage_exact_relations_and_pagination(self):
        self.make_records(3)
        # Multiple cards for one dossier, a record-only dossier whose card name
        # differs from its slug, an omitted direct tree, and non-indexed research.
        card = (self.repo / "results/records/card-0001.md").read_text(encoding="utf-8")
        self.write("results/records/closed-question.md", card.replace("/alpha/", "/closed/"))
        self.write("results/records/missing-question.md", card.replace("/alpha/", "/missing/"))
        self.write("results/records/malformed.md", "# Malformed\n")
        self.write("problems/closed/README.md", "closed work\n")
        self.write("problems/stray/README.md", "unindexed work\n")
        self.write("problems/stray/results/proof.md", "not a verified proof\n")
        self.write("problems/unused/sims/input", "support only\n")
        self.write("problems/README.md",
                   "| Problem | Status | Current result / next obligation |\n"
                   "|---|---|---|\n"
                   "| [Alpha](alpha/README.md) | Awaiting verification | work |\n"
                   "| [Other](alpha-extra/README.md) | Open for research | work |\n"
                   "| [Lost](lost/README.md) | Open for research | no directory |\n")
        self.git("add", ".")
        self.git("commit", "-qm", "dossier coverage fixture")
        self.rev = self.git("rev-parse", "HEAD")
        pinned = self.rev
        page = self.page("dossier-coverage", "all", limit=2)
        self.assertEqual(page["relation_counts"], {"both": 1, "record-only": 1,
                         "portfolio-only": 1, "missing-directory": 2, "unindexed": 2,
                         "unindexed-with-results": 1})
        self.assertEqual(page["directory_count"], 5)
        self.assertEqual(page["unclassified_count"], 1)
        self.assertEqual(page["total_matching_dossiers"], 7)
        self.assertEqual(page["next_offset"], 2)
        self.assertEqual(page["rows"][0]["dossier"], "problems/alpha-extra/README.md")
        self.assertEqual(page["rows"][1]["record_count"], 3)
        self.assertEqual(page["rows"][1]["candidate_count"], 2)
        self.assertEqual(page["rows"][1]["verified_count"], 1)
        closed = self.page("dossier-coverage", "record-only")["rows"][0]
        self.assertEqual(closed["dossier"], "problems/closed/README.md")
        self.assertEqual(closed["record_examples"][0]["source"], "results/records/closed-question.md")
        stray = self.page("dossier-coverage", "unindexed-with-results")["rows"][0]
        self.assertEqual(stray["dossier"], "problems/stray/README.md")
        self.assertEqual(stray["readme_blob"], self.git("rev-parse", pinned + ":problems/stray/README.md"))
        self.assertEqual(stray["results_tree"], self.git("rev-parse", pinned + ":problems/stray/results"))
        self.assertEqual(self.page("dossier-coverage", "unindexed", offset=1, limit=1)
                         ["rows"][0]["dossier"], "problems/unused/README.md")
        with mock.patch.object(result_lookup, "load_dossier_coverage",
                               wraps=result_lookup.load_dossier_coverage) as load:
            batch = bounded.batch_page(self.repo, pinned, json.dumps([
                {"kind": "dossier-coverage", "query": "unindexed-with-results", "limit": 1},
                {"kind": "result-status", "query": "Candidate@Portfolio", "limit": 1},
                {"kind": "dossier-coverage", "query": "missing-directory", "limit": 1}]))
            self.assertEqual(load.call_count, 1)
        self.assertEqual(batch["cases"][2]["page"]["total_matching_dossiers"], 2)
        self.write("problems/unused/results/new.md", "new work\n")
        self.git("add", ".")
        self.git("commit", "-qm", "later directory result")
        self.rev = self.git("rev-parse", "HEAD")
        self.assertEqual(bounded.lookup_page(self.repo, pinned, "dossier-coverage", "all", limit=2), page)
        self.assertEqual(self.page("dossier-coverage", "unindexed-with-results")["total_matching_dossiers"], 2)
        with self.assertRaises(ValueError):
            self.page("dossier-coverage", "unknown")

    def test_result_status_cli(self):
        self.make_records()
        command = [sys.executable, bounded.__file__, "--repo", str(self.repo),
                   "--revision", self.rev, "--kind", "result-status",
                   "--query", "Candidate", "--limit", "1"]
        logs = [json.loads(line) for line in subprocess.check_output(command, text=True).splitlines()]
        self.assertEqual(logs[0]["total_matching_records"], 2)
        self.assertEqual(logs[1]["status"], "Candidate")

    def test_batch_cli_artifact_and_log_case_numbers(self):
        query = json.dumps([{"kind": "slug", "query": "alpha", "limit": 1},
                            {"kind": "literal", "query": "not found", "limit": 1}])
        output = self.repo / "batch.json"
        command = [sys.executable, bounded.__file__, "--repo", str(self.repo),
                   "--revision", self.rev, "--kind", "batch", "--query", query,
                   "--output", str(output)]
        logs = [json.loads(line) for line in subprocess.check_output(command, text=True).splitlines()]
        artifact = json.loads(output.read_text(encoding="utf-8"))
        self.assertEqual(artifact["case_count"], 2)
        self.assertEqual([row["case"] for row in logs[1:]], [0, 0, 1])
        self.assertEqual(logs[2]["row"], artifact["cases"][0]["page"]["rows"][0])
        failed = subprocess.run(command + ["--offset", "1"], capture_output=True, text=True)
        self.assertEqual(failed.returncode, 2)
        self.assertIn("per-case paging", failed.stderr)


if __name__ == "__main__":
    unittest.main()
