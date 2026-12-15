#!/usr/bin/env python3
"""Offline regression fixtures for the complete workflow inventory."""
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest.mock import patch

import workflow_inventory as inv


class Inventory(unittest.TestCase):
    def test_exact_failure_patterns_and_repairs(self):
        cap = """on:
  push:
    branches: [ci/agent71]
    paths:
      - audit.py
PYTHONPATH=problems/example       - witness.py
jobs: {}
"""
        ord7 = """on: push
jobs:
  verify:
    steps:
      - run: "$RUNNER_TEMP/ord7" 50
"""
        for broken in (cap, ord7):
            with self.assertRaises((ValueError, inv.yaml.YAMLError)):
                inv.classify(broken.encode())
        self.assertEqual(inv.classify(cap.replace(
            "PYTHONPATH=problems/example       - witness.py",
            "      - witness.py").encode())["path_filter"], "paths")
        self.assertEqual(inv.classify(ord7.replace(
            'run: "$RUNNER_TEMP/ord7" 50',
            'run: |\n          "$RUNNER_TEMP/ord7" 50').encode())["branch_scope"], "all-branches")

    def test_classification(self):
        cases = [
            ("on: push", "all-branches", None),
            ("on: [push, workflow_dispatch]", "all-branches", None),
            ("on: {push: {branches: [ci/agent50]}}", "literal-include", None),
            ("on: {push: {branches: [ci/agent50, ci/agent71], paths: [a.py]}}",
             "literal-include", "paths"),
            ("on: {push: {branches-ignore: [main]}}", "literal-exclude", None),
            ("on: {push: {branches: ['ci/**', '!ci/agent50']}}", "nonliteral-branch-patterns", None),
            ("on: {push: {tags: ['v*']}}", "tags-only", None),
            ("on: {push: {tags: ['v*'], branches: [main]}}", "literal-include", None),
            ("on: {push: {paths-ignore: ['docs/**']}}", "all-branches", "paths-ignore"),
        ]
        for source, scope, path_filter in cases:
            with self.subTest(source=source):
                row = inv.classify(source.encode())
                self.assertEqual(row["branch_scope"], scope)
                self.assertEqual(row["path_filter"], path_filter)
        self.assertIsNone(inv.classify(b"on: workflow_dispatch"))
        for source in (
            "on: push\non: workflow_dispatch",
            "on: {push: {tags: ['v*'], tags-ignore: ['v1']}}",
            "on: {push: {branches: [main], branches-ignore: [other]}}",
            "on: {push: {paths: [a], paths-ignore: [b]}}",
            "on: {push: {branches: main}}",
            "on: {push: {tags: []}}",
            "on: {push: {tags: ['v*'], paths: []}}",
        ):
            with self.subTest(source=source), self.assertRaises((ValueError, inv.yaml.YAMLError)):
                inv.classify(source.encode())

    def test_complete_pinned_scan_and_bounded_output(self):
        with tempfile.TemporaryDirectory() as d:
            root = Path(d)
            def git(*args):
                return subprocess.check_output(["git", "-C", d, *args])
            git("init", "-q")
            git("config", "user.email", "test@example.invalid")
            git("config", "user.name", "test")
            folder = root / ".github" / "workflows"
            folder.mkdir(parents=True)
            fixtures = {
                "multi.yml": "on: {push: {branches: [ci/agent50, ci/agent71, ci/agent50]}}",
                "single.yml": "on: {push: {branches: [ci/agent50]}}",
                "filter.yml": "on: {push: {branches: [ci/agent50], paths: [a.py]}}",
                "broad.yml": "on: push",
                "glob.yml": "on: {push: {branches: ['ci/**']}}",
                "tag.yml": "on: {push: {tags: ['v*']}}",
                "manual.yml": "on: workflow_dispatch",
                "broken.yml": "on: [",
                "untracked-format.txt": "not a workflow",
            }
            for name, value in fixtures.items():
                (folder / name).write_text(value)
            (folder / "link.yml").symlink_to("single.yml")
            git("add", ".")
            git("commit", "-qm", "snapshot")
            head = git("rev-parse", "HEAD").decode().strip()
            (folder / "broad.yml").write_text("on: workflow_dispatch")
            with patch.object(inv, "git", git), patch.object(inv, "resolve_commit", lambda rev: head):
                report = inv.scan("HEAD")
            self.assertEqual(report["revision"], head)
            self.assertEqual(report["workflow_directory_entries"], 10)
            self.assertEqual(report["regular_yaml_workflows"], 8)
            self.assertEqual(report["nonregular_yaml_entries"], 1)
            self.assertEqual(report["parsed_push_workflows"], 6)
            self.assertEqual(report["tags_only_push_workflows"], 1)
            self.assertEqual(report["branch_push_with_path_filter"], 1)
            self.assertEqual(report["pathless_branch_push_workflows"], 4)
            self.assertEqual([(r["branch"], r["count"]) for r in report["literal_pathless_branches"]],
                             [("ci/agent50", 2), ("ci/agent71", 1)])
            self.assertEqual(len(report["broad_or_unknown_pathless_workflows"]), 2)
            self.assertEqual(len(report["errors"]), 2)
            self.assertEqual(report["literal_pathless_branches"][0]["workflows"][0]["blob"],
                             git("rev-parse", "HEAD:.github/workflows/multi.yml").decode().strip())
            compact = inv.bounded(report, 1)
            self.assertEqual(compact["literal_pathless_branches_total"], 2)
            self.assertEqual(compact["literal_pathless_branches"][0]["count"], 2)
            self.assertEqual(len(compact["literal_pathless_branches"][0]["workflows"]), 1)
            self.assertEqual(compact["errors_total"], 2)
            self.assertEqual(len(compact["errors"]), 1)


if __name__ == "__main__":
    unittest.main()
