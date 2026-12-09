import unittest
from research_inventory import format_locations, inventory, parse_tree


class ResearchInventoryTests(unittest.TestCase):
    def test_tree_preserves_paths_and_distinguishes_gitlinks(self):
        raw = "100644 blob aaaa  13\tproblems/a/proof with space.md\0" \
              "100644 blob bbbb   0\tproblems/a/tab\tfile\0" \
              "160000 commit cccc -\tproblems/a/submodule\0"
        self.assertEqual(parse_tree(raw), {
            "problems/a/proof with space.md": ("blob", "aaaa", 13),
            "problems/a/tab\tfile": ("blob", "bbbb", 0),
            "problems/a/submodule": ("commit", "cccc", None),
        })

    def test_inventory_includes_unlinked_and_filters_exact_slug(self):
        docs = {
            "problems/README.md": "[p](a/proof.md#part) [p](a/proof.md#other) [other](ab/proof.md)",
            "results/candidate-solutions.md": "[p](../problems/a/proof.md)",
            "problems/a/README.md": "[dir](im-results/)\n[missing](missing.md)\n[proof](proof.md)",
        }
        entries = {
            "problems/a/proof.md": ("blob", "a", 12),
            "problems/a/im-results/review.md": ("blob", "b", 34),
            "problems/ab/proof.md": ("blob", "c", 56),
        }
        files, nonfiles = inventory("a", docs, entries)
        self.assertEqual(files, [
            ("problems/a/im-results/review.md", "blob", "b", 34, []),
            ("problems/a/proof.md", "blob", "a", 12, [
                ("problems/README.md", 1), ("problems/a/README.md", 3), ("results/candidate-solutions.md", 1)]),
        ])
        self.assertEqual(nonfiles, [
            ("problems/a/im-results", "directory", [("problems/a/README.md", 1)]),
            ("problems/a/missing.md", "missing", [("problems/a/README.md", 2)]),
        ])

    def test_locations(self):
        self.assertEqual(format_locations([("a", 1), ("a", 3), ("b", 2)]), "a:1,3; b:2")

    def test_empty_citations(self):
        self.assertEqual(inventory("a", {}, {"problems/a/x": ("blob", "a", 0)}),
                         ([("problems/a/x", "blob", "a", 0, [])], []))


if __name__ == "__main__":
    unittest.main()
