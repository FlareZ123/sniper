#!/usr/bin/env python3
"""Regression tests for exact checkout pins and checksum printf escaping."""
import os
from pathlib import Path
import subprocess
import tempfile
import unittest

from preflight_ci_workflow import preflight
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

    def test_cap(self):
        body = '      - run: |\n' + 65 * f'          test "$(git hash-object proof.lean)" = {self.pin}\n'
        report = self.report(body)
        self.assertEqual(len(report["git_pin_checks"]), 64)
        self.assertIn("capped at 64", str(report["notes"]))


if __name__ == "__main__":
    unittest.main()
