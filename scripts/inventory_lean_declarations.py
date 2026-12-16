#!/usr/bin/env python3
"""Inventory declarations originating in one exact-pinned standalone Lean module."""
import argparse
import json
import re
from pathlib import Path
import subprocess

from audit_lean_axioms import (DEFAULT_VERSION, MODULE, NAME, SHA, blob_sha,
                              checkpoint, compiled_hashes, execute, kernel_recheck, sha256)

MAX_SOURCE = 2 * 1024 * 1024
MAX_PAGE = 32
MAX_TYPE = 4096
MAX_LOG = 4 * 1024 * 1024
MARKER = "SNIPER_DECL "
COUNT = "SNIPER_DECL_COUNT "
# Only metadata from the target module. Lean's standard axiom collector follows
# transitive dependencies, including private axioms and native_decide axioms.
TEMPLATE = '''import Lean
import SniperAuditSource

open Lean Elab Command Meta
set_option Elab.async false
set_option pp.universes true
set_option pp.fullNames true

run_cmd do
  let env ← getEnv
  let entries := env.constants.toList.filter fun (name, info) =>
    match env.getModuleIdxFor? name with
    | some idx => env.header.moduleNames[idx]! == `SniperAuditSource &&
      (match info with | .thmInfo _ | .axiomInfo _ => true | _ => false)
    | none => false
  let entries := entries.toArray.qsort (fun a b => a.1.toString < b.1.toString)
  for (name, info) in entries.extract OFFSET (OFFSET + LIMIT) do
    let ty ← liftTermElabM <| Meta.ppExpr info.type
    let pretty := ty.pretty
    let deps ← collectAxioms name
    let kind := match info with | .thmInfo _ => "theorem" | _ => "axiom"
    let row := Json.mkObj [("name", toJson name.toString), ("kind", toJson kind),
      ("private", toJson (isPrivateName name)),
      ("universes", toJson (info.levelParams.map Name.toString)),
      ("type", toJson ((pretty.take 4096).toString)),
      ("type_truncated", toJson (decide (pretty.length > 4096))),
      ("axioms", toJson ((deps.map Name.toString).qsort (· < ·)))]
    logInfo m!"SNIPER_DECL {row.compress}"
  logInfo m!"SNIPER_DECL_COUNT {entries.size}"
'''


def page_spec(value):
    """Reserved selector for existing exact-pinned CI route; None for normal names."""
    if not value.startswith("@inventory"):
        return None
    parts = value.split(":")
    if parts[0] not in ("@inventory", "@inventory-noninternal") or len(parts) not in (1, 3):
        raise ValueError("use @inventory or @inventory-noninternal, optionally :OFFSET:LIMIT")
    scope = {"scope": "noninternal"} if parts[0] == "@inventory-noninternal" else {}
    if len(parts) == 1:
        return {"offset": 0, "limit": 16, **scope}
    if not all(p.isascii() and p.isdecimal() and len(p) <= 7 for p in parts[1:]):
        raise ValueError("invalid inventory page")
    offset, limit = map(int, parts[1:])
    validate_page(offset, limit)
    return {"offset": offset, "limit": limit, **scope}


def validate_scope(scope):
    if scope not in ("all", "noninternal"):
        raise ValueError("inventory scope must be all or noninternal")


def validate_page(offset, limit):
    if type(offset) is not int or type(limit) is not int or not 0 <= offset <= 1000000 or not 1 <= limit <= MAX_PAGE:
        raise ValueError("inventory offset 0..1000000, limit 1..32 required")


def inventory_program(module, offset, limit, scope="all"):
    """Use the same checked diagnostic format for any exact flat local module."""
    validate_page(offset, limit)
    validate_scope(scope)
    if not isinstance(module, str) or not re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*", module):
        raise ValueError("inventory module must be a simple flat module name")
    # Substitute numeric placeholders first, in case the actual module name
    # contains the literal text OFFSET or LIMIT.
    template = TEMPLATE
    if scope == "noninternal":
        # Lean's name convention, not a source-authorship or axiom filter.
        # Collect transitive axioms of every retained declaration unchanged.
        template = template.replace(
            "  let entries := entries.toArray.qsort",
            "  let unfilteredCount := entries.length\n"
            "  let entries := entries.filter fun (name, _) => !name.isInternalDetail && !isPrivateName name\n"
            "  let entries := entries.toArray.qsort")
        template = template.replace(
            "SNIPER_DECL_COUNT {entries.size}",
            "SNIPER_DECL_COUNT {entries.size}/{unfilteredCount}")
    return (template.replace("OFFSET", str(offset)).replace("LIMIT", str(limit))
            .replace("SniperAuditSource", module).encode("utf-8"))


