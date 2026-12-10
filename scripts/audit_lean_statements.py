#!/usr/bin/env python3
"""Opt-in exact statement checks for pinned, standalone Lean theorems."""
import argparse
import json
import re
from pathlib import Path
import subprocess

from audit_lean_axioms import (NAME, SHA, DEFAULT_VERSION, MODULE, audit, blob_sha,
                              checkpoint, compiled_hashes, execute, sha256)

MAX_JSON_BYTES = 65536
MAX_UNIVERSES = 16
UNIVERSE_NAME = re.compile(r"[A-Za-z][A-Za-z0-9_']*")
CHECK_FILE = "SniperStatementCheck.lean"
MARKER = "SNIPER_STATEMENT_OK "
DEPENDENCY_MARKER = "SNIPER_STATEMENT_DEPS "
DEPENDENCY_LIMIT = 256
TEMPLATE = '''import Lean
import SniperAuditSource

open Lean Elab Command Term Meta
set_option Elab.async false
set_option debug.skipKernelTC false

private def localConstant (env : Environment) (name : Name) : Bool :=
  match env.getModuleIdxFor? name with
  | some idx => env.header.moduleNames[idx]! == `SniperAuditSource
  | none => false

private def dependencyKind : ConstantInfo → String
  | .axiomInfo _ => "axiom"
  | .defnInfo _ => "definition"
  | .thmInfo _ => "theorem"
  | .opaqueInfo _ => "opaque"
  | .quotInfo _ => "quotient"
  | .inductInfo _ => "inductive"
  | .ctorInfo _ => "constructor"
  | .recInfo _ => "recursor"

-- Statement-scope diagnostic, not a proof-body or imported-library audit.
private def localEdges (env : Environment) (info : ConstantInfo) : Array Name :=
  let body := match info with
    | .inductInfo i => i.ctors.toArray
    | _ => (info.value?).map Expr.getUsedConstants |>.getD #[]
  (info.type.getUsedConstants ++ body).filter (localConstant env)

private def dependencyInventory (env : Environment) (ty : Expr) : Json := Id.run do
  let direct := ty.getUsedConstants.filter (localConstant env)
  let mut pending := direct
  let mut seen : NameSet := {}
  let mut nodes : Array (String × Json) := #[]
  while !pending.isEmpty && nodes.size < 256 do
    let name := pending.back!
    pending := pending.pop
    if seen.contains name then continue
    seen := seen.insert name
    match env.find? name with
    | none => nodes := nodes.push (name.toString, Json.mkObj [("kind", toJson "missing"), ("local_edges", toJson (#[] : Array String))])
    | some info =>
      let edges := localEdges env info
      pending := pending ++ edges
      let edgeNames := (edges.map Name.toString).qsort (· < ·)
      nodes := nodes.push (name.toString, Json.mkObj [("kind", toJson (dependencyKind info)), ("local_edges", toJson edgeNames.toList.eraseDups)])
  let frontier := (pending.filter (fun n => !seen.contains n)).map Name.toString
  return Json.mkObj [("frontier", toJson ((frontier.qsort (· < ·)).toList.eraseDups)),
    ("direct", toJson ((direct.map Name.toString).qsort (· < ·)).toList.eraseDups),
    ("nodes", Json.mkObj (nodes.qsort (fun a b => a.1 < b.1)).toList)]

private def checkStatement (name : Name) (levels : List Name) (expected : Syntax) : CommandElabM Unit := do
  let env ← getEnv
  let some (.thmInfo info) := env.find? name | throwError "not an exact theorem declaration: {name}"
  let some idx := env.getModuleIdxFor? name | throwError "theorem has no imported module: {name}"
  unless env.header.moduleNames[idx]! == `SniperAuditSource do
    throwError "theorem is not from SniperAuditSource: {name}"
  unless info.levelParams.length == levels.length do
    throwError "universe parameter count differs: {name} (source: {info.levelParams}, requested: {levels})"
  unless levels.eraseDups.length == levels.length do
    throwError "duplicate reviewer universe parameters"
  let reviewer ← liftTermElabM do
    let ty ← elabType expected
    synthesizeSyntheticMVarsNoPostponing
    let ty ← instantiateMVars ty
    if ty.hasMVar || ty.hasFVar || ty.hasLooseBVars || ty.hasSorry then
      throwError "expected statement must be closed and sorry-free"
    let used := (collectLevelParams {} ty).params
    unless used.all (fun u => levels.contains u) do
      throwError "expected statement has undeclared universe parameters"
    -- The entire proof is the exact constant, with fresh symbolic universe
    -- parameters in declaration order. No specialization or proof elaboration.
    let witness := name ++ `sniperStatementWitness
    Lean.addDecl (.thmDecl {name := witness, levelParams := levels, type := ty, value := mkConst name (levels.map Level.param)})
    return dependencyInventory env ty
  logInfo m!"SNIPER_STATEMENT_DEPS {(Json.mkObj [(\"declaration\", toJson name.toString), (\"source\", dependencyInventory env info.type), (\"reviewer\", reviewer)]).compress}"
  logInfo m!"SNIPER_STATEMENT_OK {name}"

elab "#sniper_statement " id:ident " : " expected:term : command =>
  checkStatement id.getId [] expected

elab "#sniper_statement_poly " id:ident " (" us:ident+ ")" " : " expected:term : command =>
  checkStatement id.getId (us.toList.map (·.getId)) expected

'''


