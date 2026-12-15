#!/usr/bin/env python3
"""Optional local preflight for an independent lease-scoped push workflow.

No checkout, dispatch, repository write, or execution of proposed run steps.
This checks YAML, the literal expected branch, a known unavailable action,
and shell syntax for statically identified Bash/POSIX steps. It is not
GitHub's workflow validator or a guarantee of scheduling or execution.
"""
import argparse
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys

import yaml
from ci_push_scope import WorkflowLoader, push_config, as_patterns, EXPRESSION


LEASE = re.compile(r"agents/(agent[1-9][0-9]*|director|critic|organizer)/\.lease\.json")
KNOWN_UNAVAILABLE = "leanprover/lean4-action"


def preflight(source, lease_path):
    match = LEASE.fullmatch(lease_path)
    if not match:
        raise ValueError("expected canonical agents/<identity>/.lease.json")
    branch = "ci/" + match.group(1)
    report = {"expected_branch": branch, "errors": [], "notes": [],
              "shell_checked": 0, "shell_skipped": 0}
    errors, notes = report["errors"], report["notes"]

    def error(where, message):
        errors.append({"where": where, "message": message})

    def note(where, message):
        notes.append({"where": where, "message": message})

    if len(source) > 500 * 1024:
        error("workflow", "workflow exceeds 500 KiB")
        return report
    try:
        root = yaml.load(source.decode("utf-8"), Loader=WorkflowLoader)
        if not isinstance(root, dict):
            raise ValueError("workflow root is not a mapping")
        enabled, push = push_config(root.get("on"))
        if not enabled or not isinstance(push, dict):
            raise ValueError("expected on.push mapping with an explicit lease branch")
        if "branches-ignore" in push or as_patterns(push.get("branches")) != [branch]:
            raise ValueError("expected exactly one literal push branch: " + branch)
        if "paths" in push and "paths-ignore" in push:
            raise ValueError("paths and paths-ignore are mutually exclusive")
        for key in ("paths", "paths-ignore"):
            if key in push:
                as_patterns(push[key])
        if "paths" not in push and "paths-ignore" not in push:
            note("on.push", "unfiltered branch push; use complete dependency paths for bounded tests")
    except (ValueError, UnicodeError, yaml.YAMLError) as exc:
        error("workflow", str(exc))
        return report

    def default_shell(scope, inherited=None):
        defaults = scope.get("defaults")
        run = defaults.get("run") if isinstance(defaults, dict) else None
        return run.get("shell", inherited) if isinstance(run, dict) else inherited

    def shell_check(script, shell, where):
        # Expressions are expanded by Actions before Bash parses the script.
        # Substitute a syntactically neutral token, not a guessed runtime value.
        # No shell code is executed; dynamic shell/runner and custom templates skip.
        if shell not in ("bash", "sh"):
            report["shell_skipped"] += 1
            note(where, "shell syntax not checked: dynamic, custom or unsupported shell")
            return
        exe = shutil.which(shell)
        if not exe:
            report["shell_skipped"] += 1
            note(where, "shell syntax not checked: " + shell + " not installed")
            return
        normalized = EXPRESSION.sub("0", script)
        report["shell_checked"] += 1
        try:
            args = [exe, "--noprofile", "--norc", "-n"] if shell == "bash" else [exe, "-n"]
            checked = subprocess.run(args, input=normalized, text=True,
                                     capture_output=True, timeout=5,
                                     env={"PATH": os.defpath, "LC_ALL": "C"})
        except (OSError, ValueError, subprocess.TimeoutExpired) as exc:
            error(where, "shell syntax checker failed: " + str(exc))
            return
        if checked.returncode or checked.stderr.strip():
            error(where, "static " + shell + " syntax: " + checked.stderr.strip()[:1200])

    jobs = root.get("jobs")
    if not isinstance(jobs, dict) or not jobs:
        error("jobs", "expected a nonempty job mapping")
        return report
    for job_id, job in jobs.items():
        where = "jobs." + job_id
        if not isinstance(job, dict):
            error(where, "job is not a mapping")
            continue
        if "uses" in job:  # reusable workflow call, no local run steps
            note(where, "reusable workflow body not inspected")
            continue
        steps = job.get("steps")
        if not isinstance(steps, list) or not steps:
            error(where, "expected a nonempty steps list")
            continue
        runner = job.get("runs-on")
        # Only infer the default shell for explicit GitHub-hosted Unix labels.
        fallback = ("bash" if isinstance(runner, str) and
                    re.fullmatch(r"(ubuntu|macos)-[A-Za-z0-9.-]+", runner) else None)
        shell = default_shell(job, default_shell(root, fallback))
        for index, step in enumerate(steps, 1):
            loc = where + ".steps[" + str(index) + "]"
            if not isinstance(step, dict):
                error(loc, "step is not a mapping")
                continue
            uses = step.get("uses")
            if isinstance(uses, str) and uses.split("@", 1)[0].lower() == KNOWN_UNAVAILABLE:
                error(loc, "known unavailable leanprover/lean4-action; use the tracked "
                           "./.github/actions/setup-pinned-lean on Linux x64")
            if "run" in step:
                if not isinstance(step["run"], str):
                    error(loc, "run must be a scalar shell script")
                else:
                    shell_check(step["run"], step.get("shell", shell), loc)
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lease-path", required=True, help="canonical claimed lease path; syntax only")
    parser.add_argument("workflow", type=Path, help="proposed local workflow YAML")
    args = parser.parse_args()
    try:
        report = preflight(args.workflow.read_bytes(), args.lease_path)
    except (OSError, ValueError) as exc:
        parser.exit(2, str(exc) + "\n")
    print(json.dumps(report, indent=2))
    return 1 if report["errors"] else 0


if __name__ == "__main__":
    sys.exit(main())