def parse_inventory(raw, offset, limit, scope="all"):
    validate_page(offset, limit)
    validate_scope(scope)
    if len(raw) > MAX_LOG:
        raise ValueError("inventory diagnostics exceed 4 MiB; reduce page size")
    rows, total, unfiltered = [], None, None
    for line in raw.splitlines():
        msg = json.loads(line)
        if not isinstance(msg, dict) or msg.get("severity") == "error":
            raise ValueError("invalid or erroneous inventory diagnostic")
        data = msg.get("data")
        if not isinstance(data, str) or not data.startswith((MARKER, COUNT)):
            continue
        pos = msg.get("pos")
        if (msg.get("severity") != "information" or not isinstance(pos, dict)
                or pos.get("line") != TEMPLATE[:TEMPLATE.index("run_cmd")].count("\n") + 1
                or total is not None):
            raise ValueError("unexpected inventory marker")
        if data.startswith(COUNT):
            values = data[len(COUNT):].split("/")
            if (len(values) != (2 if scope == "noninternal" else 1)
                    or not all(v.isascii() and v.isdecimal() and len(v) <= 10 for v in values)):
                raise ValueError("invalid inventory count")
            total = int(values[0])
            if scope == "noninternal":
                unfiltered = int(values[1])
                if unfiltered < total:
                    raise ValueError("invalid unfiltered inventory count")
            continue
        row = json.loads(data[len(MARKER):])
        keys = {"name", "kind", "private", "universes", "type", "type_truncated", "axioms"}
        if not isinstance(row, dict) or set(row) != keys or row["kind"] not in ("theorem", "axiom"):
            raise ValueError("invalid inventory row")
        if (not isinstance(row["name"], str) or not row["name"] or type(row["private"]) is not bool
                or not isinstance(row["type"], str) or len(row["type"]) > MAX_TYPE
                or type(row["type_truncated"]) is not bool
                or (row["type_truncated"] and len(row["type"]) != MAX_TYPE)):
            raise ValueError("invalid inventory name or type")
        for field in ("universes", "axioms"):
            seq = row[field]
            if not isinstance(seq, list) or not all(isinstance(s, str) and s for s in seq) or len(set(seq)) != len(seq):
                raise ValueError("invalid inventory " + field)
        if row["axioms"] != sorted(row["axioms"]) or (rows and rows[-1]["name"] >= row["name"]):
            raise ValueError("unsorted or duplicate inventory declarations/axioms")
        row["simple_nonprivate_name"] = not row["private"] and NAME.fullmatch(row["name"]) is not None
        rows.append(row)
    if total is None or len(rows) != max(0, min(limit, total - offset)):
        raise ValueError("missing/incomplete inventory page")
    page = {"total": total, "offset": offset, "limit": limit, "rows": rows,
            "next_offset": offset + len(rows) if offset + len(rows) < total else None}
    if scope == "noninternal":
        page.update(scope=scope, unfiltered_total=unfiltered)
    return page


