#!/usr/bin/env python3
"""Regression for direct literal C/C++ workflow inputs; no commands executed."""
import os
from pathlib import Path
import subprocess
import tempfile
import unittest

from preflight_ci_workflow import direct_script_inputs, preflight

LEASE = "agents/organizer/.lease.json"
WORKFLOW = ".github/workflows/organizer-reusable-contract.yml"
SOURCE = "problems/random-sumset-fringe-tail/sims/hamp_persistence55.cpp"
OTHER = "problems/random-sumset-fringe-tail/sims/second.cc"


def git(*args):
    return subprocess.check_output(["git", *args], stderr=subprocess.DEVNULL).decode().strip()


def workflow(command, paths=(WORKFLOW,), roots=("scripts",)):
    filters = "\n".join("      - '" + p + "'" for p in paths)
    sparse = "\n".join("            /" + p for p in roots)
    return ("on:\n  push:\n    branches: [ci/organizer]\n    paths:\n" + filters +
            "\njobs:\n  verify:\n    runs-on: ubuntu-latest\n    steps:\n"
            "      - uses: actions/checkout@v4\n        with:\n"
            "          sparse-checkout-cone-mode: false\n          sparse-checkout: |\n"
            + sparse + "\n      - run: |\n" +
            "\n".join("          " + line for line in command.splitlines()) + "\n").encode()


class CompilerInputs(unittest.TestCase):
    def test_historical_hamp_multiline_command(self):
        # Exact command shape of successful repeated run 49580406065.
        command = ("g++ -std=c++20 -O3 -fopenmp \\\n"
                   "  " + SOURCE + " \\\n"
                   "  -o /tmp/hamp-persistence")
        self.assertEqual(direct_script_inputs(command), [SOURCE])
        omitted = preflight(workflow(command), LEASE)
        self.assertEqual(omitted["errors"], [])
        self.assertIn("sparse checkout: " + SOURCE, str(omitted["notes"]))
        self.assertIn("push path coverage: " + SOURCE, str(omitted["notes"]))
        corrected = preflight(workflow(command, paths=(WORKFLOW, SOURCE),
                                       roots=(SOURCE,)), LEASE)
        self.assertEqual(corrected["errors"], [])
        self.assertNotIn("literal script outside", str(corrected["notes"]))

    def test_supported_compiler_flags_and_output_ignored(self):
        for compiler in ("cc", "c++", "gcc", "g++", "clang", "clang++"):
            command = (compiler + " -O2 -DNDEBUG -I include -Wall -c "
                       + "./" + SOURCE + " " + OTHER + ' -o "output.cpp"')
            self.assertEqual(direct_script_inputs(command), [SOURCE, OTHER])
        self.assertEqual(direct_script_inputs("gcc -std=c11 -c src/finite.c"),
                         ["src/finite.c"])
        self.assertEqual(direct_script_inputs("clang++ -c -- ./src/main.C"),
                         ["src/main.C"])

    def test_ambiguous_commands_do_not_guess(self):
        for command in (
            "echo g++ " + SOURCE,
            "echo \\\n g++ " + SOURCE,
            "g++ -Xclang " + SOURCE,
            "g++ -o " + SOURCE,
            "g++ -O3 '$SOURCE'",
            "g++ src/*.cpp",
            "g++ -include " + OTHER + " " + SOURCE,
            "g++ " + SOURCE + " | tee output",
            "g++ " + SOURCE + " ; echo done",
            "g++ " + SOURCE + " $(echo something)",
            "g++ src/\\\nfile.cpp",
            "cd /tmp\n g++ " + SOURCE,
            "cat <<'EOF'\ng++ " + SOURCE + "\nEOF",
            "g++ -o",
            "printf '%s' '\ng++ " + SOURCE + "\n'",
            "commands=(\ng++ " + SOURCE + "\n)",
            "declare -a commands=(\ng++ " + SOURCE + "\n)",
        ):
            with self.subTest(command=command):
                self.assertEqual(direct_script_inputs(command), [])

    def test_exact_revision_and_no_execution(self):
        with tempfile.TemporaryDirectory() as temp:
            old = os.getcwd()
            try:
                os.chdir(temp)
                git("init", "-q")
                git("config", "user.email", "test@example.invalid")
                git("config", "user.name", "test")
                p = Path(SOURCE)
                p.parent.mkdir(parents=True)
                p.write_text("int main() { return 0; }\n")
                git("add", SOURCE)
                git("commit", "-qm", "exact compiler source")
                revision = git("rev-parse", "HEAD")
                oid = git("rev-parse", revision + ":" + SOURCE)
                p.unlink()
                Path(OTHER).write_text("int main() { return 0; }\n")
                command = ("g++ -O3 \\\n  " + SOURCE + " " + OTHER +
                           "\n touch must-not-exist")
                report = preflight(workflow(command), LEASE, revision)
                self.assertEqual(report["errors"], [])
                rows = {r["path"]: (r["status"], r["tracked"])
                        for r in report["script_input_checks"]}
                self.assertEqual(rows, {SOURCE: ("tracked", oid),
                                        OTHER: ("missing", None)})
                self.assertFalse(Path("must-not-exist").exists())
            finally:
                os.chdir(old)

    def test_legacy_interpreter_behavior_unchanged(self):
        self.assertEqual(direct_script_inputs("python3 -u check.py\nlean --trust=0 proof.lean"),
                         ["check.py", "proof.lean"])
        self.assertEqual(direct_script_inputs("python3 \\\n  check.py"), [])


if __name__ == "__main__":
    unittest.main(verbosity=2)
