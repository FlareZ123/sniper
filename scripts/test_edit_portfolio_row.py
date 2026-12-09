import unittest
from check_research_layout import HEADER
from edit_portfolio_row import replace_row, insert_row

DIVIDER = "|---|---|---|"
ROW = r"| [A](a/README.md) | Active | \(\eta\), sqrt(\|G\|) |"
OTHER = "| [A companion](a/README.md) | Candidate | Distinct question |"
PATHS = ["problems/README.md", "problems/a/README.md"]
PORTFOLIO = "\n".join([HEADER, DIVIDER, ROW, OTHER, "", "Notes", ""])

NEW = r"| [New question](a/README.md) | Proposed | \|D(-1)\| |"
class EditPortfolioTests(unittest.TestCase):
    def test_literal_replacement_preserves_backslashes_and_companion(self):
        new = ROW.replace("Active", "Candidate").replace(r"\eta", r"\theta")
        self.assertEqual(replace_row(PORTFOLIO, ROW, new, PATHS), PORTFOLIO.replace(ROW, new))

    def test_stale_or_duplicate_row_rejected(self):
        with self.assertRaisesRegex(ValueError, "found 0"):
            replace_row(PORTFOLIO, ROW.replace("Active", "Dormant"), ROW, PATHS)
        with self.assertRaisesRegex(ValueError, "found 2"):
            replace_row(PORTFOLIO.replace(ROW, ROW + "\n" + ROW), ROW, ROW, PATHS)

    def test_nested_row_and_extra_cell_rejected(self):
        with self.assertRaisesRegex(ValueError, "replacement rejected"):
            replace_row(PORTFOLIO, ROW, ROW[:-1] + OTHER, PATHS)
        with self.assertRaisesRegex(ValueError, "one complete"):
            replace_row(PORTFOLIO, ROW, ROW + " trailing text", PATHS)

    def test_disallows_unrelated_corruption(self):
        with self.assertRaisesRegex(ValueError, "replacement rejected"):
            replace_row(PORTFOLIO.replace(OTHER, OTHER + " stray |"), ROW, ROW, PATHS)

    def test_secondary_link_rejected_before_write(self):
        new = ROW[:-1] + "[proof](problems/a/proof.md) |"
        with self.assertRaisesRegex(ValueError, "untracked local link target"):
            replace_row(PORTFOLIO, ROW, new, PATHS + ["problems/a/proof.md"])
        valid = new.replace("](problems/a/proof.md)", "](a/proof.md)")
        self.assertIn(valid, replace_row(PORTFOLIO, ROW, valid, PATHS + ["problems/a/proof.md"]))

    def test_unchanged_first_link_required(self):
        with self.assertRaisesRegex(ValueError, "first problem link"):
            replace_row(PORTFOLIO, ROW, ROW.replace("[A]", "[B]"), PATHS)

    def test_crlf_preserved(self):
        text = PORTFOLIO.replace("\n", "\r\n")
        new = ROW.replace("Active", "Dormant")
        self.assertEqual(replace_row(text, ROW, new, PATHS), text.replace(ROW, new))

    def test_insert_before_footer_and_preserve_distinct_questions(self):
        self.assertEqual(insert_row(PORTFOLIO, NEW, PATHS), PORTFOLIO.replace(OTHER, OTHER + "\n" + NEW))

    def test_insert_crlf_and_unterminated_table(self):
        text = PORTFOLIO.replace("\n", "\r\n")
        self.assertEqual(insert_row(text, NEW, PATHS), text.replace(OTHER, OTHER + "\r\n" + NEW))
        no_footer = "\n".join([HEADER, DIVIDER, ROW])
        self.assertEqual(insert_row(no_footer, NEW, PATHS), no_footer + "\n" + NEW)

    def test_insert_rejects_duplicate_and_broken_pipes(self):
        with self.assertRaisesRegex(ValueError, "already present"):
            insert_row(PORTFOLIO, ROW, PATHS)
        with self.assertRaisesRegex(ValueError, "insertion rejected"):
            insert_row(PORTFOLIO, NEW.replace(r"\|", "|"), PATHS)

    def test_insert_rejects_detached_rows_and_untracked_links(self):
        with self.assertRaisesRegex(ValueError, "insertion rejected"):
            insert_row(PORTFOLIO + OTHER + "\n", NEW, PATHS)
        with self.assertRaisesRegex(ValueError, "untracked"):
            insert_row(PORTFOLIO, NEW.replace("a/README.md", "b/README.md"), PATHS)

    def test_insert_rejects_missing_header_separator(self):
        with self.assertRaisesRegex(ValueError, "separator"):
            insert_row(HEADER, NEW, PATHS)
        with self.assertRaisesRegex(ValueError, "insertion rejected"):
            insert_row(HEADER + "\nnot a divider\n", NEW, PATHS)


if __name__ == "__main__":
    unittest.main()