def unique_object(pairs):
    obj = {}
    for key, value in pairs:
        if key in obj:
            raise ValueError("duplicate statement key: " + key)
        obj[key] = value
    return obj


def parse_statements(raw):
    """One independently supplied Lean proposition per exact theorem name."""
    if len(raw) > MAX_JSON_BYTES:
        raise ValueError("statement JSON exceeds 64 KiB")
    statements = json.loads(raw.decode("utf-8"), object_pairs_hook=unique_object)
    if not isinstance(statements, dict) or not 1 <= len(statements) <= 16:
        raise ValueError("expected a JSON object with 1-16 theorem/type pairs")
    for name, value in statements.items():
        if not NAME.fullmatch(name):
            raise ValueError("invalid theorem name: " + name)
        if isinstance(value, dict):
            if set(value) != {"universes", "proposition"}:
                raise ValueError("statement object needs exactly universes and proposition: " + name)
            levels = value["universes"]
            if (not isinstance(levels, list) or not 0 <= len(levels) <= MAX_UNIVERSES or
                    not all(isinstance(u, str) and UNIVERSE_NAME.fullmatch(u) for u in levels) or
                    len(set(levels)) != len(levels)):
                raise ValueError("use 0-16 distinct simple universe names: " + name)
        _, ty = statement_parts(value)
        if not isinstance(ty, str) or not ty.strip() or "\0" in ty:
            raise ValueError("invalid Lean proposition: " + name)
    return statements


def statement_parts(value):
    """Legacy string and an explicit empty level list both denote zero parameters."""
    return (value["universes"], value["proposition"]) if isinstance(value, dict) else ([], value)


