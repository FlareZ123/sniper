#!/usr/bin/env python3
"""Optional local preflight for an independent lease-scoped push workflow.

No checkout, dispatch, repository write, or execution of proposed run steps.
This checks YAML, the literal expected branch, a known unavailable action,
and shell syntax for statically identified Bash/POSIX steps. It is not
GitHub's workflow validator or a guarantee of scheduling or execution.
"""
import argparse
import ast
import json
import os
from pathlib import Path
import re
import shutil
import shlex
import subprocess
import sys

import yaml
from ci_push_scope import WorkflowLoader, push_config, as_patterns, EXPRESSION, git, resolve_commit, NULLS


LEASE = re.compile(r"agents/(agent[1-9][0-9]*|director|critic|organizer)/\.lease\.json")
KNOWN_UNAVAILABLE = "leanprover/lean4-action"


# Only recognize unambiguous relative paths and a small set of direct interpreter
# invocations. These are navigation leads, not a shell parser or a dependency
# closure. Generated files and conditional steps may legitimately be excluded.
LITERAL_PATH = re.compile(r"[A-Za-z0-9._/-]+")
DIRECT_PYTHON = re.compile(r"python(?:3(?:\.[0-9]+)?)?")
PYTHON_FLAGS = {"-u", "-B", "-E", "-I", "-s", "-S", "-O", "-OO", "-q"}
PYTHON_FLAGS_WITH_VALUE = {"-W", "-X", "--check-hash-based-pycs"}
PYTHON_FLAGS_WITH_ATTACHED_VALUE = ("-W", "-X")


def literal_path(value):
    return (isinstance(value, str) and LITERAL_PATH.fullmatch(value)
            and all(part not in ("", ".", "..") for part in value.split("/")))


COMPILERS = {"cc", "c++", "gcc", "g++", "clang", "clang++"}
COMPILER_SUFFIXES = (".c", ".cc", ".cpp", ".cxx", ".C")
COMPILER_VALUE_FLAGS = {"-o", "-I", "-L", "-D", "-U", "-isystem", "-iquote",
                        "-idirafter", "-MF", "-MT", "-MQ", "-x"}
COMPILER_SIMPLE_FLAGS = {
    "-c", "-S", "-E", "-pipe", "-pthread", "-shared", "-static", "-fopenmp",
    "-fno-openmp", "-fPIC", "-fpic", "-fPIE", "-fpie", "-fsyntax-only",
    "-pedantic", "-pedantic-errors", "-Wall", "-Wextra", "-Werror", "-Wpedantic",
    "-M", "-MM", "-MD", "-MMD", "-MP",
}
COMPILER_ATTACHED_FLAG = re.compile(
    r"-(?:O(?:[0-3sgz]|fast)?|g[0-3]?|std=[A-Za-z0-9+.-]+|"
    r"(?:march|mtune)=[A-Za-z0-9_.+-]+|[IDLUl][A-Za-z0-9_./=+-]+)"
)


