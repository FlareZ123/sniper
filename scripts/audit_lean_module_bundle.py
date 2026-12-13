#!/usr/bin/env python3
"""Read-only, exact Git-pinned named/strict audit of a small flat Lean module bundle."""
import argparse
import json
from pathlib import Path
import re
import subprocess

from audit_lean_axioms import (NAME, SHA, DEFAULT_VERSION, blob_sha, sha256, checkpoint,
                              compiled_hashes, execute, kernel_recheck, parse_audit)
from audit_lean_statements import (unique_object, parse_statements, generate,
                                   check_markers, parse_dependency_markers)
from replay_lean import SOURCE_PATH
from lean_ci_audit import git, gzip_source, decode_gzip_source, MAX_GZIP_ARCHIVE
from materialize_source_chunks import assemble
from inventory_lean_declarations import MAX_LOG, inventory_program, parse_inventory, validate_page

SCHEMA = "sniper-lean-module-audit-v1"
MAX_REQUEST = 65536
MAX_SOURCE = 2 * 1024 * 1024
MAX_MODULES = 8
MODULE_NAME = re.compile(r"[A-Za-z_][A-Za-z0-9_]*")
RESERVED = {"Init", "Lean", "Std", "SniperBundleAudit", "SniperStatementCheck", "SniperAuditSource", "SniperDeclarationInventory"}


def names(values, minimum):
    if (not isinstance(values, list) or not minimum <= len(values) <= 16
            or not all(isinstance(n, str) and NAME.fullmatch(n) for n in values)
            or len(set(values)) != len(values)):
        raise ValueError("use distinct qualified declaration or axiom names")
    return values


def inventory_spec(obj, modules):
    """Select one exact supplied module, defaulting to the final import target."""
    if "inventory" not in obj:
        return None
    if set(obj) != {"revision", "modules", "inventory"}:
        raise ValueError("inventory cannot be combined with named/strict audit settings")
    spec = obj["inventory"]
    if not isinstance(spec, dict) or not set(spec) <= {"module", "offset", "limit"}:
        raise ValueError("inventory accepts only module, offset and limit")
    module = spec.get("module", modules[-1]["module"])
    if not isinstance(module, str) or module not in {m["module"] for m in modules}:
        raise ValueError("inventory module must be an exact supplied module")
    offset, limit = spec.get("offset", 0), spec.get("limit", 16)
    validate_page(offset, limit)
    return dict(module=module, offset=offset, limit=limit)


def parse_request(raw):
    if len(raw) > MAX_REQUEST:
        raise ValueError("request exceeds 64 KiB")
    obj = json.loads(raw.decode("utf-8"), object_pairs_hook=unique_object)
    required = {"revision", "modules"}
    optional = {"declarations", "allowed_axioms", "expected_statements", "statement_subset", "declaration_modules", "inventory"}
    if (not isinstance(obj, dict) or not required <= set(obj) <= required | optional
            or ("declarations" in obj) == ("inventory" in obj)):
        raise ValueError("invalid bundle request fields; supply declarations OR inventory")
    rev, entries = obj["revision"], obj["modules"]
    if not isinstance(rev, str) or not SHA.fullmatch(rev):
        raise ValueError("revision must be one full lowercase commit SHA")
    if not isinstance(entries, list) or not 2 <= len(entries) <= MAX_MODULES:
        raise ValueError(f"supply 2-{MAX_MODULES} modules in dependency order; last is the import target")
    modules, slugs, seen = [], set(), set()
    for entry in entries:
        if not isinstance(entry, dict) or set(entry) != {"source", "blob"}:
            raise ValueError("each module requires exact source and blob")
        path, blob = entry["source"], entry["blob"]
        if (not isinstance(path, str) or len(path) > 1024 or (not SOURCE_PATH.fullmatch(path) and not gzip_source(path))
                or not isinstance(blob, str) or not SHA.fullmatch(blob)):
            raise ValueError("invalid problem-local Lean path or blob pin")
        name = Path(path[:-3] if gzip_source(path) else path).stem
        if not MODULE_NAME.fullmatch(name) or name in RESERVED or name in seen:
            raise ValueError("flat module names must be distinct and non-reserved: " + name)
        seen.add(name)
        slugs.add(path.split("/")[1])
        modules.append(dict(source=path, blob=blob, module=name))
    if len(slugs) != 1:
        raise ValueError("modules must belong to one problem")
    if inventory_spec(obj, modules) is not None:
        return rev, modules, [], [], None
    declarations = names(obj["declarations"], 1)
    declaration_origins(obj, modules, declarations)
    allowed = names(obj.get("allowed_axioms", []), 0)
    subset = obj.get("statement_subset", False)
    if type(subset) is not bool:
        raise ValueError("statement_subset must be a boolean")
    statements = None
    if "expected_statements" in obj:
        if not isinstance(obj["expected_statements"], dict):
            raise ValueError("expected_statements must be a JSON object")
        statements = parse_statements(json.dumps(obj["expected_statements"], ensure_ascii=False,
                                                  allow_nan=False).encode("utf-8"))
        if subset:
            if not set(statements) < set(declarations):
                raise ValueError("statement_subset requires a nonempty proper subset of declarations")
        elif set(statements) != set(declarations):
            raise ValueError("statement names must exactly cover declarations")
    elif subset:
        raise ValueError("statement_subset requires expected_statements")
    return rev, modules, declarations, allowed, statements


