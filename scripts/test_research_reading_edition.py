#!/usr/bin/env python3
import tempfile
import unittest
from pathlib import Path

from research_reading_edition import Edition, filename, problem_page, primary_problem, relative_link

REV = "1" * 40
CAT = "results/partial-results.md"
ROOT = "results/README.md"
PORT = "problems/README.md"
SHARD = "results/catalog-details-20261204-demo.md"
PIN = "a" * 40


class ReadingEditionTest(unittest.TestCase):
    def setUp(self):
        self.docs = {
            ROOT: b"# Results\n\n**Existing count, unchanged.** [Partial](partial-results.md#entry-example)\n",
            CAT: ('# Partial\n\n<a name="entry-example"></a>\n### Example\n\n'
                  '[Proof](../problems/example/proof.md#L7) blob ' + PIN +
                  '\n[Detail](catalog-details-20261204-demo.md#entry-detail)\n'
                  '<script>alert(1)</script> [bad](javascript:alert) [unsafe](//example.org)\n'
                  '- <a name="entry-inline"></a> **Second**\n').encode(),
            SHARD: b'<a name="entry-detail"></a>\n### Detailed account\n[Back](partial-results.md#entry-example)\n',
            PORT: ('# Portfolio\n\n| Problem | Status | Current result / next obligation |\n'
                   '|---|---|---|\n| [Example](example/README.md) | Partial; pending | a\\|b [Proof](example/proof.md) |\n'
                   '| malformed | row |\n').encode(),
        }

    def test_export(self):
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp) / "edition"
            Edition(REV, self.docs).generate(out)
            root = (out / filename(ROOT)).read_text()
            cat = (out / filename(CAT)).read_text()
            port = (out / filename(PORT)).read_text()
            self.assertIn(filename(CAT) + "#entry-example", root)
            self.assertIn('id="entry-example"', cat)
            self.assertIn('id="entry-inline"', cat)
            self.assertIn(filename(SHARD) + "#entry-detail", cat)
            self.assertIn("/blob/" + REV + "/problems/example/proof.md#L7", cat)
            self.assertIn(PIN, cat)
            self.assertIn("&lt;script&gt;alert(1)&lt;/script&gt;", cat)
            self.assertNotIn('href="javascript:', cat)
            self.assertNotIn('href="//example.org', cat)
            self.assertIn("Partial; pending", port)
            self.assertIn(r"a\|b", port)
            self.assertIn("malformed", port)
            self.assertIn("Existing count, unchanged.", root)
            for path, raw in self.docs.items():
                self.assertEqual(raw, (out / "raw" / filename(path).replace(".html", ".md")).read_bytes())
            with self.assertRaises(FileExistsError):
                Edition(REV, self.docs).generate(out)

    def test_problem_navigator_literal_associations(self):
        docs = dict(self.docs)
        docs[PORT] = (b"# Portfolio\n| Problem | Status | Current result / next obligation |\n"
                      b"|---|---|---|\n"
                      b"| [Example](example/README.md) | Partial; pending | [Anchor only](../results/partial-results.md#entry-anchor-only) |\n"
                      b"| [Other](other/README.md) | Exact other wording | no obligation inferred |\n"
                      b"| [No catalog](no-catalog/README.md) | Unclassified in this fixture | none |\n"
                      b"| [Ambiguous](one/README.md) [Other](two/README.md) | Unknown | both |\n"
                      b"| [Example duplicate](example/README.md) | Duplicate fixture row | preserved |\n")
        docs[CAT] += (b'\n<a name="entry-anchor-only"></a>\n### Link from portfolio only\n'
                      b'\n<a name="entry-both"></a>\n### Shared record\n'
                      b'[A](../problems/example/proof.md) [B](../problems/other/README.md) '
                      b'[A again](../problems/example/review.md)\n'
                      b'\n<a name="entry-unrelated"></a>\n### Unrelated\n'
                      b'[external](https://other.invalid/problems/example/proof.md)\n'
                      b'\n<a name="entry-encoded"></a>\n### Encoded directory\n'
                      b'[A](../problems/%65xample/README.md)\n')
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp) / "edition"
            edition = Edition(REV, docs)
            edition.generate(out)
            nav = (out / "problem-navigator.html").read_text()
            example = (out / problem_page("example")).read_text()
            other = (out / problem_page("other")).read_text()
            empty = (out / problem_page("no-catalog")).read_text()
            port = (out / filename(PORT)).read_text()
            cat = (out / filename(CAT)).read_text()
            self.assertIn(problem_page("example"), nav)
            self.assertIn("Partial; pending", example)
            self.assertIn("Duplicate fixture row", example)
            self.assertIn("Link from portfolio only", example)
            self.assertIn("Shared record", example)
            self.assertIn("Shared record", other)
            self.assertIn("Encoded directory", example)
            self.assertNotIn("Link from portfolio only", other)
            self.assertNotIn("### Unrelated", example)
            self.assertNotIn("other.invalid", example)
            self.assertNotIn("id=\"entry-both\"", example)
            self.assertIn("No matching literal catalog links", empty)
            self.assertNotIn(problem_page("one"), nav)
            self.assertIn(problem_page("example"), port)
            self.assertEqual(len([g for p, g in edition.problem_records["example"]
                                  if any("### Shared record" in s for _, s in g)]), 1)
            for path, group in edition.problem_records["example"]:
                target = (out / filename(path)).read_text()
                self.assertIn('id="record-line-' + str(group[0][0]) + '"', target)
            self.assertIn('id="entry-both"', cat)

    def test_complete_tree_navigation_in_edition(self):
        entries = [
            {"name": "example", "mode": "040000", "type": "tree", "sha": "2" * 40},
            {"name": "unmatched", "mode": "040000", "type": "tree", "sha": "3" * 40},
        ]
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp) / "edition"
            Edition(REV, self.docs, ("4" * 40, entries)).generate(out)
            home = (out / "index.html").read_text()
            nav = (out / "problem-navigator.html").read_text()
            tree = (out / "problem-directory.html").read_text()
            self.assertIn('href="problem-directory.html"', home)
            self.assertIn('href="problem-directory.html"', nav)
            self.assertIn('href="problem--example.html"', tree)
            self.assertIn("/tree/" + REV + "/problems/unmatched", tree)
            self.assertTrue((out / "problem-directory-tree.json").is_file())

    def test_problem_link_scope(self):
        self.assertEqual(primary_problem(["[A](a/README.md)", "status", "text"]), ("a", "A"))
        self.assertIsNone(primary_problem(["[A](a/README.md) [B](b/README.md)", "status", "text"]))
        self.assertIsNone(primary_problem(["[A](https://example.org/problems/a/README.md)", "status", "text"]))
        for target in ("../../problems/a/README.md", "../problems/a%5cREADME.md",
                       "//example.org/problems/a/README.md", "../problems/a/README.md?ref=main"):
            self.assertIsNone(relative_link(CAT, target))

    def test_ambiguous_and_ordinary_anchor_fallback(self):
        docs = dict(self.docs)
        docs[CAT] += b'<a name="entry-example"></a>\n'
        edition = Edition(REV, docs)
        self.assertIn("/blob/" + REV, edition.href(ROOT, "partial-results.md#entry-example"))
        self.assertIn("/blob/" + REV, edition.href(ROOT, "partial-results.md#ordinary-heading"))
        self.assertIsNone(edition.href(ROOT, "../../outside"))
        self.assertIsNone(edition.href(ROOT, "file:///etc/passwd"))


if __name__ == "__main__":
    unittest.main()