def direct_compiler_inputs(script):
    """Recognize only simple, root-relative direct C/C++ compiler source inputs.

    This is not a shell parser, compiler argument interpreter, include scanner,
    or dependency closure. Skip ambiguous options and shell constructs. Join
    only whitespace-delimited continuations with balanced quotes on each
    fragment; never execute commands or inspect output files.
    """
    if "<<" in script or re.search(r"\b(?:cd|pushd|popd|source|eval)\b", script):
        return []
    logical, pending = [], ""
    for line in script.splitlines(keepends=True):
        if line.endswith("\\\n"):
            part = line[:-2]
            if not part.endswith((" ", "\t")):
                return []
            try:
                shlex.split(part, comments=True, posix=True)
            except ValueError:
                return []
            pending += part
        else:
            logical.append(pending + line)
            pending = ""
    if pending:
        return []
    found = set()
    for line in logical:
        # Do not mistake lines inside multiline quoted data or shell arrays
        # for independent commands. Fail closed on an unbalanced fragment.
        try:
            lexer = shlex.shlex(line, posix=True, punctuation_chars=";&|()<>")
            lexer.whitespace_split = True
            words = list(lexer)
        except ValueError:
            return []
        if re.search(r"^\s*(?:local\s+|declare\s+-a\s+)?[A-Za-z_][A-Za-z0-9_]*\+?=\s*\(", line):
            return []
        # A command substitution can produce options; do not infer sources.
        if chr(96) in line or "$(" in line:
            continue
        if not words or words[0] not in COMPILERS or any(
                re.fullmatch(r"[;&|()<>]+", word) for word in words):
            continue
        args = iter(words[1:])
        candidates = set()
        options, valid = True, True
        for word in args:
            if options and word == "--":
                options = False
            elif options and word in COMPILER_VALUE_FLAGS:
                value = next(args, None)
                if not value or value.startswith("-"):
                    valid = False
                    break
            elif options and (word in COMPILER_SIMPLE_FLAGS or
                              COMPILER_ATTACHED_FLAG.fullmatch(word)):
                continue
            else:
                path = word.removeprefix("./")
                if (options and word.startswith("-") or not literal_path(path)
                        or not path.endswith(COMPILER_SUFFIXES)):
                    valid = False
                    break
                candidates.add(path)
        if valid:
            found.update(candidates)
    return sorted(found)


def direct_script_inputs(script):
    # Compiler commands have their own conservative continuation parser.
    # Preserve the existing skip rules for interpreter and shell invocations.
    found = set(direct_compiler_inputs(script))
    if "<<" in script or "\\\n" in script or re.search(
            r"\b(?:cd|pushd|popd|source|eval)\b", script):
        return sorted(found)
    for line in script.splitlines():
        try:
            words = shlex.split(line, comments=True, posix=True)
        except ValueError:
            continue
        if not words:
            continue
        command, *args = words
        if DIRECT_PYTHON.fullmatch(command):
            while args:
                if args[0] in PYTHON_FLAGS:
                    args.pop(0)
                elif args[0] in PYTHON_FLAGS_WITH_VALUE:
                    # These valid interpreter options consume the following
                    # token; do not mistake it for the script path.
                    if len(args) < 2:
                        return []
                    args = args[2:]
                elif any(args[0].startswith(flag) and len(args[0]) > len(flag)
                         for flag in PYTHON_FLAGS_WITH_ATTACHED_VALUE):
                    args.pop(0)
                else:
                    break
            suffix = ".py"
        elif command == "lean":
            while args and (re.fullmatch(r"--(?:trust|error|timeout|memory)=[A-Za-z0-9_-]+", args[0])
                            or re.fullmatch(r"-D[A-Za-z0-9_.]+=[A-Za-z0-9_-]+", args[0])):
                args.pop(0)
            suffix = ".lean"
        elif command in ("bash", "sh"):
            # Only options that do not consume a script/command argument.
            # -c, -s, -o, -O and unknown options are deliberately not inferred.
            while args and (re.fullmatch(r"-[euvxn]+", args[0])
                            or (command == "bash" and args[0] in ("--noprofile", "--norc"))):
                args.pop(0)
            suffix = ".sh"
        elif command.startswith("./") and command.endswith(".sh"):
            path = command[2:]
            if literal_path(path):
                found.add(path)
            continue
        else:
            continue
        if args and args[0] == "--":
            args.pop(0)
        if not args:
            continue
        path = args[0].removeprefix("./")
        if literal_path(path) and path.endswith(suffix):
            found.add(path)
    return sorted(found)