def inventory(source, out, *, expected_blob, revision=None, source_label=None, lean="lean", offset=0, limit=16, timeout=120, scope="all"):
    validate_page(offset, limit)
    validate_scope(scope)
    if not SHA.fullmatch(expected_blob or "") or (revision is not None and not SHA.fullmatch(revision)):
        raise ValueError("full source blob and optional revision SHA required")
    if timeout <= 0 or source.suffix != ".lean":
        raise ValueError("positive timeout and .lean source required")
    with source.open("rb") as stream:
        data = stream.read(MAX_SOURCE + 1)
    data.decode("utf-8")
    if len(data) > MAX_SOURCE or b"\0" in data or data.startswith(b"version https://git-lfs.github.com/spec/v1\n") or blob_sha(data) != expected_blob:
        raise ValueError("invalid source bytes or source blob mismatch")
    lean = str(Path(lean).resolve()) if "/" in lean else lean
    version = subprocess.check_output([lean, "--version"], text=True, timeout=15).strip()
    if f"(version {DEFAULT_VERSION}," not in version:
        raise ValueError("unexpected Lean version: " + version)
    out = out.resolve()
    out.mkdir(parents=True, exist_ok=False)
    copy = out / (MODULE + ".lean")
    copy.write_bytes(data)
    generated = out / "SniperDeclarationInventory.lean"
    program = inventory_program(MODULE, offset, limit, scope)
    generated.write_bytes(program)
    record = dict(schema="sniper-lean-declaration-inventory-v1", source=source_label or str(source),
                  source_blob=expected_blob, source_sha256=sha256(data), claimed_revision=revision,
                  lean_version=version, module=MODULE, inventory_sha256=sha256(program),
                  offset=offset, limit=limit, status="compiling", compile=None,
                  kernel_replay=None, inventory=None, page=None)
    if scope == "noninternal":
        record["inventory_scope"] = scope
    checkpoint(out, record)
    record["compile"] = execute(lean, ["-o", MODULE + ".olean", copy.name], out, "compile.log", timeout)
    try:
        record["olean_parts_sha256"] = compiled_hashes(out)
    except (OSError, ValueError):
        record["olean_parts_sha256"] = None

    def unchanged():
        try:
            return (copy.read_bytes() == data and generated.read_bytes() == program
                    and compiled_hashes(out) == record["olean_parts_sha256"])
        except (OSError, ValueError):
            return False

    if record["compile"]["status"] != "pass" or not unchanged():
        record["status"] = "compile-failed-or-input-changed"
        checkpoint(out, record)
        return 1
    record["status"] = "kernel-replaying"
    checkpoint(out, record)
    record["kernel_replay"] = kernel_recheck(lean, out, timeout)
    if record["kernel_replay"]["status"] != "pass" or not unchanged():
        record["status"] = "kernel-replay-failed-or-input-changed"
        checkpoint(out, record)
        return 1
    record["status"] = "inventorying"
    checkpoint(out, record)
    record["inventory"] = execute(lean, [generated.name], out, "inventory.log", timeout)
    if record["inventory"]["status"] != "pass" or not unchanged():
        record["status"] = "inventory-failed-or-input-changed"
        checkpoint(out, record)
        return 1
    try:
        with (out / "inventory.log").open("rb") as stream:
            record["page"] = parse_inventory(stream.read(MAX_LOG + 1), offset, limit, scope)
    except (ValueError, OSError) as exc:
        record.update(status="unparsed", error=str(exc))
        checkpoint(out, record)
        return 1
    record["status"] = "inventoried-not-statement-checked"
    checkpoint(out, record)
    page = record["page"]
    print(json.dumps({"status": record["status"], "total": page["total"], "offset": offset,
                      "next_offset": page["next_offset"], "rows": len(page["rows"]),
                      "manifest": str(out / "manifest.json")}, ensure_ascii=False))
    return 0


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("source", type=Path)
    p.add_argument("--expected-blob", required=True)
    p.add_argument("--revision")
    p.add_argument("--source-label")
    p.add_argument("--lean", default="lean")
    p.add_argument("--offset", type=int, default=0)
    p.add_argument("--limit", type=int, default=16)
    p.add_argument("--scope", choices=("all", "noninternal"), default="all")
    p.add_argument("--timeout", type=int, default=120)
    p.add_argument("--out", type=Path, required=True)
    a = p.parse_args()
    try:
        return inventory(a.source, a.out, expected_blob=a.expected_blob, revision=a.revision,
                         source_label=a.source_label, lean=a.lean, offset=a.offset, limit=a.limit, timeout=a.timeout, scope=a.scope)
    except (ValueError, OSError, subprocess.SubprocessError) as exc:
        p.error(str(exc))


if __name__ == "__main__":
    raise SystemExit(main())
