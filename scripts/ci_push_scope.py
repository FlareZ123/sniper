#!/usr/bin/env python3
"""Read-only, revision-pinned diagnosis of workflow fan-out on a reusable CI branch.

This is deliberately not a replacement for GitHub's filter evaluator. Literal
branch filters are decided exactly; nonliteral patterns are reported as unknown.
An optional exact before/after Git-tree comparison reports literal path-filter
evidence, not a prediction of GitHub scheduling. New-branch/force pushes,
rename handling, diff truncation and the 1000-commit rule can differ.
Requires PyYAML; no repository write, dispatch or proof-status side effect.
"""
import argparse
import json
import re
import subprocess
import sys

import yaml


class WorkflowLoader(yaml.BaseLoader):
    """Preserve YAML keys such as 'on' and reject ambiguous duplicate keys."""


def unique_mapping(loader, node):
    pairs = loader.construct_pairs(node, deep=True)
    result = {}
    for key, value in pairs:
        if not isinstance(key, str):
            raise ValueError("non-scalar mapping key")
        if key in result:
            raise ValueError(f"duplicate mapping key {key!r}")
        result[key] = value
    return result


WorkflowLoader.add_constructor("tag:yaml.org,2002:map", unique_mapping)
NULLS = (None, "", "null", "Null", "NULL", "~")
NONLITERAL = re.compile(r"[*?+\[\]\\{}!]")
EXPRESSION = re.compile(r"\$\{\{(.*?)\}\}", re.S)
INPUT_REF = re.compile(
    r"(?<![\w.])(?:github\s*\.\s*event\s*\.\s*)?inputs\s*(?:\.\s*([A-Za-z_][\w-]*)|\[\s*['\"]([^'\"]+)['\"]\s*\])",
    re.I,
)


def as_patterns(value):
    if not isinstance(value, list) or not value or any(not isinstance(x, str) or not x for x in value):
        raise ValueError("expected nonempty list of string patterns")
    return value


def validate_push_config(push):
    """Validate all literal filter shapes before any branch/tag early return."""
    if push in NULLS:
        return {}
    if not isinstance(push, dict):
        raise ValueError("push configuration is not a mapping")
    for group in (("branches", "branches-ignore"), ("tags", "tags-ignore"),
                  ("paths", "paths-ignore")):
        if all(key in push for key in group):
            raise ValueError(" and ".join(group) + " are mutually exclusive")
        for key in group:
            if key in push:
                as_patterns(push[key])
    return push


def branch_scope(push, branch):
    """Return yes/no/unknown for branch pushes, not tag pushes."""
    push = validate_push_config(push)
    include, exclude = "branches" in push, "branches-ignore" in push
    if not include and not exclude:
        if "tags" in push or "tags-ignore" in push:
            return "no"  # only tags were configured
        return "yes"
    patterns = push["branches" if include else "branches-ignore"]
    # GitHub has ordered negations and its own glob grammar. Never silently
    # approximate them with fnmatch; the result could suppress a legitimate job.
    if any(NONLITERAL.search(x) for x in patterns):
        return "unknown"
    hit = branch in patterns
    return "yes" if hit == include else "no"


def push_config(on):
    if isinstance(on, str):
        return (True, None) if on == "push" else (False, None)
    if isinstance(on, list):
        if any(not isinstance(x, str) for x in on):
            raise ValueError("event list contains a non-scalar")
        return "push" in on, None
    if isinstance(on, dict):
        return "push" in on, on.get("push")
    raise ValueError("missing or malformed workflow event declaration")


def input_references(obj):
    refs = set()

    def walk(v):
        if isinstance(v, dict):
            for value in v.values():
                walk(value)
        elif isinstance(v, list):
            for value in v:
                walk(value)
        elif isinstance(v, str):
            for expr in EXPRESSION.findall(v):
                for a, b in INPUT_REF.findall(expr):
                    refs.add(a or b)

    walk(obj)
    return sorted(refs)


def inspect_workflow(path, source, branch):
    if len(source) > 500 * 1024:
        raise ValueError("workflow exceeds 500 KiB")
    obj = yaml.load(source.decode("utf-8"), Loader=WorkflowLoader)
    if not isinstance(obj, dict):
        raise ValueError("workflow root is not a mapping")
    enabled, push = push_config(obj.get("on"))
    if not enabled:
        return None
    match = branch_scope(push, branch)
    if match == "no":
        return None
    filters = {}
    if isinstance(push, dict):
        for key in ("paths", "paths-ignore"):
            if key in push:
                filters[key] = as_patterns(push[key])
    # Only flag expression references outside the event declarations; the
    # name of a workflow_dispatch input is not itself a runtime reference.
    refs = input_references({k: v for k, v in obj.items() if k != "on"})
    return {"path": path, "branch_match": match,
            "path_scope": "filtered" if filters else "every-push",
            "path_filters": filters, "dispatch_input_references": refs}


