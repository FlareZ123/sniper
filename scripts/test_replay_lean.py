"""Regression tests for exact, bounded Lean replay source selection."""
import unittest
from replay_lean import select_sources

PATHS = ["problems/a/One.lean", "problems/a/im-results/Two.lean",
         "problems/a-other/Three.lean", "problems/b/Four.lean"]


class SourceSelectionTests(unittest.TestCase):
    def test_exact_problem_and_listing(self):
        self.assertEqual(select_sources(PATHS, problem="a"), PATHS[:2])
        self.assertEqual(select_sources(PATHS, problem="a", listing=True), PATHS[:2])
        self.assertEqual(select_sources(PATHS, listing=True), PATHS)
        self.assertEqual(select_sources([], listing=True), [])

    def test_explicit_and_all(self):
        self.assertEqual(select_sources(PATHS, files=[PATHS[2], PATHS[0], PATHS[2]]),
                         [PATHS[2], PATHS[0]])
        self.assertEqual(select_sources(PATHS, all_files=True), PATHS)

    def test_invalid_problem_and_missing_path(self):
        for problem in ("", "..", "a/../b", "a\\b", "a*", "missing"):
            with self.subTest(problem=problem), self.assertRaises(ValueError):
                select_sources(PATHS, problem=problem)
        with self.assertRaises(ValueError):
            select_sources(PATHS, files=["problems/a/Untracked.lean"])
        with self.assertRaises(ValueError):
            select_sources(PATHS)

    def test_bound_never_silently_truncates(self):
        self.assertEqual(select_sources(PATHS, problem="a", max_files=2), PATHS[:2])
        for bound in (0, 1, -1):
            with self.subTest(bound=bound), self.assertRaises(ValueError):
                select_sources(PATHS, problem="a", max_files=bound)
        with self.assertRaises(ValueError):
            select_sources(PATHS, problem="a", listing=True, max_files=1)

    def test_conflicting_modes(self):
        for kwargs in ({"files": [PATHS[0]], "problem": "a"},
                       {"files": [PATHS[0]], "listing": True},
                       {"files": [PATHS[0]], "all_files": True},
                       {"all_files": True, "problem": "a"}):
            with self.subTest(kwargs=kwargs), self.assertRaises(ValueError):
                select_sources(PATHS, **kwargs)


if __name__ == "__main__":
    unittest.main()