def generate(statements, *, module=MODULE, local_modules=None, declaration_modules=None):
    """Generate an exact theorem check for a standalone or pinned bundle target."""
    local_modules = [module] if local_modules is None else list(local_modules)
    if (module not in local_modules or len(set(local_modules)) != len(local_modules)
            or not all(re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*", m) for m in local_modules)):
        raise ValueError("invalid flat Lean module names")
    source = TEMPLATE.replace("import SniperAuditSource\n", f"import {module}\n")
    local_test = " || ".join(f"env.header.moduleNames[idx]! == `{m}" for m in local_modules)
    source = source.replace("| some idx => env.header.moduleNames[idx]! == `SniperAuditSource",
                            "| some idx => " + local_test)
    if declaration_modules is None:
        source = source.replace("unless env.header.moduleNames[idx]! == `SniperAuditSource do",
                                f"unless env.header.moduleNames[idx]! == `{module} do")
        source = source.replace("theorem is not from SniperAuditSource:", f"theorem is not from {module}:")
    else:
        if (not isinstance(declaration_modules, dict) or set(declaration_modules) != set(statements)
                or not all(isinstance(m, str) and m in local_modules for m in declaration_modules.values())):
            raise ValueError("invalid strict declaration module map")
        # Carry the exact declared origin into each command, rather than allowing
        # any theorem in the imported environment or merely any local module.
        source = source.replace("checkStatement (name : Name) (levels",
                                "checkStatement (name : Name) (origin : Name) (levels")
        source = source.replace("unless env.header.moduleNames[idx]! == `SniperAuditSource do",
                                "unless env.header.moduleNames[idx]! == origin do")
        source = source.replace("theorem is not from SniperAuditSource:",
                                "theorem is not from requested module {origin}:")
        source = source.replace('id:ident " : " expected:term',
                                'id:ident " from " origin:ident " : " expected:term')
        source = source.replace('id:ident " (" us:ident+',
                                'id:ident " from " origin:ident " (" us:ident+')
        source = source.replace("checkStatement id.getId ", "checkStatement id.getId origin.getId ")
    locations = {}
    for name, value in statements.items():
        levels, ty = statement_parts(value)
        if levels:
            # Isolate each declaration's reviewer names from all other statements.
            source += "section\nuniverse " + " ".join(levels) + "\n"
        locations[source.count("\n") + 1] = MARKER + name
        target = name if declaration_modules is None else f"{name} from {declaration_modules[name]}"
        if levels:
            source += f"#sniper_statement_poly {target} ({' '.join(levels)}) : (\n"
        else:
            source += f"#sniper_statement {target} : (\n"
        source += "\n".join("  " + line for line in ty.splitlines()) + "\n)\n"
        if levels:
            source += "end\n"
        source += "\n"
    return source.encode("utf-8"), locations


def check_markers(raw, locations):
    observed = {}
    for line in raw.splitlines():
        msg = json.loads(line)
        if not isinstance(msg, dict) or msg.get("severity") == "error":
            raise ValueError("unexpected or erroneous statement diagnostic")
        data = msg.get("data")
        if isinstance(data, str) and data.startswith(MARKER):
            pos = msg.get("pos")
            if msg.get("severity") != "information" or not isinstance(pos, dict) or type(pos.get("line")) is not int:
                raise ValueError("invalid statement marker position")
            n = pos["line"]
            if n in observed or locations.get(n) != data:
                raise ValueError("unexpected or duplicate statement marker")
            observed[n] = data
    if observed != locations:
        raise ValueError("missing statement markers")


def validate_inventory(graph):
    """Validate a bounded source-local expression graph, including unfinished frontier."""
    kinds = {"axiom", "definition", "theorem", "opaque", "quotient",
             "inductive", "constructor", "recursor", "missing"}

    def names(value):
        if (not isinstance(value, list) or not all(isinstance(n, str) and n for n in value)
                or len(set(value)) != len(value)):
            raise ValueError("invalid statement dependency names")
        return set(value)

    if not isinstance(graph, dict) or set(graph) != {"direct", "nodes", "frontier"}:
        raise ValueError("invalid statement dependency graph")
    nodes = graph["nodes"]
    if not isinstance(nodes, dict) or len(nodes) > DEPENDENCY_LIMIT or not all(nodes):
        raise ValueError("invalid statement dependency nodes")
    direct, frontier = names(graph["direct"]), names(graph["frontier"])
    known = set(nodes) | frontier
    if set(nodes) & frontier or not direct <= known or (frontier and len(nodes) != DEPENDENCY_LIMIT):
        raise ValueError("inconsistent statement dependency frontier")
    edges = {}
    for name, node in nodes.items():
        if (not isinstance(node, dict) or set(node) != {"kind", "local_edges"}
                or not isinstance(node["kind"], str) or node["kind"] not in kinds):
            raise ValueError("invalid statement dependency node")
        edges[name] = names(node["local_edges"])
        if not edges[name] <= known:
            raise ValueError("missing statement dependency edge")
    # Reject disconnected nodes/frontier, while allowing recursive references.
    pending, reached = list(direct), set()
    while pending:
        name = pending.pop()
        if name not in reached:
            reached.add(name)
            pending.extend(edges.get(name, ()))
    if reached != known:
        raise ValueError("unreachable statement dependency node")


def parse_dependency_markers(raw, locations):
    observed = {}
    for line in raw.splitlines():
        msg = json.loads(line)
        if not isinstance(msg, dict) or msg.get("severity") == "error":
            raise ValueError("unexpected or erroneous dependency diagnostic")
        data = msg.get("data")
        if not isinstance(data, str) or not data.startswith(DEPENDENCY_MARKER):
            continue
        pos = msg.get("pos")
        if msg.get("severity") != "information" or not isinstance(pos, dict) or type(pos.get("line")) is not int:
            raise ValueError("invalid dependency marker position")
        n = pos["line"]
        dep = json.loads(data[len(DEPENDENCY_MARKER):], object_pairs_hook=unique_object)
        if (not isinstance(dep, dict) or set(dep) != {"declaration", "source", "reviewer"}
                or n in observed or not isinstance(dep["declaration"], str)
                or locations.get(n) != MARKER + dep["declaration"]):
            raise ValueError("unexpected or duplicate dependency marker")
        validate_inventory(dep["source"])
        validate_inventory(dep["reviewer"])
        observed[n] = dep
    if set(observed) != set(locations):
        raise ValueError("missing statement dependency markers")
    return {entry["declaration"]: {k: entry[k] for k in ("source", "reviewer")}
            for entry in observed.values()}


def statement_audit_scope(statements, named_declarations=None):
    """Default: exact coverage. Explicit mixed scope: strict proper subset."""
    if named_declarations is None:
        return list(statements)
    if (not isinstance(named_declarations, (list, tuple))
            or not 1 <= len(named_declarations) <= 16
            or not all(isinstance(n, str) and NAME.fullmatch(n) for n in named_declarations)
            or len(set(named_declarations)) != len(named_declarations)
            or not set(statements) < set(named_declarations)):
        raise ValueError("mixed statement audit requires a nonempty proper subset of distinct named declarations")
    return list(named_declarations)


def strict_audit(source, raw, out, *, expected_blob, lean="lean", expect_version=DEFAULT_VERSION,
                 timeout=120, revision=None, source_label=None, allow=(), named_declarations=None):
    statements = parse_statements(raw)
    declarations = statement_audit_scope(statements, named_declarations)
    mixed = named_declarations is not None
    if not SHA.fullmatch(expected_blob):
        raise ValueError("strict audit requires an exact lowercase Git blob SHA")
    data = source.read_bytes()
    if blob_sha(data) != expected_blob:
        raise ValueError("source Git blob hash mismatch")
    lean = str(Path(lean).resolve()) if "/" in lean else lean
    out = out.resolve()
    out.mkdir(parents=True, exist_ok=False)
    input_path = out / "expected-statements.json"
    input_path.write_bytes(raw)
    proof_dir = out / "named-audit"
    record = {"schema": "sniper-lean-statement-audit-v1", "source": source_label or str(source),
              "source_blob": expected_blob, "source_sha256": sha256(data), "claimed_revision": revision,
              "expected_statements_sha256": sha256(raw), "declarations": declarations,
              "universe_parameters": {name: statement_parts(value)[0] for name, value in statements.items()},
              "status": "named-auditing", "named_audit": "named-audit/manifest.json",
              "statement_check": None}
    if mixed:
        record.update(statement_scope="proper-subset", statement_declarations=list(statements),
                      named_only_declarations=[n for n in declarations if n not in statements])
    checkpoint(out, record)
    code = audit(source, declarations, proof_dir, expected_blob=expected_blob, lean=lean,
                 expect_version=expect_version, timeout=timeout, revision=revision,
                 source_label=source_label, allow=allow, kernel_replay=True)
    audit_manifest = (proof_dir / "manifest.json").read_bytes()
    manifest = json.loads(audit_manifest)
    record.update(named_audit_exit=code, named_audit_sha256=sha256(audit_manifest),
                  lean_version=manifest.get("lean_version"))
    if code not in (0, 2) or (manifest.get("kernel_replay") or {}).get("status") != "pass" or manifest.get("status") != (
            "audited-within-allowlist" if code == 0 else "audited-outside-allowlist"):
        record["status"] = "named-audit-failed"
        checkpoint(out, record)
        return 1
    check_source, locations = generate(statements)
    check_path = proof_dir / CHECK_FILE
    check_path.write_bytes(check_source)
    record.update(status="statement-checking", statement_source="named-audit/" + CHECK_FILE,
                  statement_source_sha256=sha256(check_source))
    checkpoint(out, record)
    # The named audit already checked the exact source's compiled module with
    # leanchecker.  Require those same bytes throughout the statement check.
    def unchanged():
        try:
            return (input_path.read_bytes() == raw and check_path.read_bytes() == check_source and
                    (proof_dir / "manifest.json").read_bytes() == audit_manifest and
                    (proof_dir / (MODULE + ".lean")).read_bytes() == data and
                    compiled_hashes(proof_dir) == manifest["olean_parts_sha256"] and
                    sha256((proof_dir / "SniperAxiomAudit.lean").read_bytes()) == manifest["audit_sha256"] and
                    all(sha256((proof_dir / manifest[phase]["log"]).read_bytes()) == manifest[phase]["log_sha256"]
                        for phase in ("compile", "kernel_replay", "audit")) and
                    manifest["source_blob"] == expected_blob and manifest["declarations"] == declarations)
        except (OSError, ValueError, KeyError):
            return False
    if not unchanged():
        record["status"] = "statement-input-changed"
        checkpoint(out, record)
        return 1
    result = execute(lean, [CHECK_FILE], proof_dir, "statement-check.log", timeout)
    record["statement_check"] = result
    if result["status"] != "pass" or not unchanged():
        record["status"] = "statement-check-failed-or-input-changed"
        checkpoint(out, record)
        return 1
    try:
        raw_log = (proof_dir / "statement-check.log").read_bytes()
        check_markers(raw_log, locations)
        dependencies = parse_dependency_markers(raw_log, locations)
    except (ValueError, UnicodeError) as exc:
        record.update(status="statement-check-unparsed", error=str(exc))
        checkpoint(out, record)
        return 1
    status = ("subset-statements-match" if mixed else "statements-match") + (
        "-within-allowlist" if code == 0 else "-outside-allowlist")
    record.update(status=status, matched_declarations=list(statements), statement_dependencies=dependencies)
    checkpoint(out, record)
    return code


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("source", type=Path)
    p.add_argument("--statements", type=Path, required=True, help="trusted reviewer JSON mapping theorem names to closed Lean proposition terms")
    p.add_argument("--named-declaration", action="append", default=None,
                   help="explicit mixed scope: repeat for ALL named declarations, including the strict proper subset")
    p.add_argument("--expected-blob", required=True)
    p.add_argument("--revision")
    p.add_argument("--source-label")
    p.add_argument("--allow-axiom", action="append", default=[])
    p.add_argument("--lean", default="lean")
    p.add_argument("--expect-version", default=DEFAULT_VERSION)
    p.add_argument("--timeout", type=int, default=120)
    p.add_argument("--out", type=Path, required=True)
    a = p.parse_args()
    try:
        with a.statements.open("rb") as stream:
            raw = stream.read(MAX_JSON_BYTES + 1)
        return strict_audit(a.source, raw, a.out, expected_blob=a.expected_blob, lean=a.lean,
                            expect_version=a.expect_version, timeout=a.timeout, revision=a.revision,
                            source_label=a.source_label, allow=a.allow_axiom,
                            named_declarations=a.named_declaration)
    except (ValueError, OSError, subprocess.SubprocessError) as exc:
        p.error(str(exc))


if __name__ == "__main__":
    raise SystemExit(main())