def git(*args):
    return subprocess.check_output(["git", *args])


def resolve_commit(revision):
    resolved = git("rev-parse", "--verify", revision + "^{commit}").decode().strip()
    if not re.fullmatch(r"[0-9a-f]{40,64}", resolved):
        raise ValueError("unexpected resolved revision")
    return resolved


def changed_tree_paths(before, after):
    """Exact endpoint tree difference; both names of a rename are retained."""
    raw = git("diff", "--name-only", "--no-renames", "-z", before, after, "--")
    return sorted(set(p.decode("utf-8", errors="surrogateescape")
                      for p in raw.split(b"\0") if p))


def literal_path_evidence(filters, changed):
    """Compare only literal filters with the supplied endpoint tree delta."""
    if not filters:
        return {"classification": "unfiltered"}
    key = "paths" if "paths" in filters else "paths-ignore"
    patterns = filters[key]
    if any(NONLITERAL.search(p) for p in patterns):
        return {"classification": "unknown-nonliteral"}
    pattern_set = set(patterns)
    matched = [p for p in changed if (p in pattern_set) == (key == "paths")]
    return {"classification": "literal-match" if matched else "literal-no-match",
            "matched_count": len(matched), "matched_examples": matched[:10]}


def scan(revision, branch, before=None):
    revision = resolve_commit(revision)
    comparison = None
    changed = None
    if before is not None:
        before = resolve_commit(before)
        changed = changed_tree_paths(before, revision)
        comparison = {"before": before, "after": revision,
                      "changed_paths_total": len(changed),
                      "changed_paths_examples": changed[:30],
                      "exceeds_300_paths": len(changed) > 300,
                      "semantics": "endpoint-tree difference; not GitHub scheduling"}
    entries = git("ls-tree", "-z", revision + ":.github/workflows").split(b"\0")
    count, matches, errors = 0, [], []
    for entry in entries:
        if not entry:
            continue
        meta, name = entry.split(b"\t", 1)
        mode, kind, oid = meta.decode("ascii").split()
        path = ".github/workflows/" + name.decode("utf-8")
        if kind != "blob" or not path.endswith((".yml", ".yaml")):
            continue
        count += 1
        try:
            row = inspect_workflow(path, git("cat-file", "blob", oid), branch)
            if row is not None:
                row["blob"] = oid
                if changed is not None:
                    row["literal_path_evidence"] = literal_path_evidence(row["path_filters"], changed)
                matches.append(row)
        except (ValueError, UnicodeError, yaml.YAMLError) as exc:
            errors.append({"path": path, "blob": oid, "error": str(exc)[:600]})
    matches.sort(key=lambda x: x["path"])
    report = {"revision": revision, "branch": branch, "workflows": count,
              "unfiltered_confirmed": sum(x["branch_match"] == "yes" and
                                          x["path_scope"] == "every-push" for x in matches),
              "matches": matches, "parse_errors": errors}
    if comparison is not None:
        report["comparison"] = comparison
        report["confirmed_branch_path_evidence_counts"] = {
            label: sum(row["branch_match"] == "yes" and
                       row["literal_path_evidence"]["classification"] == label
                       for row in matches)
            for label in ("unfiltered", "literal-match", "literal-no-match", "unknown-nonliteral")}
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--revision", default="HEAD")
    parser.add_argument("--branch", required=True, help="literal branch name, e.g. ci/agent50")
    parser.add_argument("--before", help="exact before revision for optional endpoint-tree path evidence")
    parser.add_argument("--limit", type=int, default=30)
    parser.add_argument("--strict-yaml", action="store_true", help="exit 1 for parse errors only")
    args = parser.parse_args()
    if not args.branch or args.branch.startswith("refs/") or not 1 <= args.limit <= 200:
        parser.error("use a literal branch name without refs/ and a limit in 1..200")
    result = scan(args.revision, args.branch, args.before)
    result["matches_total"] = len(result["matches"])
    result["parse_errors_total"] = len(result["parse_errors"])
    result["matches"] = result["matches"][:args.limit]
    result["parse_errors"] = result["parse_errors"][:args.limit]
    print(json.dumps(result, indent=2))
    return int(args.strict_yaml and result["parse_errors_total"] > 0)


if __name__ == "__main__":
    sys.exit(main())
