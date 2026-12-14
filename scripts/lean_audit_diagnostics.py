#!/usr/bin/env python3
"""Bounded, read-only job-log previews of standalone/strict/batch Lean audits."""
import argparse
import hashlib
import json
from pathlib import Path
import re

from lean_missing_name_hints import MAX_NAMED_DECLARATIONS, validate_rows
from lean_log_preview import LOG_BYTES, ordinary, emit, preview_log

MAX_MANIFEST = 2 * 1024 * 1024
MAX_NAME = 1024
MAX_DEPENDENCY_NAMES = 16
MAX_DEPENDENCY_JSON = 1024
MAX_AUDIT_LOG = 256 * 1024
INVENTORY_SCHEMA = "sniper-lean-declaration-inventory-v1"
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


def bounded_exact_names(names):
    """Return all names or None; never disguise a partial list as exact."""
    if len(names) <= MAX_DEPENDENCY_NAMES and len(json.dumps(names, ensure_ascii=True)) <= MAX_DEPENDENCY_JSON:
        return names
    return None


def preview_inventory(record, label):
    """Expose the successful, already parsed page without artifact transport."""
    if (record.get("schema") != INVENTORY_SCHEMA or
            record.get("status") != "inventoried-not-statement-checked"):
        return
    page = record.get("page")
    if not isinstance(page, dict):
        emit(dict(manifest=label, inventory_preview="invalid-page"))
        return
    total, offset, limit = (page.get(k) for k in ("total", "offset", "limit"))
    rows = page.get("rows")
    valid = (all(type(v) is int for v in (total, offset, limit)) and
             total >= 0 and 0 <= offset <= 1000000 and 1 <= limit <= 32 and
             isinstance(rows, list) and len(rows) == max(0, min(limit, total - offset)))
    scope = page.get("scope", "all")
    if scope == "noninternal":
        unfiltered = page.get("unfiltered_total")
        valid = valid and type(unfiltered) is int and unfiltered >= total and record.get("inventory_scope") == scope
    else:
        valid = valid and scope == "all" and "unfiltered_total" not in page and record.get("inventory_scope", "all") == "all"
    if valid:
        end = offset + len(rows)
        expected_next = end if end < total else None
        actual_next = page.get("next_offset")
        valid = (actual_next == expected_next and
                 (actual_next is None or type(actual_next) is int) and
                 "next_offset" in page and all(
                     isinstance(row, dict) and isinstance(row.get("name"), str)
                     and bool(row["name"]) and row.get("kind") in ("theorem", "axiom")
                     and type(row.get("private")) is bool
                     and type(row.get("simple_nonprivate_name")) is bool
                     and isinstance(row.get("type"), str)
                     and type(row.get("type_truncated")) is bool
                     and isinstance(row.get("axioms"), list)
                     and all(isinstance(a, str) for a in row["axioms"])
                     for row in rows))
    if not valid:
        emit(dict(manifest=label, inventory_preview="invalid-page"))
        return
    if any(rows[i-1]["name"] >= rows[i]["name"] for i in range(1, len(rows))):
        emit(dict(manifest=label, inventory_preview="invalid-page"))
        return
    summary = dict(total=total, offset=offset, limit=limit, next_offset=expected_next, rows=len(rows))
    selector = "@inventory"
    if scope == "noninternal":
        summary.update(scope=scope, unfiltered_total=unfiltered)
        selector = "@inventory-noninternal"
    next_selector = f"{selector}:{expected_next}:{limit}" if expected_next is not None and expected_next <= 1000000 else None
    emit(dict(manifest=label, inventory_page=summary, next_inventory_selector=next_selector,
              scope="navigation-only; complete types and axioms in manifest"))
    for index, row in enumerate(rows, offset):
        name = row["name"]
        ty = row["type"]
        axioms = bounded_exact_names(row["axioms"])
        universes = row.get("universes")
        universes = bounded_exact_names(universes) if isinstance(universes, list) and all(isinstance(n, str) for n in universes) else None
        emit(dict(manifest=label, inventory_row=index,
                  name=name if len(name) <= MAX_NAME else None,
                  name_omitted=len(name) > MAX_NAME, kind=row["kind"],
                  private=row["private"], simple_nonprivate_name=row["simple_nonprivate_name"],
                  axiom_count=len(row["axioms"]), axioms=axioms, axioms_omitted=axioms is None,
                  universes=universes, universes_omitted=universes is None, type_preview=ty[:240],
                  type_preview_truncated=row["type_truncated"] or len(ty) > 240))


