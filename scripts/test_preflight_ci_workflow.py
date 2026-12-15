#!/usr/bin/env python3
"""Regression tests for observed workflow preparation failures."""
from pathlib import Path
import tempfile
import unittest

from preflight_ci_workflow import preflight

LEASE = "agents/agent25/.lease.json"
HEADER = """name: finite check
on:
  push:
    branches: [ci/agent25]
    paths: ['.github/workflows/test.yml', 'proof.lean']
permissions:
  contents: read
jobs:
  verify:
    runs-on: ubuntu-latest
    steps:
"""


class Preflight(unittest.TestCase):
    def check(self, source, lease=LEASE):
        return preflight(source.encode(), lease)

    def test_corrected_lean_action_and_branch(self):
        report = self.check(HEADER + """      - uses: actions/checkout@v4
      - uses: ./.github/actions/setup-pinned-lean
      - run: |
          set -euo pipefail
          lean --trust=0 proof.lean
""")
        self.assertEqual(report["errors"], [])
        self.assertEqual(report["shell_checked"], 1)

    def test_observed_agent25_bad_action_and_wrong_branch(self):
        source = HEADER + "      - uses: leanprover/lean4-action@v1\n"
        wrong = self.check(source.replace("ci/agent25", "ci/agent50"))
        self.assertIn("ci/agent25", str(wrong["errors"]))
        self.assertIn("known unavailable", str(self.check(source)["errors"]))

    def test_observed_agent89_malformed_duplicate_suffix(self):
        source = HEADER + """      - name: Search
        run: |
          python "$SCRIPT" list | grep ' endpoint
      - uses: actions/upload-artifact@v4
        with:
          path: out
 | sort > out/cases
          echo duplicated suffix
"""
        self.assertTrue(self.check(source)["errors"])
        shell = HEADER + """      - run: |
          python "$SCRIPT" list | grep ' endpoint
"""
        self.assertIn("static bash syntax", str(self.check(shell)["errors"]))
        fixed = HEADER + """      - run: |
          python "$SCRIPT" list | awk '$2=="endpoint"' | sort > out/cases
          test 1 -eq $GITHUB_RUN_NUMBER || true
"""
        self.assertEqual(self.check(fixed)["errors"], [])

    def test_expressions_and_dispatch_defaults(self):
        expr = "$" + "{{ matrix.group }}"
        source = HEADER.replace("on:\n", "on:\n  workflow_dispatch:\n") + (
            "      - run: |\n          test 1 -eq " + expr + " || true\n")
        report = self.check(source)
        self.assertEqual(report["errors"], [])
        self.assertEqual(report["shell_checked"], 1)

    def test_no_execution_and_unclosed_heredoc(self):
        with tempfile.TemporaryDirectory() as d:
            sentinel = Path(d) / "must-not-exist"
            report = self.check(HEADER + "      - run: touch " + str(sentinel) + "\n")
            self.assertEqual(report["errors"], [])
            self.assertFalse(sentinel.exists())
        source = HEADER + """      - run: |
          cat <<'END'
          hello
"""
        self.assertTrue(self.check(source)["errors"])

    def test_duplicate_keys_and_invalid_branch_shapes(self):
        for branches in ("[ci/agent25, ci/agent50]", "['ci/**']", "ci/agent25"):
            self.assertTrue(self.check(HEADER.replace("[ci/agent25]", branches) +
                                      "      - run: echo ok\n")["errors"])
        self.assertTrue(self.check(HEADER + "      - run: echo ok\non: push\n")["errors"])
        with self.assertRaises(ValueError):
            self.check(HEADER, "agent25/.lease.json")

    def test_shell_inheritance_and_skipped_shell(self):
        source = HEADER.replace("runs-on: ubuntu-latest", "runs-on: windows-latest") + """
      - run: Write-Output 'hello'
      - shell: bash
        run: echo 'bad
"""
        report = self.check(source)
        self.assertEqual((report["shell_checked"], report["shell_skipped"]), (1, 1))
        self.assertIn("static bash syntax", str(report["errors"]))
        source = HEADER.replace("permissions:", "defaults:\n  run:\n    shell: sh\npermissions:") + (
            "      - run: echo ok\n")
        self.assertEqual(self.check(source)["shell_checked"], 1)


if __name__ == "__main__":
    unittest.main()
