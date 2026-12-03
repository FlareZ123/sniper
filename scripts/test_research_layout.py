import unittest
from test_edit_portfolio_row import EditPortfolioTests
from check_research_layout import (
    HEADER, INDEX_WARN_BYTES, PORTFOLIO_ROW_WARN_BYTES, check,
    index_capacity_warnings, pipe_count,
)

DIVIDER = "|---|---|---|"
ROW = r"| [A](a/README.md) | Active | sqrt(\|G\|) |"
PATHS = ["problems/README.md", "problems/a/README.md"]


class ResearchLayoutTests(unittest.TestCase):
    def test_valid(self):
        self.assertEqual(check("\n".join([HEADER, DIVIDER, ROW]), PATHS), ([], []))

    def test_displaced_divider(self):
        errors, _ = check("\n".join([HEADER, ROW, DIVIDER]), PATHS)
        self.assertTrue(any("immediately" in e for e in errors))

    def test_split_table_and_unescaped_pipe(self):
        errors, _ = check("\n".join([HEADER, DIVIDER, ROW, "", ROW.replace(r"\|", "|")]), PATHS)
        self.assertEqual(len(errors), 2)
        self.assertEqual(pipe_count(r"\| \\| \\\| |"), 2)

    def test_missing_target_and_unindexed_directory(self):
        errors, warnings = check("\n".join([HEADER, DIVIDER, ROW.replace("a/README", "b/README")]), PATHS)
        self.assertTrue(any("untracked" in e for e in errors))
        self.assertTrue(any("problems/a" in w for w in warnings))

    def test_secondary_evidence_links_and_intro_links(self):
        evidence = ROW[:-1] + "[proof](a/proof%20note.md#lemma) [dir](a/) |"
        paths = PATHS + ["problems/a/proof note.md"]
        valid = "\n".join(["[note](a/proof%20note.md)", HEADER, DIVIDER, evidence])
        self.assertEqual(check(valid, paths), ([], []))
        invalid = valid.replace("](a/proof%20note.md", "](problems/a/proof%20note.md")
        errors, _ = check(invalid, paths)
        self.assertEqual(len(errors), 2)
        self.assertTrue(all("problems/problems/a/proof note.md" in e for e in errors))

    def test_index_capacity_counts_utf8_bytes_and_limits_row_output(self):
        big = "é" * (INDEX_WARN_BYTES // 2)
        row = "| [A](a/README.md) | Active | " + "é" * PORTFOLIO_ROW_WARN_BYTES + " |"
        warnings = index_capacity_warnings({
            "results/README.md": big,
            "problems/README.md": "\n".join([HEADER, DIVIDER] + [row] * 12),
        })
        self.assertIn("409,600 bytes", warnings[0])
        self.assertIn("12 rows exceed", warnings[1])
        self.assertEqual(len(warnings), 12)
        self.assertIn("[A](a/README.md)", warnings[2])
        self.assertEqual(index_capacity_warnings({"problems/README.md": ROW}), [])

    def test_explicit_support_alias_and_unregistered_directory(self):
        paths = PATHS + [f"problems/{slug}/README.md" for slug in ("b", "c", "d", "e", "f")]
        text = "\n".join([
            HEADER, DIVIDER, ROW, "",
            "## Supporting directories for already registered questions",
            "- [B](b/README.md) supports [A](a/README.md#result).",
            "- [C](c/README.md) supports [B](b/README.md).",
            "- [D](d/README.md) supports [D](d/README.md).",
            "```md", "- [E](e/README.md) supports [A](a/README.md).", "```",
            "## Other notes", "- [F](f/README.md) supports [A](a/README.md).",
        ])
        errors, warnings = check(text, paths)
        self.assertEqual(errors, [])
        self.assertEqual(len(warnings), 4)
        self.assertTrue(all(any(f"problems/{slug}:" in w for w in warnings) for slug in ("c", "d", "e", "f")))
        self.assertFalse(any("problems/b:" in w for w in warnings))

    def test_alias_with_missing_canonical_path_remains_unindexed(self):
        paths = PATHS + ["problems/b/README.md"]
        text = "\n".join([
            HEADER, DIVIDER, ROW, "",
            "## Supporting directories for already registered questions",
            "- [B](b/README.md) supports [A](a/missing.md).",
        ])
        errors, warnings = check(text, paths)
        self.assertTrue(any("a/missing.md" in e for e in errors))
        self.assertTrue(any("problems/b:" in w for w in warnings))

    def test_capacity_includes_files_and_subdirectories(self):
        paths = PATHS + [f"agents/agent{i}/memory.md" for i in range(699)] + ["agents/README.md"]
        errors, warnings = check("\n".join([HEADER, DIVIDER, ROW]), paths)
        self.assertEqual(errors, [])
        self.assertEqual(len(warnings), 1)
        self.assertIn("agents: 700", warnings[0])


if __name__ == "__main__":
    unittest.main()
