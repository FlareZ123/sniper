#!/usr/bin/env python3
import tempfile
import unittest
from pathlib import Path

from research_reading_edition import Edition, filename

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
