#!/usr/bin/env python3
"""Bounded, read-only job-log previews of standalone/strict/batch Lean audits."""
import argparse
import hashlib
import json
from pathlib import Path

MAX_MANIFEST = 2 * 1024 * 1024
LOG_BYTES = 1024
PHASES = {"compile": "compile.log", "kernel_replay": "kernel.log",
          "audit": "audit.log", "inventory": "inventory.log",
          "statement_check": "named-audit/statement-check.log"}


def compact(value, limit=240):
    if isinstance(value, str):
        return value[:limit] + ("..." if len(value) > limit else "")
    if type(value) in (int, float, bool) or value is None:
        return value
    return "[unexpected value]"


def fields(record, keys):
    return {key: compact(record[key]) for key in keys if key in record}


def ordinary(path, root):
    if not path.is_relative_to(root) or not path.is_file():
        return False
    p = path
    while True:
        if p.is_symlink():
            return False
        if p == root:
            return True
        p = p.parent


def emit(record):
    # One physical line, with no raw workflow-command delimiters from proof text.
    line = json.dumps(record, ensure_ascii=True, separators=(",", ":"))
    print("LEAN-AUDIT-DIAGNOSTIC " + line.replace("##[", r"\u0023#[").replace("::", r"\u003a:"))


def preview_log(path, root, phase):
    if not ordinary(path, root):
        return
    with path.open("rb") as stream:
        head = stream.read(LOG_BYTES)
        size = stream.seek(0, 2)
        tail = b""
        if size > LOG_BYTES:
            stream.seek(max(LOG_BYTES, size - LOG_BYTES))
            tail = stream.read(LOG_BYTES)
    emit(dict(log=str(path.relative_to(root)), phase=phase, bytes=size,
              omitted_bytes=max(0, size - len(head) - len(tail)),
              head=head.decode("utf-8", "replace"), tail=tail.decode("utf-8", "replace")))


def describe(directory, root):
    path = directory / "manifest.json"
    label = str(path.relative_to(root))
    if not ordinary(path, root):
        emit(dict(manifest=label, preview_status="missing-or-nonordinary"))
        return
    try:
        with path.open("rb") as stream:
            raw = stream.read(MAX_MANIFEST + 1)
        if len(raw) > MAX_MANIFEST:
            raise ValueError("manifest exceeds preview cap")
        record = json.loads(raw)
        if not isinstance(record, dict):
            raise ValueError("manifest is not an object")
    except (OSError, ValueError, UnicodeError) as exc:
        emit(dict(manifest=label, preview_status="unavailable", error=compact(str(exc))))
        return
    info = dict(manifest=label, manifest_sha256=hashlib.sha256(raw).hexdigest(),
                **fields(record, ("schema", "source", "source_blob", "claimed_revision", "status",
                                  "error", "statement_scope", "named_audit_exit", "batch_sha256")))
    phases = {name: fields(record[name], ("status", "exit_code", "seconds", "error"))
              for name in PHASES if isinstance(record.get(name), dict)}
    info["phases"] = phases
    if isinstance(record.get("source_transport"), dict):
        info["source_transport"] = fields(record["source_transport"],
            ("format", "archive_blob", "archive_sha256", "archive_bytes",
             "decoded_blob", "decoded_sha256", "decoded_bytes"))
    results = record.get("results")
    if isinstance(results, list):
        info["cases"] = [fields(row, ("id", "status", "exit_code", "error")) for row in results[:4]
                         if isinstance(row, dict) and "id" in row]
        outside = [row for row in results[:16] if isinstance(row, dict)
                   and isinstance(row.get("outside_allowlist"), list) and row["outside_allowlist"]]
        info["outside_allowlist_count"] = len(outside)
        info["outside_allowlist"] = [dict(declaration=compact(row.get("declaration"), 120),
                                          axioms=[compact(a, 100) for a in row["outside_allowlist"][:4]])
                                     for row in outside[:4]]
    for key in ("declarations", "matched_declarations", "named_only_declarations"):
        if isinstance(record.get(key), list):
            info[key + "_count"] = len(record[key])
    emit(info)
    bad = [name for name, result in phases.items() if result.get("status") not in ("pass", "not-run")]
    status = record.get("status", "")
    if not bad and phases and isinstance(status, str) and not (
            status.endswith(("within-allowlist", "outside-allowlist")) or status == "inventoried-not-statement-checked"):
        bad = [next(reversed(phases))]
    if bad:
        phase = bad[-1]
        preview_log(directory / PHASES[phase], root, phase)


def report(root, batch=False):
    describe(root, root)
    directories = [root / f"{i:02d}" for i in range(1, 5)] if batch else [root]
    for directory in directories:
        if batch and directory.is_dir() and not directory.is_symlink():
            describe(directory, root)
        nested = directory / "named-audit"
        if nested.is_dir() and not nested.is_symlink():
            describe(nested, root)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("root", type=Path)
    parser.add_argument("--batch", action="store_true")
    args = parser.parse_args()
    report(args.root.absolute(), args.batch)


if __name__ == "__main__":
    main()
