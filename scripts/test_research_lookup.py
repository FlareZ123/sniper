import unittest
from research_lookup import audit, local_targets, lookup


class ResearchLookupTests(unittest.TestCase):
    def test_exact_slug_and_deduplication(self):
        doc = "\n".join([
            "[a](../problems/a/README.md) [proof](../problems/a/im-results/proof.md#proof)",
            "[ab](../problems/ab/README.md)",
            "[dir](../problems/a/)",
            "[a](https://example.com/problems/a/README.md)",
        ])
        self.assertEqual(lookup("a", "results/README.md", doc), [1, 3])

    def test_portfolio_relative_links(self):
        self.assertEqual(lookup("a", "problems/README.md", "| [a](a/README.md) |"), [1])

    def test_skip_external_anchor_and_fences(self):
        doc = "[here](#section) [remote](https://example.com)\n```md\n[x](missing.md)\n```\n[x](a%20b.md#h)"
        self.assertEqual(list(local_targets("results/README.md", doc)), [(5, "results/a b.md")])

    def test_audit_paths_and_directory_links(self):
        doc = {"results/README.md": "[directory](../problems/a/) [proof](../problems/a/proof.md)\n[bad](../problems/a/bad.md)"}
        self.assertEqual(audit(doc, {"problems/a/proof.md"}), [("results/README.md", 2, "problems/a/bad.md")])

    def test_escape_from_root_is_not_valid(self):
        self.assertEqual(audit({"results/README.md": "[bad](../../outside.md)"}, set()), [("results/README.md", 1, "../outside.md")])


if __name__ == "__main__":
    unittest.main()
