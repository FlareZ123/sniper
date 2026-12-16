import json
import subprocess
import tempfile
import unittest
from pathlib import Path

from problem_directory_inventory import read_problem_tree, write_problem_tree


class ProblemDirectoryInventoryTest(unittest.TestCase):
    def test_pinned_complete_tree_above_contents_limit(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            def git(*args):
                return subprocess.check_output(["git", *args], cwd=root, stderr=subprocess.DEVNULL)
            git("init", "-q")
            git("config", "user.name", "Fixture")
            git("config", "user.email", "fixture@example.invalid")
            problems = root / "problems"
            problems.mkdir()
            (problems / "README.md").write_text("portfolio")
            for i in range(1001):
                p = problems / f"p{i:04d}"
                p.mkdir()
                (p / "README.md").write_text("fixture")
            odd = problems / "é<& name"
            odd.mkdir()
            (odd / "proof.md").write_text("fixture")
            git("add", "--", "problems")
            git("commit", "-qm", "snapshot")
            rev = git("rev-parse", "HEAD").decode().strip()
            (problems / "not-tracked").mkdir()
            (problems / "not-tracked" / "draft.md").write_text("not in snapshot")
            git("add", "--", "problems/not-tracked")
            git("commit", "-qm", "later snapshot")
            tree, entries = read_problem_tree(root, rev)
            self.assertEqual(tree, git("rev-parse", rev + ":problems").decode().strip())
            self.assertEqual(len(entries), 1003)
            self.assertEqual(sum(e["type"] == "tree" for e in entries), 1002)
            self.assertNotIn("not-tracked", {e["name"] for e in entries})
            out = root / "out"
            out.mkdir()
            write_problem_tree(out, rev, tree, entries,
                               {"p0000": [1], "missing": [2]}, lambda s: "problem--" + s + ".html",
                               lambda title, body: title + body)
            data = json.loads((out / "problem-directory-tree.json").read_text())
            self.assertEqual(data, {"revision": rev, "path": "problems", "tree": tree, "entries": entries})
            page = (out / "problem-directory.html").read_text()
            self.assertEqual(page.count("<article data-record>"), 1003)
            self.assertIn(f"/tree/{rev}/problems/p1000", page)
            self.assertIn(f"/blob/{rev}/problems/README.md", page)
            self.assertIn("%C3%A9%3C%26%20name", page)
            self.assertIn("é&lt;&amp; name", page)
            self.assertIn('href="problem--p0000.html"', page)
            self.assertNotIn('href="problem--p1000.html"', page)
            self.assertIn('href="problem--missing.html"', page)
            self.assertIn("No matching literal portfolio navigator entry.", page)
            with self.assertRaises(ValueError):
                read_problem_tree(root, "HEAD")
            with self.assertRaises(ValueError):
                read_problem_tree(root, tree)


if __name__ == "__main__":
    unittest.main()
