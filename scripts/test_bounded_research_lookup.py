#!/usr/bin/env python3
"""Exercise real Git objects, historical pins, scope and bounded pagination."""
from pathlib import Path
import subprocess
import tempfile
import unittest

import bounded_research_lookup as bounded
import research_lookup as lookup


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


if __name__ == "__main__":
    unittest.main()