def declaration_origins(obj, modules, declarations):
    """Require a complete exact origin map, or keep the historical final-module default."""
    if "declaration_modules" not in obj:
        return {name: modules[-1]["module"] for name in declarations}
    origins = obj["declaration_modules"]
    local = {m["module"] for m in modules}
    if (not isinstance(origins, dict) or set(origins) != set(declarations)
            or not all(isinstance(m, str) and m in local for m in origins.values())):
        raise ValueError("declaration_modules must map every declaration to its exact supplied module")
    return origins


def source_bytes(root, rev, spec):
    path, blob = spec["source"], spec["blob"]
    entry = git(root, "ls-tree", "-z", rev, "--", path)
    header, sep, observed = entry[:-1].partition(b"\t")
    if entry.count(b"\0") != 1 or not sep or observed != path.encode("ascii"):
        raise ValueError("source not uniquely tracked: " + path)
    mode, kind, actual = header.decode("ascii").split()
    if mode not in {"100644", "100755"} or kind != "blob" or actual != blob:
        raise ValueError("source not ordinary or pin mismatch: " + path)
    limit = MAX_GZIP_ARCHIVE if gzip_source(path) else MAX_SOURCE
    if int(git(root, "cat-file", "-s", blob)) > limit:
        raise ValueError("source exceeds byte limit: " + path)
    return git(root, "cat-file", "blob", blob)


def validate_bytes(data, spec):
    """Return exact decoded UTF-8 bytes and optional tracked-archive metadata."""
    if gzip_source(spec["source"]):
        return decode_gzip_source(data, spec["blob"])
    if (len(data) > MAX_SOURCE or b"\0" in data
            or data.startswith(b"version https://git-lfs.github.com/spec/v1\n")
            or blob_sha(data) != spec["blob"]):
        raise ValueError("invalid or mismatched source bytes: " + spec["source"])
    data.decode("utf-8")
    return data, None


def decode_bundle(modules, stored):
    if len(modules) != len(stored) or sum(map(len, stored)) > MAX_GZIP_ARCHIVE:
        raise ValueError("bundle exceeds aggregate stored-byte limit")
    decoded, total = [], 0
    for spec, raw in zip(modules, stored):
        data, transport = validate_bytes(raw, spec)
        total += len(data)
        if total > MAX_SOURCE:
            raise ValueError("bundle exceeds aggregate 2 MiB decoded limit")
        decoded.append((data, transport))
    return decoded


def read_request(path):
    with path.open("rb") as stream:
        return stream.read(MAX_REQUEST + 1)


def prepare(root, request, out, *, fetch_missing=False):
    raw = read_request(request)
    rev, modules, _, _, _ = parse_request(raw)
    try:
        kind = git(root, "cat-file", "-t", rev)
    except subprocess.CalledProcessError:
        if not fetch_missing:
            raise
        git(root, "fetch", "--no-tags", "--depth=1", "origin", rev)
        kind = git(root, "cat-file", "-t", rev)
    if kind != b"commit\n":
        raise ValueError("revision is not a commit")
    sources = [source_bytes(root, rev, spec) for spec in modules]
    write_prepared(out, raw, modules, sources)
    return modules


def write_prepared(out, raw, modules, sources):
    decoded = decode_bundle(modules, sources)
    out.mkdir(parents=True, exist_ok=False)
    (out / "request.json").write_bytes(raw)
    for spec, stored, (data, transport) in zip(modules, sources, decoded):
        name = spec["module"] + ".lean"
        (out / name).write_bytes(data)
        if transport is not None:
            (out / (name + ".gz")).write_bytes(stored)


