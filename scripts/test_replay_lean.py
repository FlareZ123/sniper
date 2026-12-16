"""Regression tests for exact Lean replay selection and durable manifests."""
from contextlib import redirect_stderr, redirect_stdout
import hashlib
import io
import json
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest.mock import patch

import replay_lean as runner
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

    def test_missing_source_names_revision_failure_and_bounded_hints(self):
        missing = "problems/a/im-results/one.lean"
        extra = [f"problems/a/im-results/N{i}.lean" for i in range(12)]
        with self.assertRaises(ValueError) as caught:
            select_sources(PATHS + extra, files=[missing])
        message = str(caught.exception)
        self.assertIn("not tracked at this checkout", message)
        self.assertIn(repr(missing), message)
        self.assertIn(repr(PATHS[0]), message)  # basename hint across subdirectories
        self.assertNotIn(PATHS[2], message)  # a-other is not a
        self.assertNotIn(PATHS[3], message)
        self.assertIn("(+8 more)", message)
        self.assertIn("hints only", message)
        self.assertIn("--list --problem 'a'", message)
        with self.assertRaisesRegex(ValueError, "ordinary replay selects"):
            select_sources(PATHS, files=["problems/a/One.lean.gz"])
        with self.assertRaisesRegex(ValueError, "no tracked \\.lean sources"):
            select_sources(PATHS, problem="missing")

    def test_selection_only_never_invokes_lean(self):
        with patch.object(runner, "sources", return_value=PATHS), \
                patch.object(runner.subprocess, "check_output",
                             side_effect=AssertionError("Lean must not run")), \
                patch("sys.argv", ["replay_lean.py", "--select-only", "--max-files", "4", "--", PATHS[0]]):
            output = io.StringIO()
            with redirect_stdout(output):
                self.assertEqual(runner.main(), 0)
            self.assertEqual(output.getvalue(), PATHS[0] + "\n")
        with patch.object(runner, "sources", return_value=PATHS), \
                patch.object(runner.subprocess, "check_output",
                             side_effect=AssertionError("Lean must not run")), \
                patch("sys.argv", ["replay_lean.py", "--select-only", "--", "problems/a/Missing.lean"]):
            error = io.StringIO()
            with redirect_stderr(error), self.assertRaises(SystemExit) as caught:
                runner.main()
            self.assertEqual(caught.exception.code, 2)
            self.assertIn("problems/a/Missing.lean", error.getvalue())
            self.assertIn("not tracked at this checkout", error.getvalue())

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


class SiblingDependencyTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        self.out = self.root / "out"
        self.out.mkdir()
        self.directory = Path("problems/a/sims")
        self.prelude = (self.directory / "Prelude.lean").as_posix()
        self.bridge = (self.directory / "Bridge.lean").as_posix()
        self.main = (self.directory / "Main.lean").as_posix()
        for relative, content in (
            (self.prelude, "namespace Prelude\ndef value : Nat := 7\nend Prelude\n"),
            (self.bridge, "/- import CommentedOut -/\nimport Prelude -- import AlsoCommentedOut\n"),
            (self.main, "import Bridge\nexample : True := True.intro\n"),
        ):
            path = self.root / relative
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(content, encoding="utf-8")
        self.available = [self.prelude, self.bridge, self.main]

    def test_transitive_dependencies_are_topologically_ordered(self):
        self.assertEqual(
            runner.sibling_dependency_order(self.main, self.root, self.available),
            [self.prelude, self.bridge],
        )

    def test_cycle_is_rejected(self):
        (self.root / self.prelude).write_text("import Bridge\n", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "cyclic sibling Lean imports"):
            runner.sibling_dependency_order(self.main, self.root, self.available)

    def test_replay_compiles_dependencies_before_selected_source(self):
        calls = []

        def fake_run(args, **kwargs):
            calls.append((list(args), kwargs["env"]["LEAN_PATH"]))
            kwargs["stdout"].write(b"compiled\n")
            return subprocess.CompletedProcess(args, 0)

        with patch.object(runner.subprocess, "run", side_effect=fake_run):
            record = runner.replay(
                "fake-lean", self.main, self.out, 10, 1, root=self.root,
                available_sources=self.available,
            )

        self.assertEqual(record["status"], "pass")
        self.assertEqual(record["dependencies"], [self.prelude, self.bridge])
        self.assertEqual([call[0][-1] for call in calls],
                         [self.prelude, self.bridge, self.main])
        self.assertIn("-o", calls[0][0])
        self.assertIn("-o", calls[1][0])
        self.assertNotIn("-o", calls[2][0])
        self.assertEqual(len(record["dependency_builds"]), 2)


class ReplayManifestTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        self.out = self.root / "out"
        self.out.mkdir()
        self.paths = ["problems/a/One.lean", "problems/a/Two.lean", "problems/a/Three.lean"]
        for source in self.paths:
            path = self.root / source
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text("example : True := True.intro\n", encoding="utf-8")
        root_patch = patch.object(runner, "ROOT", self.root)
        root_patch.start()
        self.addCleanup(root_patch.stop)

    def manifest(self):
        return json.loads((self.out / "manifest.json").read_text(encoding="utf-8"))

    def run_checks(self, paths):
        return runner.run_replays("fake-lean", paths, self.out, 1, {"selected": paths})

    def test_completed_and_timeout_states(self):
        def fake_run(args, **kwargs):
            kwargs["stdout"].write(b"diagnostic\n")
            if args[-1] == self.paths[2]:
                raise subprocess.TimeoutExpired(args, 1)
            return subprocess.CompletedProcess(args, int(args[-1] == self.paths[1]))

        with patch.object(runner.subprocess, "run", side_effect=fake_run):
            self.assertEqual(self.run_checks(self.paths), 1)
        results = self.manifest()["results"]
        self.assertEqual([r["status"] for r in results], ["pass", "fail", "timeout"])
        self.assertEqual(self.manifest()["schema"], 2)
        for record in results:
            self.assertEqual(record["log_sha256"], hashlib.sha256(b"diagnostic\n").hexdigest())
            self.assertEqual(record["sha256"], runner.digest(self.root / record["source"]))

    def test_interruption_preserves_running_and_not_run(self):
        def fake_run(args, **kwargs):
            if args[-1] == self.paths[1]:
                raise KeyboardInterrupt
            return subprocess.CompletedProcess(args, 0)

        with patch.object(runner.subprocess, "run", side_effect=fake_run):
            with self.assertRaises(KeyboardInterrupt):
                self.run_checks(self.paths)
        results = self.manifest()["results"]
        self.assertEqual([r["status"] for r in results], ["pass", "running", "not-run"])
        self.assertEqual(results[1]["log"], "002.log")
        self.assertNotIn("log_sha256", results[1])

    def test_source_change_never_passes(self):
        def fake_run(args, **kwargs):
            (self.root / args[-1]).write_text("changed", encoding="utf-8")
            return subprocess.CompletedProcess(args, 0)

        with patch.object(runner.subprocess, "run", side_effect=fake_run):
            self.assertEqual(self.run_checks(self.paths[:1]), 1)
        self.assertEqual(self.manifest()["results"][0]["status"], "source-changed")

    def test_all_pass_returns_zero(self):
        with patch.object(runner.subprocess, "run", return_value=subprocess.CompletedProcess([], 0)):
            self.assertEqual(self.run_checks(self.paths[:1]), 0)
        self.assertEqual(self.manifest()["results"][0]["status"], "pass")


if __name__ == "__main__":
    unittest.main()