def literal_sparse_roots(steps):
    # Exact positive, root-anchored non-cone entries only. Arbitrary patterns,
    # negations, multiple checkouts, another repository and custom checkout
    # destinations are intentionally unknown, not approximated with fnmatch.
    checkouts = [(i, s) for i, s in enumerate(steps) if isinstance(s, dict)
                 and isinstance(s.get("uses"), str)
                 and s["uses"].startswith("actions/checkout@")]
    if len(checkouts) != 1:
        return None
    i, checkout = checkouts[0]
    config = checkout.get("with")
    if ("if" in checkout or not isinstance(config, dict)
            or any(key in config for key in ("path", "repository"))
            or config.get("sparse-checkout-cone-mode") != "false"):
        return None
    raw = config.get("sparse-checkout")
    if not isinstance(raw, str):
        return None
    roots = [line.strip() for line in raw.splitlines() if line.strip()]
    if not roots or any(not p.startswith("/") or not literal_path(p[1:].rstrip("/"))
                        for p in roots):
        return None
    return i, [p[1:].rstrip("/") for p in roots]


def literal_input_notes(root, job, steps, push, note, where):
    # Only the default workspace is interpreted. A workflow or job default
    # working-directory, step-specific directory, or unsupported shell is unknown.
    for scope in (root, job):
        defaults = scope.get("defaults")
        run = defaults.get("run") if isinstance(defaults, dict) else None
        if isinstance(run, dict) and "working-directory" in run:
            return
    sparse = literal_sparse_roots(steps)
    includes = push.get("paths")
    excludes = push.get("paths-ignore")
    if not isinstance(includes, list) or not all(literal_path(p) for p in includes):
        includes = None
    if not isinstance(excludes, list) or not all(literal_path(p) for p in excludes):
        excludes = None
    runner = job.get("runs-on")
    fallback = "bash" if isinstance(runner, str) and re.fullmatch(r"(ubuntu|macos)-[A-Za-z0-9.-]+", runner) else None
    def shell_default(scope, inherited):
        defaults = scope.get("defaults")
        run = defaults.get("run") if isinstance(defaults, dict) else None
        return run.get("shell", inherited) if isinstance(run, dict) else inherited
    shell = shell_default(job, shell_default(root, fallback))
    for i, step in enumerate(steps):
        if (not isinstance(step, dict) or not isinstance(step.get("run"), str)
                or "working-directory" in step or step.get("shell", shell) not in ("bash", "sh")):
            continue
        loc = where + ".steps[" + str(i + 1) + "]"
        for path in direct_script_inputs(step["run"]):
            if sparse is not None and i > sparse[0] and not any(
                    path == p or path.startswith(p + "/") for p in sparse[1]):
                note(loc, "literal script outside positive root-anchored sparse checkout: " + path
                     + "; include it if tracked (or explain its generation)")
            if (includes is not None and path not in includes) or (excludes is not None and path in excludes):
                note(loc, "literal script outside literal push path coverage: " + path
                     + "; include it if a tracked replay dependency")


# Exact simple one-line guard; not a shell parser. The checkout comparison is
# advisory because the file could intentionally be generated or transformed.
GIT_PIN = re.compile(
    r'''^\s*test\s+"\$\(git hash-object (?:"([^"]+)"|'([^']+)'|([^)\s]+))\)"'''
    r'''\s*=\s*(?:"([0-9a-f]{40})"|'([0-9a-f]{40})'|([0-9a-f]{40}))\s*$'''
)
DOUBLE_ESCAPED_CHECKSUM = re.compile(
    r"""^\s*printf\s+'%s  %s\\\\n'\s+[^|\n]+\|\s*sha256sum\s+(?:-c|--check)(?:\s|$)"""
)


def tracked_regular_blob(revision, path):
    # Paths are already checked by literal_path; --full-tree makes the lookup
    # repository-root relative even when preflight is launched in a subdirectory.
    raw = git("ls-tree", "-z", "--full-tree", revision, "--", path)
    if raw:
        entries = raw.rstrip(b"\0").split(b"\0")
        if len(entries) == 1:
            metadata, name = entries[0].split(b"\t", 1)
            mode, kind, oid = metadata.decode("ascii").split()
            if (mode in ("100644", "100755") and kind == "blob"
                    and name.decode("utf-8") == path):
                return oid
    return None


