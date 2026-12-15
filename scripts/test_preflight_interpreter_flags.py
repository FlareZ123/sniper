#!/usr/bin/env python3
"""Regression tests for Python interpreter options before literal script paths."""
import unittest

from preflight_ci_workflow import direct_script_inputs, preflight


class InterpreterOptionInputs(unittest.TestCase):
    def test_value_options_do_not_hide_the_script_path(self):
        script = (
            "python3 -W ignore -X utf8 "
            "--check-hash-based-pycs always ./scripts/hidden.py\n"
        )
        self.assertEqual(direct_script_inputs(script), ["scripts/hidden.py"])

    def test_attached_warning_and_x_options(self):
        self.assertEqual(
            direct_script_inputs("python -Wignore -Xutf8 scripts/attached.py\n"),
            ["scripts/attached.py"],
        )

    def test_option_payload_ending_in_py_is_not_a_script(self):
        self.assertEqual(
            direct_script_inputs("python3 -W warnings.py actual.py\n"),
            ["actual.py"],
        )

    def test_missing_value_does_not_invent_a_script(self):
        self.assertEqual(direct_script_inputs("python3 -W\n"), [])

    def test_preflight_reports_sparse_and_push_filter_omissions(self):
        workflow = b"""name: interpreter dependency regression
on:
  push:
    branches: [ci/organizer]
    paths:
      - '.github/workflows/organizer-preflight-python-flags.yml'
      - 'scripts/preflight_ci_workflow.py'
      - 'scripts/ci_push_scope.py'
      - 'scripts/test_preflight_interpreter_flags.py'
jobs:
  verify:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          sparse-checkout-cone-mode: false
          sparse-checkout: |
            /scripts/preflight_ci_workflow.py
            /scripts/ci_push_scope.py
            /scripts/test_preflight_interpreter_flags.py
      - run: python3 -W ignore -X utf8 scripts/hidden.py
"""
        report = preflight(workflow, "agents/organizer/.lease.json")
        self.assertEqual(report["errors"], [])
        notes = [row["message"] for row in report["notes"]]
        self.assertTrue(any("sparse checkout: scripts/hidden.py" in n for n in notes))
        self.assertTrue(any("push path coverage: scripts/hidden.py" in n for n in notes))

    def test_preflight_accepts_declared_script_dependency(self):
        workflow = b"""name: interpreter dependency regression
on:
  push:
    branches: [ci/organizer]
    paths:
      - '.github/workflows/organizer-preflight-python-flags.yml'
      - 'scripts/preflight_ci_workflow.py'
      - 'scripts/ci_push_scope.py'
      - 'scripts/test_preflight_interpreter_flags.py'
      - 'scripts/hidden.py'
jobs:
  verify:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          sparse-checkout-cone-mode: false
          sparse-checkout: |
            /scripts/preflight_ci_workflow.py
            /scripts/ci_push_scope.py
            /scripts/test_preflight_interpreter_flags.py
            /scripts/hidden.py
      - run: python3 -W ignore -X utf8 scripts/hidden.py
"""
        report = preflight(workflow, "agents/organizer/.lease.json")
        self.assertEqual(report["errors"], [])
        self.assertFalse(any("literal script outside" in row["message"] for row in report["notes"]))


if __name__ == "__main__":
    unittest.main(verbosity=2)