def verified_chunks(raw, paths):
    """Match complete verified connector pages to every literal audit request pin."""
    rev, modules, _, _, _ = parse_request(raw)
    gzip_paths = {spec["source"] for spec in modules if gzip_source(spec["source"])}
    for path in paths:
        if path.is_symlink() or not path.is_file():
            raise ValueError("not an ordinary source page: " + str(path))
    sources, pages, manifest = assemble(paths, max_files=MAX_MODULES, gzip_paths=gzip_paths)
    if manifest["revision"] != rev or set(sources) != {m["source"] for m in modules}:
        raise ValueError("connector pages do not exactly cover the requested revision and paths")
    data = []
    for spec in modules:
        if manifest["files"][spec["source"]]["blob_sha"] != spec["blob"]:
            raise ValueError("connector page blob differs from request: " + spec["source"])
        data.append(sources[spec["source"]])
    # Check archive and decoded bytes, including the aggregate expansion bound,
    # before preparation or replay; the page manifest pins the stored bytes.
    decode_bundle(modules, data)
    return modules, data, pages, manifest


def write_pages(out, pages):
    (out / "chunks").mkdir()
    for name, raw in pages:
        (out / name).write_bytes(raw)


def prepare_chunks(request, paths, out):
    """No checkout required; validate all page bytes before writing any output."""
    raw = read_request(request)
    modules, sources, pages, _ = verified_chunks(raw, paths)
    write_prepared(out, raw, modules, sources)
    write_pages(out, pages)
    return modules


def ordinary_bytes(path, bounded=True):
    limit = MAX_GZIP_ARCHIVE if path.name.endswith(".lean.gz") else MAX_SOURCE
    if path.is_symlink() or not path.is_file() or (bounded and path.stat().st_size > limit):
        raise ValueError("not a bounded ordinary input: " + str(path))
    return path.read_bytes()


def audit_source(target, declarations, origins):
    lines = ["import Lean", "import " + target]
    for name in declarations:
        lines.extend([f"#check @{name}", f"#print axioms {name}"])
    lines += [
        "open Lean Elab Command",
        'elab "#sniper_bundle_theorem " id:ident " from " origin:ident : command => do',
        "  let env ← getEnv",
        "  let name := id.getId",
        '  let some (.thmInfo _) := env.find? name | throwError "not an exact theorem: {name}"',
        '  let some idx := env.getModuleIdxFor? name | throwError "missing theorem module: {name}"',
        "  unless env.header.moduleNames[idx]! == origin.getId do",
        '    throwError "not from requested module {origin.getId}: {name} (actual: {env.header.moduleNames[idx]!})"',
    ]
    lines.extend(f"#sniper_bundle_theorem {name} from {origins[name]}" for name in declarations)
    return ("\n".join(lines) + "\n").encode("utf-8")