def literal_local_dependency_notes(steps, checkout_index, shell, push, revision, report, note, where):
    """Bounded, exact-tree leads for local action manifests and sibling Python imports.

    No module is imported or executed. This is not a dependency-closure solver:
    dynamic imports, packages, dotted/relative imports, import hooks, flags and
    runtime sys.path changes may alter the actual dependencies.
    """
    sparse = literal_sparse_roots(steps)
    includes, excludes = push.get("paths"), push.get("paths-ignore")
    if not isinstance(includes, list) or not all(literal_path(p) for p in includes):
        includes = None
    if not isinstance(excludes, list) or not all(literal_path(p) for p in excludes):
        excludes = None
    cache, scanned, edges = {}, set(), set()
    checks = report["local_dependency_checks"]
    budget = report["local_dependency_budget"]

    class BudgetExceeded(Exception):
        pass

    def incomplete(loc, reason):
        report["local_dependency_scan_incomplete"] = True
        note(loc, "local dependency scan incomplete: " + reason)

    def lookup(path):
        if path not in cache:
            if budget["probes"] >= 128:
                raise BudgetExceeded("128 exact path probes")
            budget["probes"] += 1
            cache[path] = tracked_regular_blob(revision, path)
        return cache[path]

    def record(row):
        if len(checks) >= 64:
            raise BudgetExceeded("64 local dependency records")
        checks.append(row)

    def coverage(path, loc):
        if sparse is not None and not any(
                path == p or path.startswith(p + "/") for p in sparse[1]):
            note(loc, "local dependency outside positive root-anchored sparse checkout: " + path)
        if ((includes is not None and path not in includes)
                or (excludes is not None and path in excludes)):
            note(loc, "local dependency outside literal push path coverage: " + path)

    def imports(path, blob, loc):
        if path in scanned:
            return
        if budget["sources"] >= 32:
            raise BudgetExceeded("32 Python sources")
        scanned.add(path)
        budget["sources"] += 1
        try:
            if int(git("cat-file", "-s", blob).decode("ascii").strip()) > 128 * 1024:
                incomplete(loc, "Python source exceeds 128 KiB: " + path)
                return
            tree = ast.parse(git("cat-file", "blob", blob), filename=path)
        except (SyntaxError, ValueError, UnicodeError, RecursionError, subprocess.CalledProcessError) as exc:
            incomplete(loc, path + ": " + str(exc)[:180])
            return
        names = set()
        for node in tree.body:
            if isinstance(node, ast.Import):
                names.update(alias.name for alias in node.names)
            elif isinstance(node, ast.ImportFrom) and node.level == 0 and node.module:
                names.add(node.module)
        parent = path.rpartition("/")[0]
        for name in sorted(names):
            # Only literal top-level single-component siblings. In particular,
            # missing third-party or standard-library imports are not reported.
            if not re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*", name):
                continue
            sibling = (parent + "/" if parent else "") + name + ".py"
            pin = lookup(sibling)
            if pin is None or (path, sibling) in edges:
                continue
            edges.add((path, sibling))
            record({"where": loc, "kind": "python-sibling-import", "source": path,
                    "source_blob": blob, "path": sibling, "tracked": pin,
                    "status": "tracked-lead"})
            coverage(sibling, loc)
            imports(sibling, pin, loc)

    try:
        for i, step in enumerate(steps):
            if i <= checkout_index or not isinstance(step, dict):
                continue
            loc = where + ".steps[" + str(i + 1) + "]"
            uses = step.get("uses")
            if isinstance(uses, str) and uses.startswith("./") and literal_path(uses[2:]):
                candidates = [uses[2:] + "/action.yml", uses[2:] + "/action.yaml"]
                found = {p: pin for p in candidates if (pin := lookup(p)) is not None}
                status = "tracked" if len(found) == 1 else "missing" if not found else "ambiguous"
                record({"where": loc, "kind": "local-action-manifest", "uses": uses,
                        "candidates": candidates, "tracked": found, "status": status})
                if status == "tracked":
                    coverage(next(iter(found)), loc)
                else:
                    note(loc, "local action manifest " + status + " at " + revision + ": " + uses
                         + "; stage the correct manifest or explain generated inputs")
            if (not isinstance(step.get("run"), str) or "working-directory" in step
                    or step.get("shell", shell) not in ("bash", "sh")):
                continue
            for path in direct_script_inputs(step["run"]):
                if path.endswith(".py"):
                    blob = lookup(path)
                    if blob is not None:
                        imports(path, blob, loc)
    except BudgetExceeded as exc:
        incomplete(where, str(exc))