def preview_unresolved_names(record, directory, root, label):
    """Match only requested names at their generated Lean command lines."""
    if (record.get("schema") != 1 or
            record.get("status") != "audit-failed-or-input-changed" or
            not isinstance(record.get("audit"), dict) or record["audit"].get("status") != "fail"):
        return
    names = record.get("declarations")
    if (not isinstance(names, list) or not 1 <= len(names) <= MAX_NAMED_DECLARATIONS or
            not all(isinstance(n, str) and 0 < len(n) <= MAX_NAME for n in names)):
        return
    path = directory / "audit.log"
    if not ordinary(path, root):
        return
    try:
        with path.open("rb") as stream:
            raw = stream.read(MAX_AUDIT_LOG + 1)
        if len(raw) > MAX_AUDIT_LOG:
            return
        missing = set()
        for line in raw.splitlines():
            msg = json.loads(line)
            if not isinstance(msg, dict) or msg.get("severity") != "error":
                continue
            pos = msg.get("pos")
            if not isinstance(pos, dict) or type(pos.get("line")) is not int:
                continue
            number = pos["line"]
            index = (number - 2) // 2
            if not 0 <= index < len(names):
                continue
            name = names[index]
            prefix = "Unknown identifier" if number % 2 == 0 else "Unknown constant"
            if msg.get("data") == prefix + " " + chr(96) + name + chr(96):
                missing.add(name)
    except (OSError, ValueError, UnicodeError):
        return
    if missing:
        emit(dict(manifest=label, unresolved_requested_names=[n for n in names if n in missing],
                  inventory_selector="@inventory:0:32",
                  hint="Inspect exact source-local names in the namespace hints below, when present, or a separate pinned inventory request; no automatic renaming or audit acceptance."))

        hints = record.get("name_hints")
        if (isinstance(hints, dict) and hints.get("status") == "navigation-only"
                and hints.get("requested") == [n for n in names if n in missing]):
            try:
                rows = validate_rows(hints.get("rows"), hints["requested"])
            except ValueError:
                return
            for row in rows:
                emit(dict(manifest=label, namespace_hint=row,
                          scope="compiled source-local public suffix matches; navigation only, not a passed audit"))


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
             "gzip_blob", "gzip_sha256", "gzip_bytes",
             "decoded_blob", "decoded_sha256", "decoded_bytes"))
    results = record.get("results")
    if isinstance(results, list):
        info["cases"] = [fields(row, ("id", "status", "exit_code", "error")) for row in results[:4]
                         if isinstance(row, dict) and "id" in row]
        outside = [row for row in results[:MAX_NAMED_DECLARATIONS] if isinstance(row, dict)
                   and isinstance(row.get("outside_allowlist"), list) and row["outside_allowlist"]]
        info["outside_allowlist_count"] = len(outside)
        info["outside_allowlist"] = [dict(declaration=compact(row.get("declaration"), 120),
                                          axioms=[compact(a, 100) for a in row["outside_allowlist"][:4]])
                                     for row in outside[:4]]
    for key in ("declarations", "matched_declarations", "named_only_declarations"):
        if isinstance(record.get(key), list):
            info[key + "_count"] = len(record[key])
    emit(info)
    preview_inventory(record, label)
    preview_unresolved_names(record, directory, root, label)
    bad = [name for name, result in phases.items() if result.get("status") not in ("pass", "not-run")]
    status = record.get("status", "")
    if not bad and phases and isinstance(status, str) and not (
            status.endswith(("within-allowlist", "outside-allowlist")) or status == "inventoried-not-statement-checked"):
        bad = [next(reversed(phases))]
    if bad:
        phase = bad[-1]
        preview_log(directory / PHASES[phase], root, phase)



MODULE_SCHEMA = "sniper-lean-module-audit-v1"
MAX_MODULES = 8
MODULE_PHASES = {"audit": "audit.log", "inventory": "inventory.log",
                 "statement_check": "statement-check.log"}


