#!/usr/bin/env python3
"""Read-only inventory of all tracked workflows at one exact Git revision.

Counts direct workflow-directory entries, detects YAML/trigger parse errors,
and groups pathless branch-push triggers across all literal branches in one
pass. Nonliteral GitHub patterns are never approximated. This is diagnostic
evidence, not a GitHub validator, scheduling prediction or research gate.
"""
import argparse
from collections import defaultdict
import json
import sys

import yaml
from ci_push_scope import (WorkflowLoader, NULLS, NONLITERAL, as_patterns,
                           push_config, git, resolve_commit)


def classify(source):
    if len(source) > 500 * 1024:
        raise ValueError("workflow exceeds 500 KiB")
    obj = yaml.load(source.decode("utf-8"), Loader=WorkflowLoader)
    if not isinstance(obj, dict):
        raise ValueError("workflow root is not a mapping")
    enabled, push = push_config(obj.get("on"))
    if not enabled:
        return None
    if push in NULLS:
        push = {}
    if not isinstance(push, dict):
        raise ValueError("push configuration is not a mapping")
    for group in (("branches", "branches-ignore"), ("tags", "tags-ignore"),
                  ("paths", "paths-ignore")):
        if all(key in push for key in group):
            raise ValueError(" and ".join(group) + " are mutually exclusive")
        for key in group:
            if key in push:
                as_patterns(push[key])
    # Explicit tag filters alone do not schedule branch pushes.
    branch_key = next((k for k in ("branches", "branches-ignore") if k in push), None)
    if branch_key is None:
        kind = "tags-only" if ("tags" in push or "tags-ignore" in push) else "all-branches"
        patterns = []
    else:
        patterns = push[branch_key]
        if any(NONLITERAL.search(p) for p in patterns):
            kind = "nonliteral-branch-patterns"
        else:
            kind = "literal-include" if branch_key == "branches" else "literal-exclude"
    path_key = next((k for k in ("paths", "paths-ignore") if k in push), None)
    return {"branch_scope": kind, "branch_filter": branch_key,
            "branch_patterns": patterns, "path_filter": path_key}


def scan(revision):
    revision = resolve_commit(revision)
    entries = git("ls-tree", "-z", revision + ":.github/workflows").split(b"\0")
    count = total_entries = nonregular = push_count = tag_only = path_filtered = 0
    groups = defaultdict(list)
    broad, errors = [], []
    pathless_workflows = 0
    for entry in entries:
        if not entry:
            continue
        total_entries += 1
        meta, name = entry.split(b"\t", 1)
        mode, kind, oid = meta.decode("ascii").split()
        path = ".github/workflows/" + name.decode("utf-8", errors="surrogateescape")
        if not path.endswith((".yml", ".yaml")):
            continue
        if kind != "blob" or mode not in ("100644", "100755"):
            nonregular += 1
            errors.append({"path": path, "blob": oid, "error": "nonregular workflow entry"})
            continue
        count += 1
        try:
            row = classify(git("cat-file", "blob", oid))
        except (ValueError, UnicodeError, yaml.YAMLError) as exc:
            errors.append({"path": path, "blob": oid, "error": str(exc)[:600]})
            continue
        if row is None:
            continue
        push_count += 1
        if row["branch_scope"] == "tags-only":
            tag_only += 1
            continue
        if row["path_filter"] is not None:
            path_filtered += 1
            continue
        pathless_workflows += 1
        item = {"path": path, "blob": oid, **row}
        if row["branch_scope"] == "literal-include":
            for branch in sorted(set(row["branch_patterns"])):
                groups[branch].append(item)
        else:
            broad.append(item)
    for items in groups.values():
        items.sort(key=lambda item: item["path"])
    branch_rows = [{"branch": branch, "count": len(items), "workflows": items}
                   for branch, items in groups.items()]
    branch_rows.sort(key=lambda row: (-row["count"], row["branch"]))
    broad.sort(key=lambda item: item["path"])
    errors.sort(key=lambda item: item["path"])
    return {
        "revision": revision, "workflow_directory_entries": total_entries,
        "contents_api_limit": 1000, "contents_api_warning": total_entries >= 800,
        "regular_yaml_workflows": count, "nonregular_yaml_entries": nonregular,
        "parsed_push_workflows": push_count, "tags_only_push_workflows": tag_only,
        "branch_push_with_path_filter": path_filtered,
        "pathless_branch_push_workflows": pathless_workflows,
        "literal_pathless_branches": branch_rows,
        "broad_or_unknown_pathless_workflows": broad,
        "errors": errors,
        "note": ("Unique workflow count is separate from per-branch counts; a workflow "
                 "may name multiple branches. Broad/excluded/glob scopes are separate; "
                 "path filters are classified by presence only. No scheduling or proof verdict.")
    }


def bounded(report, limit):
    report = dict(report)
    for key in ("literal_pathless_branches", "broad_or_unknown_pathless_workflows", "errors"):
        rows = report[key]
        report[key + "_total"] = len(rows)
        if key == "literal_pathless_branches":
            report[key] = [{**row, "workflows": row["workflows"][:limit]}
                           for row in rows[:limit]]
        else:
            report[key] = rows[:limit]
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--revision", default="HEAD")
    parser.add_argument("--limit", type=int, default=20)
    parser.add_argument("--strict-yaml", action="store_true",
                        help="exit 1 for YAML/trigger parse errors or nonregular workflow entries")
    args = parser.parse_args()
    if not 1 <= args.limit <= 100:
        parser.error("limit must be in 1..100")
    report = scan(args.revision)
    print(json.dumps(bounded(report, args.limit), indent=2))
    return int(args.strict_yaml and bool(report["errors"]))


if __name__ == "__main__":
    sys.exit(main())