def literal_revision_notes(root, job, steps, push, revision, report, note, where):
    # Compare against a tracked revision only for a single ordinary checkout of
    # the current repository. Explicit checkout refs and custom directories
    # are not inferred. No proposed shell commands are executed.
    if revision is None:
        return
    checkouts = [(i, s) for i, s in enumerate(steps) if isinstance(s, dict)
                 and isinstance(s.get("uses"), str)
                 and s["uses"].startswith("actions/checkout@")]
    if len(checkouts) != 1:
        return
    checkout_index, checkout = checkouts[0]
    config = checkout.get("with", {})
    if ("if" in checkout or not isinstance(config, dict)
            or any(k in config for k in ("ref", "repository", "path"))):
        return
    for scope in (root, job):
        defaults = scope.get("defaults")
        run = defaults.get("run") if isinstance(defaults, dict) else None
        if isinstance(run, dict) and "working-directory" in run:
            return

    runner = job.get("runs-on")
    shell = "bash" if isinstance(runner, str) and re.fullmatch(r"(ubuntu|macos)-[A-Za-z0-9.-]+", runner) else None
    for scope in (root, job):
        defaults = scope.get("defaults")
        run = defaults.get("run") if isinstance(defaults, dict) else None
        if isinstance(run, dict):
            shell = run.get("shell", shell)

    literal_local_dependency_notes(steps, checkout_index, shell, push, revision, report, note, where)

    for i, step in enumerate(steps):
        if (i <= checkout_index or not isinstance(step, dict)
                or not isinstance(step.get("run"), str) or "working-directory" in step
                or step.get("shell", shell) not in ("bash", "sh")):
            continue
        script = step["run"]
        # Exclude embedded scripts and uncertain intra-step working directories.
        # The direct-input scanner handles its own conservative continuations.
        if "<<" in script or re.search(
                r"\b(?:cd|pushd|popd|source|eval)\b", script):
            continue
        loc = where + ".steps[" + str(i + 1) + "]"
        for path in direct_script_inputs(script):
            checks = report["script_input_checks"]
            if len(checks) >= 64:
                if not report.get("script_input_checks_truncated"):
                    report["script_input_checks_truncated"] = True
                    note(loc, "literal tracked script audit capped at 64 checks")
                break
            actual = tracked_regular_blob(revision, path)
            status = "tracked" if actual is not None else "missing"
            checks.append({"where": loc, "path": path, "tracked": actual, "status": status})
            if actual is None:
                note(loc, "literal script absent as a regular tracked blob: " + path
                     + " at " + revision
                     + "; stage the replay input or explain its generation/nonregular entry")
        if "\\\n" in script:
            continue  # preserve conservative one-line Git-pin behavior
        for line in script.splitlines():
            match = GIT_PIN.fullmatch(line)
            if not match:
                continue
            path = next(x for x in match.groups()[:3] if x is not None).removeprefix("./")
            expected = next(x for x in match.groups()[3:] if x is not None)
            if not literal_path(path):
                continue
            if len(report["git_pin_checks"]) >= 64:
                if not report.get("git_pin_checks_truncated"):
                    report["git_pin_checks_truncated"] = True
                    note(loc, "literal Git pin audit capped at 64 checks")
                break
            actual = tracked_regular_blob(revision, path)
            status = "match" if actual == expected else "missing" if actual is None else "mismatch"
            report["git_pin_checks"].append({"where": loc, "path": path, "expected": expected,
                                             "tracked": actual, "status": status})
            if status != "match":
                note(loc, "literal Git pin " + status + ": " + path
                     + "; expected " + expected + ", tracked " + str(actual)
                     + " at " + revision + "; reconcile the input, do not relax the pin")


