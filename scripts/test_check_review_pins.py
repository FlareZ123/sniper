import unittest
from check_review_pins import compare, extract_pins, parse_tree, report_pins

A = "a" * 40
B = "b" * 40


class ReviewPinTests(unittest.TestCase):
    def test_adjacent_styles_and_multiple_pins(self):
        text = f"[p](../problems/a/p.md), blob `{A}`; [q](../problems/a/q.md) (exact blob {B})."
        self.assertEqual(list(extract_pins("results/README.md", text)), [
            ("results/README.md", 1, "problems/a/p.md", A, "local"),
            ("results/README.md", 1, "problems/a/q.md", B, "local"),
        ])

    def test_no_guessing_or_short_hashes(self):
        text = f"[p](../problems/a/p.md) and proof at blob {A}\n[p](../problems/a/p.md), blob abc123\n[p](../problems/a/p.md), blob {A}a\n[p](../other.md), blob {A}"
        self.assertEqual(list(extract_pins("results/README.md", text)), [])

    def test_historical_and_code_fences(self):
        url = f"https://github.com/FlareZ123/sniper/blob/{B}/problems/a/p.md"
        text = f"[old]({url}), blob {A}\n```md\n[p](../problems/a/p.md), blob {A}\n```"
        self.assertEqual(list(extract_pins("results/README.md", text)), [
            ("results/README.md", 1, url, A, "historical"),
        ])

    def test_portfolio_and_encoded_path(self):
        text = f"[p](a/p%20q.md#proof) (`blob {A.upper()}`)"
        self.assertEqual(list(extract_pins("problems/README.md", text)), [
            ("problems/README.md", 1, "problems/a/p q.md", A, "local"),
        ])

    def test_issues_only_keeps_counts_and_nonmatches(self):
        pins = [
            ("results/README.md", 1, "problems/a/p.md", A, "local"),
            ("results/README.md", 2, "problems/a/q.md", A, "local"),
            ("results/catalog-details-20261206-a.md", 3, "problems/a/missing.md", A, "local"),
            ("results/catalog-details-20261206-a.md", 4, "historical-url", B, "historical"),
        ]
        blobs = {"problems/a/p.md": A, "problems/a/q.md": B}
        full, concise = [], []
        self.assertEqual(report_pins(pins, blobs, emit=full.append), 1)
        self.assertEqual(report_pins(pins, blobs, issues_only=True, emit=concise.append), 1)
        self.assertEqual(concise, full[1:])
        self.assertIn("Explicit pin references: 1 match, 1 different, 1 missing, 1 historical", concise)
        self.assertEqual(report_pins(pins[:1], blobs, issues_only=True, emit=lambda line: None), 0)

    def test_tree_and_comparison(self):
        tree = f"100644 blob {A}\tproblems/a/p.md\0" + f"160000 commit {B}\tmodule\0"
        self.assertEqual(parse_tree(tree), {"problems/a/p.md": A})
        self.assertEqual(compare(A, A), "match")
        self.assertEqual(compare(A, B), "different")
        self.assertEqual(compare(A, None), "missing")


if __name__ == "__main__":
    unittest.main()