def describe_module(root):
    """Report pinned module phases and only the relevant failing log.

    This is navigation, not a second audit. Never infer acceptance from the
    presence of a log, and never follow a filename supplied by a manifest.
    """
    path = root / "manifest.json"
    if not ordinary(path, root):
        emit(dict(manifest="manifest.json", preview_status="missing-or-nonordinary"))
        return
    try:
        with path.open("rb") as stream:
            raw = stream.read(MAX_MANIFEST + 1)
        if len(raw) > MAX_MANIFEST:
            raise ValueError("manifest exceeds preview cap")
        record = json.loads(raw)
        if not isinstance(record, dict) or record.get("schema") != MODULE_SCHEMA:
            raise ValueError("unexpected module manifest schema")
        modules = record.get("modules")
        if not isinstance(modules, list) or not 2 <= len(modules) <= MAX_MODULES:
            raise ValueError("invalid module count")
        names = set()
        for item in modules:
            if not isinstance(item, dict):
                raise ValueError("invalid module row")
            name, source, blob = (item.get(k) for k in ("module", "source", "blob"))
            if (not isinstance(name, str) or not 1 <= len(name) <= MAX_NAME
                    or not re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*", name)
                    or name in names or not isinstance(source, str)
                    or not 1 <= len(source) <= MAX_NAME
                    or not isinstance(blob, str) or not re.fullmatch(r"[0-9a-f]{40}", blob)):
                raise ValueError("invalid module name, source or blob")
            names.add(name)
    except (OSError, ValueError, UnicodeError, RecursionError) as exc:
        emit(dict(manifest="manifest.json", preview_status="unavailable", error=compact(str(exc))))
        return

    def phase(value):
        return (fields(value, ("status", "exit_code", "seconds", "error"))
                if isinstance(value, dict) else {"status": "not-run"})

    info = dict(manifest="manifest.json", manifest_sha256=hashlib.sha256(raw).hexdigest(),
                **fields(record, ("schema", "revision", "request_sha256", "target_module",
                                  "status", "error", "statement_scope")))
    info["module_count"] = len(modules)
    info["phases"] = {name: phase(record.get(name)) for name in MODULE_PHASES}
    for key in ("declarations", "matched_declarations", "named_only_declarations"):
        if isinstance(record.get(key), list):
            info[key + "_count"] = len(record[key])
    results = record.get("results")
    if isinstance(results, list):
        outside = [row for row in results[:MAX_NAMED_DECLARATIONS]
                   if isinstance(row, dict) and isinstance(row.get("outside_allowlist"), list)
                   and row["outside_allowlist"]]
        info["outside_allowlist_count"] = len(outside)
        info["outside_allowlist"] = [
            dict(declaration=compact(row.get("declaration"), 120),
                 axioms=[compact(a, 100) for a in row["outside_allowlist"][:4]])
            for row in outside[:4]]
    if isinstance(record.get("inventory_request"), dict):
        info["inventory_request"] = fields(record["inventory_request"], ("module", "offset", "limit"))
    if isinstance(record.get("inventory_page"), dict):
        info["inventory_page"] = fields(record["inventory_page"], ("total", "offset", "limit", "next_offset"))
    emit(info)

    # Compilation of all modules precedes kernel replay of all modules.
    # Preserve this phase order, rather than the order of filenames on disk.
    steps = []
    for item in modules:
        name = item["module"]
        emit(dict(manifest="manifest.json", module=name, source=item["source"], blob=item["blob"],
                  compile=phase(item.get("compile")), kernel_replay=phase(item.get("kernel_replay"))))
        steps.append(("compile", name + ".compile.log", phase(item.get("compile"))))
    for item in modules:
        steps.append(("kernel_replay", item["module"] + ".kernel.log", phase(item.get("kernel_replay"))))
    steps.extend((name, filename, info["phases"][name]) for name, filename in MODULE_PHASES.items())

    bad = [step for step in steps if step[2].get("status") not in ("pass", "not-run")]
    status = record.get("status", "")
    finished = isinstance(status, str) and (
        status.endswith(("-within-allowlist", "-outside-allowlist"))
        or status == "inventoried-not-statement-checked")
    if not bad and not finished:
        # A phase can pass while parsing its output or checking input
        # stability fails. Show the last executed phase in that case.
        executed = [step for step in steps if step[2].get("status") != "not-run"]
        bad = executed[-1:]
    if bad:
        name, filename, _ = bad[-1]
        if not preview_log(root / filename, root, name, plain_tail_bytes=4096):
            emit(dict(log=filename, phase=name, preview_status="missing-or-nonordinary"))
        if len(bad) > 1:
            emit(dict(manifest="manifest.json", other_failed_phase_previews_omitted=len(bad) - 1))


def report(root, batch=False, module=False):
    if module:
        describe_module(root)
        return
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
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--batch", action="store_true")
    mode.add_argument("--module", action="store_true")
    args = parser.parse_args()
    report(args.root.absolute(), args.batch, args.module)


if __name__ == "__main__":
    main()