# Same-revision local reusable workflow calls are resolved by GitHub from
# the caller commit, not main or the dirty worktree. This is a shallow
# contract check; no remote refs, transitive calls or expression evaluation.
LOCAL_REUSABLE = re.compile(r"\./(\.github/workflows/[A-Za-z0-9._-]+\.ya?ml)")
REUSABLE_LIMIT = 32
REUSABLE_BYTES = 4 * 1024 * 1024


def literal_reusable_notes(job, revision, report, note, where):
    uses = job.get("uses")
    match = LOCAL_REUSABLE.fullmatch(uses) if isinstance(uses, str) else None
    if revision is None or not match:
        note(where, "reusable workflow contract not inspected: requires --revision "
             "and a literal same-revision local workflow path")
        return
    rows = report["reusable_workflow_checks"]
    if len(rows) >= REUSABLE_LIMIT:
        if not report.get("reusable_workflow_checks_truncated"):
            report["reusable_workflow_checks_truncated"] = True
            note(where, "local reusable workflow audit capped at 32 calls")
        return
    path = match.group(1)
    row = {"where": where, "path": path, "tracked": None}
    rows.append(row)

    def finish(status, detail=None):
        row["status"] = status
        if detail is not None:
            row["detail"] = detail
            note(where, "local reusable workflow " + status + ": " + path
                 + " at " + revision + "; " + detail)

    blob = tracked_regular_blob(revision, path)
    row["tracked"] = blob
    if blob is None:
        finish("missing", "stage the intended callable workflow at the caller revision")
        return
    size = int(git("cat-file", "-s", blob))
    if size > 500 * 1024:
        finish("oversize", "callee exceeds 500 KiB")
        return
    if report["reusable_workflow_bytes"] + size > REUSABLE_BYTES:
        finish("budget", "aggregate callee read budget exhausted (4 MiB)")
        return
    report["reusable_workflow_bytes"] += size
    try:
        callee = yaml.load(git("cat-file", "blob", blob).decode("utf-8"),
                           Loader=WorkflowLoader)
        if not isinstance(callee, dict):
            raise ValueError("callee root is not a mapping")
        events = callee.get("on")
        if isinstance(events, dict):
            callable_event = "workflow_call" in events
            config = events.get("workflow_call")
        elif isinstance(events, (str, list)):
            callable_event = (events == "workflow_call" if isinstance(events, str)
                              else "workflow_call" in events)
            config = None
        else:
            raise ValueError("missing or malformed callee event declaration")
        if not callable_event:
            finish("not-callable", "callee has no on.workflow_call; use a compatible "
                   "revision and stage its controller dependencies")
            return
        if config in NULLS:
            config = {}
        if not isinstance(config, dict):
            raise ValueError("workflow_call configuration is not a mapping")
        declared = config.get("inputs", {})
        if declared in NULLS:
            declared = {}
        provided = job.get("with", {})
        if not isinstance(declared, dict) or not isinstance(provided, dict):
            raise ValueError("callee inputs and caller with must be mappings")
        for spec in declared.values():
            if not isinstance(spec, dict):
                raise ValueError("callee input specification is not a mapping")
            required = spec.get("required", "false")
            if not isinstance(required, str) or required.lower() not in ("true", "false"):
                raise ValueError("callee input required is not a literal boolean")
        # Only exact literal keys are compared; defaults, expression values,
        # type coercion, secrets and the callee job bodies are not evaluated.
        unknown = sorted(set(provided) - set(declared))
        missing = sorted(k for k, spec in declared.items()
                         if spec.get("required", "false").lower() == "true"
                         and "default" not in spec and k not in provided)
        row["unknown_inputs"] = unknown
        row["missing_required_inputs"] = missing
        if unknown or missing:
            finish("input-mismatch", "unmatched literal input names: unknown="
                   + repr(unknown) + ", required absent=" + repr(missing))
        else:
            finish("contract-ok")
    except (ValueError, UnicodeError, yaml.YAMLError) as exc:
        finish("malformed", str(exc)[:800])


