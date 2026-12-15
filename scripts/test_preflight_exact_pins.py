#!/usr/bin/env python3
"""Regression tests for exact checkout pins and checksum printf escaping."""
import os
from pathlib import Path
import subprocess
import tempfile
import unittest

from preflight_ci_workflow import direct_script_inputs, preflight
from test_preflight_ci_workflow import HEADER, LEASE


def git(*args):
    return subprocess.check_output(["git", *args], stderr=subprocess.DEVNULL).decode().strip()


CHECKOUT = "      - uses: actions/checkout@v4\n"


class ExactPins(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        old = os.getcwd()
        os.chdir(self.temp.name)
        self.addCleanup(os.chdir, old)
        git("init", "-q")
        git("config", "user.email", "test@example.invalid")
        git("config", "user.name", "test")
        Path("proof.lean").write_text("first\n")
        Path("second.cpp").write_text("second\n")
        git("add", "proof.lean", "second.cpp")
        git("commit", "-qm", "inputs")
        self.rev = git("rev-parse", "HEAD")
        self.pin = git("rev-parse", "HEAD:proof.lean")
        self.second = git("rev-parse", "HEAD:second.cpp")
        Path("proof.lean").write_text("dirty\n")

    def report(self, body, checkout=CHECKOUT, revision=True):
        return preflight((HEADER + checkout + body).encode(), LEASE,
                         self.rev if revision else None)

    def test_exact_pins_match_mismatch_missing_and_dirty_ignored(self):
        script = ("      - run: |\n"
                  f'          test "$(git hash-object proof.lean)" = {self.pin}\n'
                  f'          test "$(git hash-object second.cpp)" = {self.pin}\n'
                  f'          test "$(git hash-object missing.cpp)" = {self.pin}\n')
        report = self.report(script)
        self.assertEqual(report["errors"], [])
        self.assertEqual([x["status"] for x in report["git_pin_checks"]],
                         ["match", "mismatch", "missing"])
        self.assertEqual(report["git_pin_checks"][1]["tracked"], self.second)
        self.assertEqual(report["revision"], self.rev)
        self.assertIn("do not relax the pin", str(report["notes"]))

    def test_quoted_path_and_expected_pin(self):
        body = f"""      - run: |
          test "$(git hash-object "proof.lean")" = "{self.pin}"
          test "$(git hash-object 'second.cpp')" = '{self.second}'
"""
        self.assertEqual([x["status"] for x in self.report(body)["git_pin_checks"]],
                         ["match", "match"])

    def test_dynamic_or_other_checkout_not_inferred(self):
        body = f'      - run: |\n          test "$(git hash-object proof.lean)" = {self.pin}\n'
        for checkout in ("", CHECKOUT + CHECKOUT,
                         CHECKOUT + "        with:\n          ref: other\n",
                         CHECKOUT + "        with:\n          repository: other/repo\n",
                         CHECKOUT + "        with:\n          path: subdir\n"):
            self.assertEqual(self.report(body, checkout)["git_pin_checks"], [])
        for extra in ("          cd /tmp\n", "          cat <<'END'\n          END\n"):
            self.assertEqual(self.report(body.replace("          test", extra + "          test"))
                             ["git_pin_checks"], [])
        variable = body.replace("proof.lean", "$FILE")
        self.assertEqual(self.report(variable)["git_pin_checks"], [])
        self.assertNotIn("git_pin_checks", self.report(body, revision=False))

    def test_known_bad_checksum_printf_and_correct_format(self):
        bad = r"""      - run: |
          printf '%s  %s\\n' 'abc' "$archive" | sha256sum --check
"""
        good = bad.replace(r"\\n", r"\n")
        report = self.report(bad)
        self.assertEqual(report["errors"], [])
        self.assertIn("doubled backslash", str(report["notes"]))
        self.assertNotIn("doubled backslash", str(self.report(good)["notes"]))
        self.assertNotIn("doubled backslash", str(self.report(bad.replace("sha256sum --check", "cat"))["notes"]))

    def test_direct_shell_script_inputs(self):
        script = """bash --noprofile --norc -eu -- ./tests/run.sh
sh -e scripts/verify.sh
./scripts/other.sh
bash -c 'scripts/not-a-file.sh'
bash -s scripts/stdin.sh
bash -o pipefail scripts/uncertain.sh
bash "$SCRIPT"
echo ./scripts/not-executed.sh
"""
        self.assertEqual(direct_script_inputs(script),
                         ["scripts/other.sh", "scripts/verify.sh", "tests/run.sh"])

    def test_observed_agent122_missing_shell_and_lean_inputs(self):
        # Run 49470098598 checked out c73b229e... on ci/agent50 and
        # exited 127: tests/w5-defect20-agent122/run.sh was absent.
        shell = "tests/w5-defect20-agent122/run.sh"
        lean = "tests/w5-defect20-agent122/W5Defect20ArithmeticAgent122.lean"
        Path(shell).parent.mkdir(parents=True)
        Path(shell).write_text("exit 0\n")  # untracked is still absent at the pin
        body = f"      - run: bash {shell}\n      - run: lean --trust=0 {lean}\n"
        wrong = (HEADER.replace("ci/agent25", "ci/agent50") + CHECKOUT + body).encode()
        lease = "agents/agent122/.lease.json"
        self.assertIn("ci/agent122", str(preflight(wrong, lease, self.rev)["errors"]))
        right = wrong.replace(b"ci/agent50", b"ci/agent122")
        report = preflight(right, lease, self.rev)
        self.assertEqual(report["errors"], [])
        self.assertEqual([(x["path"], x["status"]) for x in report["script_input_checks"]],
                         [(shell, "missing"), (lean, "missing")])
        self.assertIn("literal script absent as a regular tracked blob: " + shell,
                      str(report["notes"]))
        self.assertEqual(report["revision"], self.rev)

    def test_tracked_script_check_uses_commit_not_dirty_worktree(self):
        Path("proof.lean").unlink()
        report = self.report("      - run: lean ./proof.lean\n")
        self.assertEqual(report["script_input_checks"][0]["tracked"], self.pin)
        self.assertEqual(report["script_input_checks"][0]["status"], "tracked")
        self.assertNotIn("literal script absent", str(report["notes"]))
        self.assertNotIn("script_input_checks",
                         self.report("      - run: bash missing.sh\n", revision=False))

    def test_shell_sparse_and_push_filter_advisories(self):
        checkout = CHECKOUT + """        with:
          sparse-checkout-cone-mode: false
          sparse-checkout: |
            /proof.lean
"""
        report = self.report("      - run: bash scripts/missing.sh\n", checkout)
        for msg in ("sparse checkout: scripts/missing.sh",
                    "push path coverage: scripts/missing.sh",
                    "literal script absent as a regular tracked blob: scripts/missing.sh"):
            self.assertIn(msg, str(report["notes"]))

    def test_uncertain_shell_checkout_and_generated_inputs_are_advisory(self):
        body = "      - run: bash missing.sh\n"
        for checkout in ("", CHECKOUT + CHECKOUT,
                         CHECKOUT + "        with:\n          ref: other\n",
                         CHECKOUT + "        with:\n          repository: other/repo\n",
                         CHECKOUT + "        with:\n          path: subdir\n"):
            self.assertEqual(self.report(body, checkout)["script_input_checks"], [])
        self.assertEqual(self.report(body + "        working-directory: subdir\n")
                         ["script_input_checks"], [])
        generated = self.report("      - run: |\n          cd /tmp\n          bash generated.sh\n")
        self.assertEqual(generated["script_input_checks"], [])
        # An absent tracked file could be generated by an earlier step; notes
        # are not errors and do not claim the workflow cannot run.
        report = self.report("      - run: touch generated.sh\n      - run: bash generated.sh\n")
        self.assertEqual(report["errors"], [])
        self.assertEqual(report["script_input_checks"][0]["status"], "missing")

    def test_script_input_cap_does_not_hide_git_pin_checks(self):
        body = "      - run: |\n" + "".join(
            f"          bash script{i}.sh\n" for i in range(65))
        body += f'          test "$(git hash-object proof.lean)" = {self.pin}\n'
        report = self.report(body)
        self.assertEqual(len(report["script_input_checks"]), 64)
        self.assertTrue(report["script_input_checks_truncated"])
        self.assertEqual(report["git_pin_checks"][0]["status"], "match")

    def test_git_pin_cap_does_not_hide_later_script_input(self):
        body = '      - run: |\n' + 65 * f'          test "$(git hash-object proof.lean)" = {self.pin}\n'
        body += "      - run: bash later.sh\n"
        report = self.report(body)
        self.assertEqual(len(report["git_pin_checks"]), 64)
        self.assertTrue(report["git_pin_checks_truncated"])
        self.assertEqual([(x["path"], x["status"]) for x in report["script_input_checks"]],
                         [("later.sh", "missing")])

    def test_cap(self):
        body = '      - run: |\n' + 65 * f'          test "$(git hash-object proof.lean)" = {self.pin}\n'
        report = self.report(body)
        self.assertEqual(len(report["git_pin_checks"]), 64)
        self.assertIn("capped at 64", str(report["notes"]))


if __name__ == "__main__":
    unittest.main()
