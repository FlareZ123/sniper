#!/usr/bin/env python3
"""Opt-in exact statement checks for pinned, standalone Lean theorems."""
import argparse
import json
from pathlib import Path
import subprocess

from audit_lean_axioms import (NAME, SHA, DEFAULT_VERSION, MODULE, audit, blob_sha,
                              checkpoint, compiled_hashes, execute, sha256)

MAX_JSON_BYTES = 65536
CHECK_FILE = "SniperStatementCheck.lean"
MARKER = "SNIPER_STATEMENT_OK "
TEMPLATE = '''import Lean
import SniperAuditSource

open Lean Elab Command Term Meta
set_option Elab.async false
set_option debug.skipKernelTC false

elab "#sniper_statement " id:ident " : " expected:term : command => do
  let env ← getEnv
  let name := id.getId
  let some (.thmInfo info) := env.find? name | throwError "not an exact theorem declaration: {name}"
  let some idx := env.getModuleIdxFor? name | throwError "theorem has no imported module: {name}"
  unless env.header.moduleNames[idx]! == `SniperAuditSource do
    throwError "theorem is not from SniperAuditSource: {name}"
  unless info.levelParams.isEmpty do
    throwError "universe-polymorphic declarations are not supported: {name}"
  liftTermElabM do
    let ty ← elabType expected
    synthesizeSyntheticMVarsNoPostponing
    let ty ← instantiateMVars ty
    if ty.hasMVar || ty.hasFVar || ty.hasLooseBVars || ty.hasLevelParam || ty.hasSorry then
      throwError "expected statement must be closed, monomorphic and sorry-free"
    -- The kernel checks the exact constant as the entire proof, without term
    -- elaboration, coercions, specialization, or a separately constructed proof.
    let witness := name ++ `sniperStatementWitness
    Lean.addDecl (.thmDecl {name := witness, levelParams := [], type := ty, value := mkConst name})
  logInfo m!"SNIPER_STATEMENT_OK {name}"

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
    for name, ty in statements.items():
        if not NAME.fullmatch(name) or not isinstance(ty, str) or not ty.strip() or "\0" in ty:
            raise ValueError("invalid theorem name or Lean proposition: " + name)
    return statements


def generate(statements):
    source = TEMPLATE
    locations = {}
    for name, ty in statements.items():
        locations[source.count("\n") + 1] = MARKER + name
        source += f"#sniper_statement {name} : (\n"
        source += "\n".join("  " + line for line in ty.splitlines()) + "\n)\n\n"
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


def strict_audit(source, raw, out, *, expected_blob, lean="lean", expect_version=DEFAULT_VERSION,
                 timeout=120, revision=None, source_label=None, allow=()):
    statements = parse_statements(raw)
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
              "expected_statements_sha256": sha256(raw), "declarations": list(statements),
              "status": "named-auditing", "named_audit": "named-audit/manifest.json",
              "statement_check": None}
    checkpoint(out, record)
    code = audit(source, statements, proof_dir, expected_blob=expected_blob, lean=lean,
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
                    manifest["source_blob"] == expected_blob and manifest["declarations"] == list(statements))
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
        check_markers((proof_dir / "statement-check.log").read_bytes(), locations)
    except (ValueError, UnicodeError) as exc:
        record.update(status="statement-check-unparsed", error=str(exc))
        checkpoint(out, record)
        return 1
    record.update(status="statements-match-within-allowlist" if code == 0 else "statements-match-outside-allowlist",
                  matched_declarations=list(statements))
    checkpoint(out, record)
    return code


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("source", type=Path)
    p.add_argument("--statements", type=Path, required=True, help="trusted reviewer JSON mapping theorem names to closed Lean proposition terms")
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
                            source_label=a.source_label, allow=a.allow_axiom)
    except (ValueError, OSError, subprocess.SubprocessError) as exc:
        p.error(str(exc))


if __name__ == "__main__":
    raise SystemExit(main())
