#!/usr/bin/env python3
"""Prepare and audit a pinned Git blob without checking out historical scripts."""
import argparse
import json
from pathlib import Path
import subprocess

from audit_lean_axioms import NAME, SHA, audit, blob_sha, sha256
from audit_lean_statements import MAX_JSON_BYTES, parse_statements, strict_audit, statement_audit_scope
from replay_lean import SOURCE_PATH
from inventory_lean_declarations import inventory, page_spec


def names(csv, *, required=False):
    values = [value.strip() for value in csv.split(",")] if csv else []
    if (required and not values) or len(values) > 16 or len(set(values)) != len(values) or not all(NAME.fullmatch(v) for v in values):
        raise ValueError("use comma-separated distinct simple qualified names (1-16 declarations, 0-16 allowed axioms)")
    return values


def git(root, *args):
    return subprocess.check_output(["git", "-C", str(root), "--literal-pathspecs", *args])


def validate_statement_scope(raw, declarations, subset=False):
    if type(subset) is not bool:
        raise ValueError("statement_subset must be boolean")
    if not raw:
        if subset:
            raise ValueError("mixed statement audit requires expected statements")
        return
    statements = parse_statements(raw)
    if subset:
        statement_audit_scope(statements, declarations)
    elif set(statements) != set(declarations):
        raise ValueError("expected statement names must match the audit declarations; "
                         "use explicit statement-subset mode for a proper subset")


def prepare(root, out, *, source, expected_blob, revision="", declarations, allowed="", fetch_missing=False,
            statements_json="", statement_subset=False):
    selection = page_spec(declarations)
    raw = statements_json.encode("utf-8")
    if selection is not None:
        if allowed or raw or statement_subset:
            raise ValueError("inventory cannot be combined with allowlist or expected statements")
    else:
        declarations, allowed = names(declarations, required=True), names(allowed)
        validate_statement_scope(raw, declarations, statement_subset)
    if not SOURCE_PATH.fullmatch(source) or len(source) > 1024:
        raise ValueError("source must be an exact ordinary problem-local .lean path")
    if not SHA.fullmatch(expected_blob):
        raise ValueError("audit requires the full lowercase expected Git blob SHA")
    revision = revision or git(root, "rev-parse", "HEAD").decode("ascii").strip()
    if not SHA.fullmatch(revision):
        raise ValueError("revision must be a full lowercase commit SHA")
    try:
        kind = git(root, "cat-file", "-t", revision)
    except subprocess.CalledProcessError:
        if not fetch_missing:
            raise
        git(root, "fetch", "--no-tags", "--depth=1", "origin", revision)
        kind = git(root, "cat-file", "-t", revision)
    if kind != b"commit\n":
        raise ValueError("revision is not a Git commit")
    entry = git(root, "ls-tree", "-z", revision, "--", source)
    header, sep, path = entry[:-1].partition(b"\t")
    if entry.count(b"\0") != 1 or not sep or path != source.encode("ascii"):
        raise ValueError("source not uniquely tracked at this revision")
    mode, kind, blob = header.decode("ascii").split()
    if mode not in {"100644", "100755"} or kind != "blob" or blob != expected_blob:
        raise ValueError("source is not an ordinary file or its Git blob differs from the review pin")
    data = git(root, "cat-file", "blob", blob)
    data.decode("utf-8")
    if b"\0" in data or data.startswith(b"version https://git-lfs.github.com/spec/v1\n") or blob_sha(data) != blob:
        raise ValueError("invalid or mismatched Lean source bytes")
    out.mkdir(parents=True, exist_ok=False)
    (out / "source.lean").write_bytes(data)
    request = {"source": source, "revision": revision, "blob": blob}
    if selection is not None:
        request["inventory"] = selection
    else:
        request.update(declarations=declarations, allowed_axioms=allowed)
    if raw:
        (out / "expected-statements.json").write_bytes(raw)
        request["expected_statements_sha256"] = sha256(raw)
    if statement_subset:
        request["statement_subset"] = True
    (out / "request.json").write_text(json.dumps(request, indent=2) + "\n", encoding="utf-8")
    return request


def run(prepared, out, *, lean="lean", kernel_replay=False):
    request = json.loads((prepared / "request.json").read_text(encoding="utf-8"))
    if "inventory" in request:
        selection = request["inventory"]
        if (set(request) != {"source", "revision", "blob", "inventory"}
                or not isinstance(selection, dict) or set(selection) != {"offset", "limit"}):
            raise ValueError("invalid prepared inventory request")
        return inventory(prepared / "source.lean", out, lean=lean,
                         expected_blob=request["blob"], revision=request["revision"],
                         source_label=request["source"], **selection)
    subset = request.get("statement_subset", False)
    if "expected_statements_sha256" in request:
        with (prepared / "expected-statements.json").open("rb") as stream:
            raw = stream.read(MAX_JSON_BYTES + 1)
        if sha256(raw) != request["expected_statements_sha256"]:
            raise ValueError("prepared expected statements changed")
        validate_statement_scope(raw, request["declarations"], subset)
        extra = {"named_declarations": request["declarations"]} if subset else {}
        return strict_audit(prepared / "source.lean", raw, out, lean=lean,
                            expected_blob=request["blob"], revision=request["revision"],
                            source_label=request["source"], allow=request["allowed_axioms"], **extra)
    validate_statement_scope(b"", request["declarations"], subset)
    extra = {"kernel_replay": True} if kernel_replay else {}
    return audit(prepared / "source.lean", request["declarations"], out,
                 lean=lean, expected_blob=request["blob"], revision=request["revision"],
                 source_label=request["source"], allow=request["allowed_axioms"], **extra)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="command", required=True)
    p = commands.add_parser("prepare")
    p.add_argument("--root", type=Path, default=Path.cwd())
    p.add_argument("--source", required=True)
    p.add_argument("--expected-blob", required=True)
    p.add_argument("--revision", default="")
    p.add_argument("--declarations", required=True)
    p.add_argument("--allowed", default="")
    p.add_argument("--statements-json", default="")
    p.add_argument("--statement-subset", action="store_true")
    p.add_argument("--fetch-missing", action="store_true")
    p.add_argument("--out", type=Path, required=True)
    p = commands.add_parser("run")
    p.add_argument("--prepared", type=Path, required=True)
    p.add_argument("--out", type=Path, required=True)
    p.add_argument("--lean", default="lean")
    p.add_argument("--kernel-replay", action="store_true")
    a = parser.parse_args()
    try:
        if a.command == "prepare":
            print(json.dumps(prepare(a.root, a.out, source=a.source, expected_blob=a.expected_blob,
                                     revision=a.revision, declarations=a.declarations, allowed=a.allowed,
                                     fetch_missing=a.fetch_missing, statements_json=a.statements_json,
                                     statement_subset=a.statement_subset), indent=2))
            return 0
        return run(a.prepared, a.out, lean=a.lean, kernel_replay=a.kernel_replay)
    except (ValueError, OSError, subprocess.SubprocessError) as exc:
        parser.error(str(exc))


if __name__ == "__main__":
    raise SystemExit(main())