def run(prepared, out, *, lean="lean", expect_version=DEFAULT_VERSION, timeout=120):
    raw = read_request(prepared / "request.json")
    rev, modules, declarations, allowed, statements = parse_request(raw)
    request = json.loads(raw.decode("utf-8"), object_pairs_hook=unique_object)
    selection = inventory_spec(request, modules)
    origins = declaration_origins(request, modules, declarations) if selection is None else {}
    if timeout <= 0:
        raise ValueError("positive per-phase timeout required")
    lean = str(Path(lean).resolve()) if "/" in lean else lean
    version = subprocess.check_output([lean, "--version"], text=True, timeout=15).strip()
    if f"(version {expect_version}," not in version:
        raise ValueError("unexpected Lean version: " + version)
    prefix = Path(subprocess.check_output([lean, "--print-prefix"], text=True, timeout=15).strip())
    if not (prefix / "lib" / "lean").is_dir():
        raise ValueError("missing Lean library prefix")
    sources, module_transports, stored = {}, {}, []
    for spec in modules:
        module = spec["module"]
        if (prefix / "lib" / "lean" / (module + ".olean")).exists():
            raise ValueError("module shadows official library: " + module)
        path = module + (".lean.gz" if gzip_source(spec["source"]) else ".lean")
        stored.append(ordinary_bytes(prepared / path))
    decoded = decode_bundle(modules, stored)
    for spec, archive, (data, info) in zip(modules, stored, decoded):
        module = spec["module"]
        path = module + ".lean"
        if info is not None:
            if ordinary_bytes(prepared / path) != data:
                raise ValueError("prepared decoded Lean module changed: " + module)
            sources[path + ".gz"] = archive
            module_transports[module] = info
        sources[path] = data
    transport = None
    chunk_dir = prepared / "chunks"
    if chunk_dir.exists() or chunk_dir.is_symlink():
        if chunk_dir.is_symlink() or not chunk_dir.is_dir():
            raise ValueError("invalid prepared source-page directory")
        paths = sorted(chunk_dir.iterdir())
        if any(not re.fullmatch(r"[0-9]{3}\.json", p.name) for p in paths):
            raise ValueError("unexpected prepared source-page filename")
        _, data, pages, transport = verified_chunks(raw, paths)
        if any(sources[m["module"] + (".lean.gz" if gzip_source(m["source"]) else ".lean")] != b
               for m, b in zip(modules, data)):
            raise ValueError("prepared modules differ from verified source pages")
    out = out.resolve()
    out.mkdir(parents=True, exist_ok=False)
    (out / "request.json").write_bytes(raw)
    if transport is not None:
        write_pages(out, pages)
    target = modules[-1]["module"]
    if selection is None:
        sources["SniperBundleAudit.lean"] = audit_source(target, declarations, origins)
    else:
        sources["SniperDeclarationInventory.lean"] = inventory_program(**selection)
    if statements is not None:
        strict, locations = generate(statements, module=target,
                                     local_modules=[m["module"] for m in modules],
                                     declaration_modules={n: origins[n] for n in statements})
        sources["SniperStatementCheck.lean"] = strict
    for name, data in sources.items():
        (out / name).write_bytes(data)
    record = dict(schema=SCHEMA, revision=rev, request_sha256=sha256(raw), lean_version=version,
                  target_module=target, declarations=declarations, declaration_modules=origins,
                  allowed_axioms=allowed,
                  modules=[dict(spec, source_sha256=sha256(sources[spec["module"] + ".lean"]),
                                compile=None, kernel_replay=None,
                                **({"source_transport": module_transports[spec["module"]]}
                                   if spec["module"] in module_transports else {}))
                           for spec in modules],
                  generated_sources={n: sha256(v) for n, v in sources.items() if n.startswith("Sniper")},
                  status="compiling", audit=None, statement_check=None, results=[])
    if selection is not None:
        record.update(inventory_request=selection, inventory=None, inventory_page=None)
    mixed = statements is not None and set(statements) != set(declarations)
    if statements is not None:
        record["statement_scope"] = "proper-subset" if mixed else "all"
        record["statement_declarations"] = list(statements)
        record["named_only_declarations"] = [n for n in declarations if n not in statements]
    if transport is not None:
        record["input_kind"] = "connector-source-chunks"
        record["source_transport"] = transport
        record["source_transport_note"] = (
            "Exact source bytes verified against request pins; offline transport "
            "does not independently establish historical Git ancestry.")
    parts = {}

    def stable():
        try:
            actual = {p.name: sha256(ordinary_bytes(p, False)) for p in out.glob("*.olean*")}
            return (actual == parts and (out / "request.json").read_bytes() == raw
                    and all(ordinary_bytes(out / n) == data for n, data in sources.items()))
        except (OSError, ValueError):
            return False

    def save():
        checkpoint(out, record)

    def fail(status, error=None):
        record["status"] = status
        if error is not None:
            record["error"] = str(error)
        save()
        return 1

    save()
    for item in record["modules"]:
        module = item["module"]
        item["compile"] = execute(lean, ["-o", module + ".olean", module + ".lean"],
                                  out, module + ".compile.log", timeout)
        if item["compile"]["status"] != "pass":
            return fail("compile-failed")
        try:
            compiled = compiled_hashes(out, module)
        except (OSError, ValueError) as exc:
            return fail("compile-failed", exc)
        parts.update(compiled)
        item["olean_parts_sha256"] = compiled
        if not stable():
            return fail("compiled-input-changed")
        save()
    record["status"] = "kernel-replaying"
    save()
    for item in record["modules"]:
        module = item["module"]
        item["kernel_replay"] = kernel_recheck(lean, out, timeout, module=module,
                                               log_name=module + ".kernel.log")
        if item["kernel_replay"]["status"] != "pass" or not stable():
            return fail("kernel-replay-failed-or-input-changed")
        save()
    if selection is not None:
        record["status"] = "inventorying"
        save()
        record["inventory"] = execute(lean, ["SniperDeclarationInventory.lean"],
                                      out, "inventory.log", timeout)
        if record["inventory"]["status"] != "pass" or not stable():
            return fail("inventory-failed-or-input-changed")
        try:
            with (out / "inventory.log").open("rb") as stream:
                record["inventory_page"] = parse_inventory(
                    stream.read(MAX_LOG + 1), selection["offset"], selection["limit"])
        except (ValueError, OSError) as exc:
            return fail("inventory-unparsed", exc)
        record["status"] = "inventoried-not-statement-checked"
        save()
        return 0
    record["status"] = "auditing"
    save()
    record["audit"] = execute(lean, ["SniperBundleAudit.lean"], out, "audit.log", timeout)
    if record["audit"]["status"] != "pass" or not stable():
        return fail("audit-failed-or-input-changed")
    try:
        record["results"] = parse_audit((out / "audit.log").read_bytes(),
                                        declarations, set(allowed), first_line=3)
    except ValueError as exc:
        return fail("audit-unparsed", exc)
    outside = any(item["outside_allowlist"] for item in record["results"])
    if statements is not None:
        record["status"] = "statement-checking"
        save()
        record["statement_check"] = execute(lean, ["SniperStatementCheck.lean"], out,
                                             "statement-check.log", timeout)
        if record["statement_check"]["status"] != "pass" or not stable():
            return fail("statement-check-failed-or-input-changed")
        try:
            log = (out / "statement-check.log").read_bytes()
            check_markers(log, locations)
            record["statement_dependencies"] = parse_dependency_markers(log, locations)
        except ValueError as exc:
            return fail("statement-check-unparsed", exc)
        record["matched_declarations"] = list(statements)
    scope_status = ("subset-statements-match" if mixed else "statements-match"
                    if statements is not None else "audited")
    record["status"] = scope_status + (
        "-outside-allowlist" if outside else "-within-allowlist")
    save()
    return 2 if outside else 0


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="command", required=True)
    p = sub.add_parser("prepare")
    p.add_argument("--root", type=Path, default=Path.cwd())
    p.add_argument("--request", type=Path, required=True)
    p.add_argument("--out", type=Path, required=True)
    p.add_argument("--fetch-missing", action="store_true")
    p = sub.add_parser("prepare-chunks")
    p.add_argument("--request", type=Path, required=True)
    p.add_argument("--out", type=Path, required=True)
    p.add_argument("pages", nargs="+", type=Path)
    p = sub.add_parser("run")
    p.add_argument("--prepared", type=Path, required=True)
    p.add_argument("--out", type=Path, required=True)
    p.add_argument("--lean", default="lean")
    p.add_argument("--expect-version", default=DEFAULT_VERSION)
    p.add_argument("--timeout", type=int, default=120)
    a = parser.parse_args()
    try:
        if a.command == "prepare":
            print(json.dumps(prepare(a.root, a.request, a.out, fetch_missing=a.fetch_missing), indent=2))
            return 0
        if a.command == "prepare-chunks":
            print(json.dumps(prepare_chunks(a.request, a.pages, a.out), indent=2))
            return 0
        code = run(a.prepared, a.out, lean=a.lean, expect_version=a.expect_version, timeout=a.timeout)
        report = json.loads((a.out / "manifest.json").read_text(encoding="utf-8"))
        print(json.dumps({"status": report["status"], "modules": [
            {"module": m["module"], "compile": m["compile"], "kernel_replay": m["kernel_replay"],
             **({"source_transport": m["source_transport"]} if "source_transport" in m else {})}
            for m in report["modules"]], "results": report["results"],
            "declaration_modules": report["declaration_modules"],
            "statement_scope": report.get("statement_scope"),
            "statement_declarations": report.get("statement_declarations"),
            "named_only_declarations": report.get("named_only_declarations"),
            "matched_declarations": report.get("matched_declarations"),
            "audit": report.get("audit"), "statement_check": report.get("statement_check"),
            **({key: report[key] for key in ("inventory_request", "inventory", "inventory_page")}
               if "inventory_request" in report else {}),
            "error": report.get("error")}, indent=2))
        return code
    except (ValueError, OSError, subprocess.SubprocessError) as exc:
        parser.error(str(exc))


if __name__ == "__main__":
    raise SystemExit(main())
