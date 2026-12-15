#!/usr/bin/env python3
"""Exact immutable local action and Python sibling-dependency regression."""
import os
from pathlib import Path
import subprocess
import tempfile
import unittest

from preflight_ci_workflow import preflight

LEASE = "agents/organizer/.lease.json"
WORKFLOW = ".github/workflows/test.yml"
ENTRY = "scripts/publish.py"
RECORDS = "scripts/result_records.py"
THIRD = "scripts/third.py"
ACTION = ".github/actions/setup-pinned-lean/action.yaml"


def git(*args):
    return subprocess.check_output(["git", *args], stderr=subprocess.DEVNULL).decode().strip()


class LocalDependencies(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        old = os.getcwd()
        os.chdir(self.temp.name)
        self.addCleanup(os.chdir, old)
        git("init", "-q")
        git("config", "user.email", "test@example.invalid")
        git("config", "user.name", "test")
        sources = {
            ENTRY: "from result_records import X\nimport sys\nimport dotted.name\n"
                   "if False:\n    import conditional\n"
                   "open('must-not-exist', 'w').close()\n",
            RECORDS: "import third\nX = 0\n",
            THIRD: "import result_records\n",
            "scripts/conditional.py": "pass\n",
            ACTION: "name: example\nruns:\n  using: composite\n  steps: []\n",
        }
        for path, content in sources.items():
            p = Path(path)
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text(content)
        git("add", ".")
        git("commit", "-qm", "exact fixture")
        self.rev = git("rev-parse", "HEAD")
        # Never inspect mutable worktree imports or manifests instead of the pin.
        Path(ENTRY).write_text("import dirty_only\n")
        Path(ACTION).unlink()
        Path("scripts/dirty_only.py").write_text("pass\n")

    def workflow(self, paths=(WORKFLOW, ENTRY), roots=(ENTRY,), action="./.github/actions/setup-pinned-lean",
                 extra_checkout="", push_glob=False):
        filters = "\n".join("      - '" + p + "'" for p in paths)
        sparse = "\n".join("            /" + p for p in roots)
        return ("name: local dependency regression\non:\n  push:\n"
                "    branches: [ci/organizer]\n    paths:\n" + filters + "\n"
                "jobs:\n  verify:\n    runs-on: ubuntu-latest\n    steps:\n"
                "      - uses: actions/checkout@v4\n        with:\n"
                "          sparse-checkout-cone-mode: false\n          sparse-checkout: |\n"
                + sparse + "\n" + extra_checkout +
                "      - uses: " + action + "\n"
                "      - run: python3 -u scripts/publish.py\n").encode()

    def report(self, **kw):
        return preflight(self.workflow(**kw), LEASE, self.rev)

    def test_exact_publisher_import_and_action_omissions(self):
        report = self.report()
        self.assertEqual(report["errors"], [])
        rows = report["local_dependency_checks"]
        self.assertEqual(rows[0]["status"], "tracked")
        self.assertEqual(rows[0]["tracked"], {ACTION: git("rev-parse", self.rev + ":" + ACTION)})
        imports = {(r["source"], r["path"]): r["tracked"] for r in rows[1:]}
        self.assertEqual(imports, {
            (ENTRY, RECORDS): git("rev-parse", self.rev + ":" + RECORDS),
            (RECORDS, THIRD): git("rev-parse", self.rev + ":" + THIRD),
            (THIRD, RECORDS): git("rev-parse", self.rev + ":" + RECORDS),
        })
        notes = str(report["notes"])
        for path in (ACTION, RECORDS, THIRD):
            self.assertIn("sparse checkout: " + path, notes)
            self.assertIn("push path coverage: " + path, notes)
        self.assertNotIn("dirty_only", str(rows))
        self.assertNotIn("conditional.py", str(rows))
        self.assertFalse(Path("must-not-exist").exists())

    def test_complete_literal_dependency_filters_and_sparse_roots(self):
        report = self.report(paths=(WORKFLOW, ENTRY, RECORDS, THIRD, ACTION),
                             roots=("scripts", ".github/actions/setup-pinned-lean"))
        self.assertEqual(report["errors"], [])
        self.assertNotIn("local dependency outside", str(report["notes"]))

    def test_missing_and_ambiguous_local_action_are_advisory(self):
        missing = self.report(action="./.github/actions/absent")
        self.assertEqual(missing["local_dependency_checks"][0]["status"], "missing")
        self.assertEqual(missing["errors"], [])
        p = Path(ACTION).with_suffix(".yml")
        p.write_text("name: other\n")
        Path(ACTION).write_text("name: original\n")
        git("add", str(p), ACTION)
        git("commit", "-qm", "both manifests")
        self.rev = git("rev-parse", "HEAD")
        ambiguous = self.report()
        self.assertEqual(ambiguous["local_dependency_checks"][0]["status"], "ambiguous")
        self.assertEqual(ambiguous["errors"], [])

    def test_no_guess_for_other_checkout_or_nonliteral_filters(self):
        multi = self.report(extra_checkout="      - uses: actions/checkout@v4\n")
        self.assertEqual(multi["local_dependency_checks"], [])
        self.assertNotIn("local_dependency_checks", preflight(self.workflow(), LEASE))
        report = self.report(paths=("scripts/**",), roots=("scripts/**",))
        self.assertNotIn("local dependency outside", str(report["notes"]))

    def test_bounded_scan_is_explicit(self):
        Path(ENTRY).write_text("\n".join("import x%d" % i for i in range(150)) + "\n")
        git("add", ENTRY)
        git("commit", "-qm", "bounded imports")
        self.rev = git("rev-parse", "HEAD")
        report = self.report()
        self.assertTrue(report["local_dependency_scan_incomplete"])
        self.assertEqual(report["local_dependency_budget"]["probes"], 128)
        self.assertEqual(report["errors"], [])


if __name__ == "__main__":
    unittest.main(verbosity=2)
