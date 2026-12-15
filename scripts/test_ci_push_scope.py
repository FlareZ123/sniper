#!/usr/bin/env python3
"""Focused regression cases for the read-only workflow push diagnostic."""
import subprocess
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

import ci_push_scope as audit


class PushScope(unittest.TestCase):
    def row(self, text):
        return audit.inspect_workflow(".github/workflows/test.yml", text.encode(), "ci/agent50")

    def test_exact_and_path_scoped(self):
        row = self.row("on:\n  push:\n    branches: [ci/agent50]\n    paths: [scripts/test.py]\n")
        self.assertEqual(row["branch_match"], "yes")
        self.assertEqual(row["path_scope"], "filtered")
        self.assertEqual(row["path_filters"], {"paths": ["scripts/test.py"]})
        self.assertIsNone(self.row("on: {push: {branches: [ci/agent51]}}"))
        self.assertEqual(self.row("on: {push: {branches-ignore: [main]}}")["path_scope"], "every-push")
        self.assertIsNone(self.row("on: {push: {branches-ignore: [ci/agent50]}}"))

    def test_event_shapes(self):
        for s in ("on: push", "on: [push, workflow_dispatch]", "on: {push: null}",
                  "on:\n  push:\n", "on: {push: {}}"):
            with self.subTest(s=s):
                self.assertEqual(self.row(s)["path_scope"], "every-push")
        self.assertIsNone(self.row("on: workflow_dispatch"))
        self.assertIsNone(self.row("on: {push: {tags: ['v*']}}"))
        self.assertIsNone(self.row("on: {push: {tags-ignore: ['v*']}}"))
        self.assertEqual(self.row("on: {push: {branches: [ci/agent50], tags: ['v*']}}")["branch_match"], "yes")

    def test_patterns_are_unknown_not_guessed(self):
        for pattern in ("ci/**", "!ci/agent50", "ci/agent[0-9]+", "ci/agent?"):
            row = self.row(f"on: {{push: {{branches: ['{pattern}']}}}}")
            self.assertEqual(row["branch_match"], "unknown")

    def test_bad_yaml_is_not_silently_discarded(self):
        for text in ("on: push\non: workflow_dispatch\n", "on: {push: [wrong]}", "jobs: {}",
                     "on: {push: {branches: [main], branches-ignore: [other]}}",
                     "on: {push: {paths: [], paths-ignore: [x]}}",
                     "on: {push: {branches: main}}"):
            with self.subTest(text=text):
                with self.assertRaises((ValueError, audit.yaml.YAMLError)):
                    self.row(text)

    def test_dispatch_inputs_are_review_leads(self):
        row = self.row("""on:
  push:
  workflow_dispatch:
    inputs:
      unused: {default: 'x'}
jobs:
  test:
    env:
      X: ${{ inputs.foo || 'x' }}
      Y: ${{ github.event.inputs['bar'] }}
      Z: ${{ inputs["baz"] }}
      LITERAL: inputs.not_an_expression
""".replace("\\${", "${"))
        self.assertEqual(row["dispatch_input_references"], ["bar", "baz", "foo"])

    def test_revision_is_pinned_and_dirty_worktree_ignored(self):
        with tempfile.TemporaryDirectory() as d:
            root = Path(d)
            def git(*args):
                return subprocess.check_output(["git", "-C", d, *args])
            git("init", "-q")
            git("config", "user.email", "test@example.invalid")
            git("config", "user.name", "test")
            folder = root / ".github" / "workflows"
            folder.mkdir(parents=True)
            (folder / "test.yml").write_text("on: push\n")
            (folder / "bad.yaml").write_text("on: [\n")
            (folder / "ignored.txt").write_text("not a workflow")
            git("add", ".")
            git("commit", "-qm", "test")
            revision = git("rev-parse", "HEAD").decode().strip()
            (folder / "test.yml").write_text("on: workflow_dispatch\n")
            with patch.object(audit, "git", git):
                result = audit.scan("HEAD", "ci/agent50")
            self.assertEqual(result["revision"], revision)
            self.assertEqual(result["workflows"], 2)
            self.assertEqual(result["unfiltered_confirmed"], 1)
            self.assertEqual(len(result["parse_errors"]), 1)
            self.assertEqual(result["matches"][0]["blob"],
                             git("rev-parse", "HEAD:.github/workflows/test.yml").decode().strip())


if __name__ == "__main__":
    unittest.main()