def literal_message_gate_note(condition, note, where):
    # A lexical navigation aid, not an Actions expression evaluator.
    if isinstance(condition, str) and re.search(
            r"\bgithub\.event\.head_commit\.message\b", condition, re.IGNORECASE):
        note(where, "if references the push head-commit message; a matching "
             "branch/path push may still skip this job or step. Prefer literal "
             "dependency paths for independent replays, or check the intended message.")


def preflight(source, lease_path, revision=None):
    match = LEASE.fullmatch(lease_path)
    if not match:
        raise ValueError("expected canonical agents/<identity>/.lease.json")
    branch = "ci/" + match.group(1)
    report = {"expected_branch": branch, "errors": [], "notes": [],
              "shell_checked": 0, "shell_skipped": 0}
    if revision is not None:
        revision = resolve_commit(revision)
        report["revision"] = revision
        report["git_pin_checks"] = []
        report["script_input_checks"] = []
        report["local_dependency_checks"] = []
        report["local_dependency_budget"] = {"probes": 0, "sources": 0}
        report["reusable_workflow_checks"] = []
        report["reusable_workflow_bytes"] = 0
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
        literal_message_gate_note(job.get("if"), note, where + ".if")
        if "uses" in job:  # reusable workflow call, no local run steps
            literal_reusable_notes(job, revision, report, note, where)
            continue
        steps = job.get("steps")
        if not isinstance(steps, list) or not steps:
            error(where, "expected a nonempty steps list")
            continue
        literal_input_notes(root, job, steps, push, note, where)
        literal_revision_notes(root, job, steps, push, revision, report, note, where)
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
            literal_message_gate_note(step.get("if"), note, loc + ".if")
            uses = step.get("uses")
            if isinstance(uses, str) and uses.split("@", 1)[0].lower() == KNOWN_UNAVAILABLE:
                error(loc, "known unavailable leanprover/lean4-action; use the tracked "
                           "./.github/actions/setup-pinned-lean on Linux x64")
            if "run" in step:
                if not isinstance(step["run"], str):
                    error(loc, "run must be a scalar shell script")
                else:
                    step_shell = step.get("shell", shell)
                    shell_check(step["run"], step_shell, loc)
                    if step_shell in ("bash", "sh") and "<<" not in step["run"]:
                        for line in step["run"].splitlines():
                            if DOUBLE_ESCAPED_CHECKSUM.match(line):
                                note(loc, "checksum printf contains doubled backslash before n; "
                                     "use a single backslash-n in the shell format or the pinned Lean action")
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lease-path", required=True, help="canonical claimed lease path; syntax only")
    parser.add_argument("--revision", help="optional tracked commit for literal script presence, Git pin comparison and local reusable workflow contracts")
    parser.add_argument("workflow", type=Path, help="proposed local workflow YAML")
    args = parser.parse_args()
    try:
        report = preflight(args.workflow.read_bytes(), args.lease_path, args.revision)
    except (OSError, ValueError, subprocess.CalledProcessError) as exc:
        parser.exit(2, str(exc) + "\n")
    print(json.dumps(report, indent=2))
    return 1 if report["errors"] else 0


if __name__ == "__main__":
    sys.exit(main())
