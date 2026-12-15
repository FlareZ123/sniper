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

    def test_observed_agent61_colon_in_plain_if_scalar(self):
        # Runs 49469386683 through 49469635326 never created a job.
        # Single quotes inside the Actions expression do not quote the YAML value.
        expr = "$" + "{{ github.event.head_commit.message == 'Agent 61: Run exact W7 generator audit and unrestricted LRAT CI' }}"
        header = HEADER.replace("ci/agent25", "ci/agent61")
        lease = "agents/agent61/.lease.json"
        bad = header + "      - if: " + expr + "\n        run: echo ok\n"
        self.assertTrue(self.check(bad, lease)["errors"])
        fixed = header + "      - if: >-\n          " + expr + "\n        run: echo ok\n"
        self.assertEqual(self.check(fixed, lease)["errors"], [])
        self.assertTrue(self.check(fixed.replace("ci/agent61", "ci/agent50"), lease)["errors"])
        from ci_push_scope import WorkflowLoader
        import yaml
        self.assertEqual(yaml.load(fixed, Loader=WorkflowLoader)["jobs"]["verify"]["steps"][0]["if"], expr)

    def test_observed_agent115_commit_message_gated_jobs(self):
        # Runs 49509286248 and 49507190365 were skipped, not proof failures.
        header = HEADER.replace("ci/agent25", "ci/agent115")
        lease = "agents/agent115/.lease.json"
        gated = header.replace("    runs-on:", (
            "    if: contains(github.event.head_commit.message, "
            "'projective signed removal exact certificate')\n    runs-on:"))
        report = self.check(gated + "      - run: echo ok\n", lease)
        self.assertEqual(report["errors"], [])
        self.assertTrue(any(n["where"] == "jobs.verify.if" and
                            "head-commit message" in n["message"] for n in report["notes"]))
        corrected = self.check(header + "      - run: echo ok\n", lease)
        self.assertFalse(any("head-commit message" in n["message"] for n in corrected["notes"]))

    def test_commit_message_gate_step_and_unrelated_condition(self):
        expr = "$" + "{{ contains(GITHUB.EVENT.HEAD_COMMIT.MESSAGE, 'Lean') }}"
        report = self.check(HEADER + "      - if: " + expr + "\n        run: echo ok\n")
        self.assertEqual(report["errors"], [])
        self.assertTrue(any(n["where"] == "jobs.verify.steps[1].if" and
                            "head-commit message" in n["message"] for n in report["notes"]))
        unrelated = self.check(HEADER + (
            "      - if: github.event_name == 'push'\n"
            "        run: echo github.event.head_commit.message\n"))
        self.assertFalse(any("head-commit message" in n["message"] for n in unrelated["notes"]))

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


    def test_observed_square_chord_sparse_and_filter_omissions(self):
        old = "problems/square-chord-half-area-avoidance/sims/corner_scale_agent16.py"
        missing_py = "problems/square-chord-half-area-avoidance/im-results/check-corner-coefficient-agent16.py"
        missing_lean = "problems/square-chord-half-area-avoidance/im-results/CornerCoefficient16.lean"
        source = HEADER.replace("'proof.lean'", "'" + old + "'") + f"""      - uses: actions/checkout@v4
        with:
          sparse-checkout-cone-mode: false
          sparse-checkout: |
            /{old}
      - run: python3 {old}
      - run: python3 -u "{missing_py}"
      - run: |
          set -euo pipefail
          lean --trust=0 -DwarningAsError=true {missing_lean} | tee coefficient-axioms.txt
"""
        report = self.check(source)
        self.assertEqual(report["errors"], [])
        notes = [x["message"] for x in report["notes"]]
        for path in (missing_py, missing_lean):
            self.assertTrue(any("sparse checkout: " + path in n for n in notes))
            self.assertTrue(any("push path coverage: " + path in n for n in notes))
        self.assertFalse(any(old in n for n in notes))
        corrected = source.replace("'" + old + "']", "'" + old + "', '" + missing_py + "', '" + missing_lean + "']")
        corrected = corrected.replace("            /" + old + "\n", "            /" + old + "\n            /" + missing_py + "\n            /" + missing_lean + "\n")
        self.assertFalse(any("literal script outside" in n["message"] for n in self.check(corrected)["notes"]))

    def test_literal_input_notes_are_conservative(self):
        header = HEADER.replace("'proof.lean'", "'problems/**'")
        sparse = """      - uses: actions/checkout@v4
        with:
          sparse-checkout-cone-mode: false
          sparse-checkout: |
            /problems/known/
"""
        scripts = """      - run: python3 ./problems/known/good.py
      - run: python3 "$SCRIPT"
      - run: python3 -c 'print("proof.py")'
      - run: python3 -m unittest proof.py
      - run: |
          cd somewhere
          python3 generated.py
      - run: |
          cat <<'END'
          python3 fake.py
          END
      - run: python3 ignored.py
        working-directory: subdir
      - run: lean --version
"""
        report = self.check(header + sparse + scripts)
        self.assertEqual(report["errors"], [])
        self.assertFalse(any("literal script outside" in n["message"] for n in report["notes"]))
        direct = "      - run: python3 other.py\n"
        for checkout in (
            sparse.replace("/problems/known/", "/problems/**"),
            sparse.replace("/problems/known/", "/problems/known/\n            !/other.py"),
            sparse.replace("          sparse-checkout-cone-mode: false", "          sparse-checkout-cone-mode: true"),
            sparse + "      - uses: actions/checkout@v4\n",
            sparse.replace("        with:\n", "        if: always()\n        with:\n"),
            sparse.replace("        with:\n", "        with:\n          path: subdir\n"),
        ):
            self.assertFalse(any("sparse checkout:" in n["message"] for n in self.check(header + checkout + direct)["notes"]))
        self.assertTrue(any("sparse checkout: other.py" in n["message"] for n in self.check(header + sparse + direct)["notes"]))

    def test_literal_paths_ignore_and_default_directory(self):
        source = HEADER.replace("paths: ['.github/workflows/test.yml', 'proof.lean']", "paths-ignore: ['proof.lean']") + "      - run: lean ./proof.lean\n"
        self.assertTrue(any("push path coverage: proof.lean" in n["message"] for n in self.check(source)["notes"]))
        source = source.replace("permissions:\n", "defaults:\n  run:\n    working-directory: subdir\npermissions:\n")
        self.assertFalse(any("push path coverage:" in n["message"] for n in self.check(source)["notes"]))


if __name__ == "__main__":
    unittest.main()
