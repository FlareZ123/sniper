#!/usr/bin/env python3
"""Regression for exact-revision, local reusable workflow contracts."""
import os
from pathlib import Path
import subprocess
import tempfile
import unittest

from preflight_ci_workflow import preflight

LEASE = "agents/organizer/.lease.json"
CALLEE = ".github/workflows/lean-replay.yml"


def git(*args):
    return subprocess.check_output(["git", *args], stderr=subprocess.DEVNULL).decode().strip()


class ReusableWorkflowContracts(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        old = os.getcwd()
        os.chdir(temp.name)
        self.addCleanup(os.chdir, old)
        git("init", "-q")
        git("config", "user.email", "test@example.invalid")
        git("config", "user.name", "test")
        Path(CALLEE).parent.mkdir(parents=True)
        Path(CALLEE).write_text("on:\n  workflow_dispatch:\n    inputs:\n"
                                "      source: {type: string}\n")
        git("add", ".")
        git("commit", "-qm", "dispatch-only old branch")
        self.old = git("rev-parse", "HEAD")
        Path(CALLEE).write_text(
            "on:\n  workflow_dispatch:\n  workflow_call:\n    inputs:\n"
            "      source: {type: string, required: true}\n"
            "      artifact_label: {type: string, required: true}\n"
            "      optional: {type: string, default: x}\n")
        git("add", ".")
        git("commit", "-qm", "callable new branch")
        self.new = git("rev-parse", "HEAD")
        # No dirty-worktree substitute for the immutable callee.
        Path(CALLEE).write_text("on: workflow_dispatch\n")

    def caller(self, inputs="      source: Proof.lean\n      artifact_label: audit\n",
               uses="./" + CALLEE, count=1):
        jobs = "".join("  call" + str(i) + ":\n    uses: " + uses + "\n"
                       + ("    with:\n" + inputs if inputs else "")
                       for i in range(count))
        return ("on:\n  push:\n    branches: [ci/organizer]\n"
                "    paths: ['.github/workflows/caller.yml']\njobs:\n" + jobs).encode()

    def report(self, revision, **kwargs):
        result = preflight(self.caller(**kwargs), LEASE, revision)
        self.assertEqual(result["errors"], [])
        return result

    def commit_callee(self, value):
        Path(CALLEE).write_text(value)
        git("add", ".")
        git("commit", "-qm", "callee variant")
        return git("rev-parse", "HEAD")

    def test_agent102_stale_dispatch_only_contract(self):
        # The observed central-corank-four caller used source and artifact_label
        # on a revision whose same-path Lean workflow supported dispatch only.
        old = self.report(self.old)
        self.assertEqual(old["reusable_workflow_checks"][0]["status"], "not-callable")
        new = self.report(self.new)
        row = new["reusable_workflow_checks"][0]
        self.assertEqual(row["status"], "contract-ok")
        self.assertEqual(row["tracked"], git("rev-parse", self.new + ":" + CALLEE))
        self.assertEqual(row["unknown_inputs"], [])
        self.assertEqual(row["missing_required_inputs"], [])

    def test_unknown_and_missing_required_inputs(self):
        result = self.report(self.new, inputs="      source: Proof.lean\n      typo: audit\n")
        row = result["reusable_workflow_checks"][0]
        self.assertEqual(row["status"], "input-mismatch")
        self.assertEqual(row["unknown_inputs"], ["typo"])
        self.assertEqual(row["missing_required_inputs"], ["artifact_label"])

    def test_call_event_shapes_and_empty_inputs(self):
        for value in ("on: workflow_call\n", "on: [push, workflow_call]\n",
                      "on:\n  workflow_call:\n"):
            revision = self.commit_callee(value)
            with self.subTest(value=value):
                row = self.report(revision, inputs="")["reusable_workflow_checks"][0]
                self.assertEqual(row["status"], "contract-ok")

    def test_malformed_and_missing_callee(self):
        revision = self.commit_callee("on:\n  workflow_call: invalid\n")
        self.assertEqual(self.report(revision)["reusable_workflow_checks"][0]["status"],
                         "malformed")
        revision = self.commit_callee("on:\n  workflow_call:\n  workflow_call:\n")
        self.assertEqual(self.report(revision)["reusable_workflow_checks"][0]["status"],
                         "malformed")
        row = self.report(self.new, uses="./.github/workflows/absent.yml")["reusable_workflow_checks"][0]
        self.assertEqual(row["status"], "missing")

    def test_remote_and_no_revision_are_not_guessed(self):
        report = self.report(self.new, uses="owner/repo/.github/workflows/lean.yml@main")
        self.assertEqual(report["reusable_workflow_checks"], [])
        report = self.report(None)
        self.assertNotIn("reusable_workflow_checks", report)
        self.assertTrue(any("contract not inspected" in n["message"] for n in report["notes"]))

    def test_bounded_calls_and_bytes(self):
        report = self.report(self.new, count=33)
        self.assertEqual(len(report["reusable_workflow_checks"]), 32)
        self.assertTrue(report["reusable_workflow_checks_truncated"])
        revision = self.commit_callee("on: workflow_call\n#" + "x" * (480 * 1024) + "\n")
        rows = self.report(revision, inputs="", count=10)["reusable_workflow_checks"]
        self.assertEqual([x["status"] for x in rows], ["contract-ok"] * 8 + ["budget"] * 2)
        revision = self.commit_callee("on: workflow_call\n#" + "x" * (500 * 1024) + "\n")
        self.assertEqual(self.report(revision, inputs="")["reusable_workflow_checks"][0]["status"],
                         "oversize")


if __name__ == "__main__":
    unittest.main()
