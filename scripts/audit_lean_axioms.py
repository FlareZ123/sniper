#!/usr/bin/env python3
"""Compile an exact standalone Lean source and audit named exported declarations."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import time

from lean_missing_name_hints import (MAX_AUDIT_LOG, MAX_NAMED_DECLARATIONS,
                                     hint_program, parse_hints, unresolved_names)

NAME = re.compile(r"[A-Za-z_][A-Za-z0-9_']*(?:\.(?:[A-Za-z_][A-Za-z0-9_']*|[0-9]+))*")
SHA = re.compile(r"[0-9a-f]{40}")
MODULE = "SniperAuditSource"
DEFAULT_VERSION = "4.36.0-rc2"


def sha256(data):
    return hashlib.sha256(data).hexdigest()


def blob_sha(data):
    return hashlib.sha1(f"blob {len(data)}\0".encode("ascii") + data).hexdigest()


def checkpoint(out, record):
    temp = out / "manifest.tmp"
    temp.write_text(json.dumps(record, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    temp.replace(out / "manifest.json")


def execute(lean, arguments, out, log_name, timeout):
    # Deliberately do not inherit an external module search path.
    env = dict(os.environ, LEAN_PATH=str(out))
    log = out / log_name
    start = time.monotonic()
    result = {"log": log_name, "status": "running"}
    try:
        with log.open("wb") as stream:
            proc = subprocess.run([lean, "--json", "--error=hasSorry", *arguments], cwd=out,
                                  env=env, stdout=stream, stderr=subprocess.STDOUT, timeout=timeout)
        result.update(status="pass" if proc.returncode == 0 else "fail", exit_code=proc.returncode)
    except subprocess.TimeoutExpired:
        result["status"] = "timeout"
    except OSError as exc:
        result.update(status="error", error=str(exc))
    result["seconds"] = round(time.monotonic() - start, 3)
    if log.exists():
        result["log_sha256"] = sha256(log.read_bytes())
    return result


def compiled_hashes(out, module=MODULE):
    """Include split private/server OLean parts, not just the public file."""
    files = sorted(out.glob(module + ".olean*"))
    if not any(p.name == module + ".olean" for p in files):
        raise ValueError("missing compiled OLean")
    if any(p.is_symlink() or not p.is_file() for p in files):
        raise ValueError("non-ordinary compiled OLean part")
    return {p.name: sha256(p.read_bytes()) for p in files}


def kernel_recheck(lean, out, timeout, *, module=MODULE, log_name="kernel.log"):
    """Replay this module into the standard kernel with its imports trusted."""
    log = out / log_name
    result = {"status": "running", "log": log.name, "scope": "module-with-trusted-imports"}
    start = time.monotonic()
    try:
        exe = shutil.which(lean)
        if exe is None:
            raise OSError("Lean executable unavailable")
        bindir = Path(exe).resolve().parent
        checker = bindir / "leanchecker"
        if not checker.is_file():
            raise OSError("leanchecker missing beside Lean; select the official distribution binary")
        result.update(checker=str(checker), checker_sha256=sha256(checker.read_bytes()),
                      arguments=["--verbose", module])
        env = dict(os.environ, LEAN_PATH=str(out), PATH=str(bindir) + os.pathsep + os.environ.get("PATH", ""))
        with log.open("wb") as stream:
            proc = subprocess.run([str(checker), "--verbose", module], cwd=out, env=env,
                                  stdout=stream, stderr=subprocess.STDOUT, timeout=timeout)
        # Fail closed if no exact target replay is reported, even on exit zero.
        expected = ("replaying " + module).encode()
        status = "pass" if proc.returncode == 0 and expected in log.read_bytes().splitlines() else "fail"
        result.update(status=status, exit_code=proc.returncode)
    except subprocess.TimeoutExpired:
        result["status"] = "timeout"
    except OSError as exc:
        result.update(status="error", error=str(exc))
    result["seconds"] = round(time.monotonic() - start, 3)
    if log.exists():
        result["log_sha256"] = sha256(log.read_bytes())
    return result


def inputs_match(out, copy, data, audit_source, record):
    try:
        return (copy.read_bytes() == data and
                sha256(audit_source.read_bytes()) == record["audit_sha256"] and
                compiled_hashes(out) == record["olean_parts_sha256"])
    except (OSError, ValueError):
        return False


def parse_audit(raw, names, allowed, *, first_line=2):
    """Require the standard Lean JSON information at each generated command line."""
    info = {}
    for line in raw.splitlines():
        try:
            msg = json.loads(line)
        except (ValueError, UnicodeError) as exc:
            raise ValueError("non-JSON audit diagnostic") from exc
        if not isinstance(msg, dict):
            raise ValueError("unexpected audit diagnostic")
        if msg.get("severity") == "error":
            raise ValueError("Lean reported an audit error")
        if msg.get("severity") == "information":
            pos = msg.get("pos")
            if not isinstance(pos, dict) or type(pos.get("line")) is not int or not isinstance(msg.get("data"), str):
                raise ValueError("unexpected information diagnostic")
            info.setdefault(pos["line"], []).append(msg["data"])
    entries = []
    for index, name in enumerate(names):
        check, axioms = info.get(first_line + 2*index, []), info.get(first_line + 1 + 2*index, [])
        if len(check) != 1 or len(axioms) != 1:
            raise ValueError("missing or ambiguous diagnostics for " + name)
        prefix = f"'{name}' depends on axioms: ["
        message = axioms[0]
        if message == f"'{name}' does not depend on any axioms":
            deps = []
        elif message.startswith(prefix) and message.endswith("]"):
            deps = [x.strip() for x in message[len(prefix):-1].split(",")]
            if not all(NAME.fullmatch(x) for x in deps) or len(set(deps)) != len(deps):
                raise ValueError("unrecognized axiom list for " + name)
        else:
            raise ValueError("unrecognized axiom diagnostic for " + name)
        outside = sorted(set(deps) - allowed)
        entries.append({"declaration": name, "type_diagnostic": check[0], "axioms": deps,
                        "outside_allowlist": outside})
    return entries


def add_name_hints(lean, out, timeout, record, unchanged):
    """Best-effort suffix navigation on the already compiled unchanged module."""
    if record["audit"].get("status") != "fail" or not unchanged():
        return
    try:
        with (out / "audit.log").open("rb") as stream:
            raw = stream.read(MAX_AUDIT_LOG + 1)
        missing = unresolved_names(raw, record["declarations"])
        if not missing:
            return
        hints = record["name_hints"] = {"status": "unavailable", "requested": missing}
        program = hint_program(missing)
        generated = out / "SniperNameHints.lean"
        generated.write_bytes(program)
        hints["program_sha256"] = sha256(program)
        hints["phase"] = execute(lean, [generated.name], out, "name-hints.log", min(timeout, 20))
        if (hints["phase"]["status"] != "pass" or not unchanged()
                or generated.read_bytes() != program):
            return
        with (out / "audit.log").open("rb") as stream:
            if stream.read(MAX_AUDIT_LOG + 1) != raw:
                return
        with (out / "name-hints.log").open("rb") as stream:
            rows = parse_hints(stream.read(MAX_AUDIT_LOG + 1), missing)
        hints.update(status="navigation-only", rows=rows)
    except (OSError, ValueError, UnicodeError) as exc:
        # Keep the original failed audit authoritative even when hints fail.
        if "name_hints" in record:
            record["name_hints"]["error"] = str(exc)[:240]


def audit(source, names, out, *, lean="lean", expect_version=DEFAULT_VERSION, timeout=120,
          expected_blob=None, revision=None, source_label=None, allow=(), kernel_replay=False):
    names, allow = list(names), list(allow)
    if not 1 <= len(names) <= MAX_NAMED_DECLARATIONS or len(set(names)) != len(names) or not all(NAME.fullmatch(n) for n in names):
        raise ValueError("select 1-32 distinct simple qualified declaration names")
    if not all(NAME.fullmatch(n) for n in allow):
        raise ValueError("allowlist requires exact simple qualified axiom names")
    if timeout <= 0 or source.suffix != ".lean":
        raise ValueError("positive timeout and a .lean source required")
    if any(v is not None and not SHA.fullmatch(v) for v in (revision, expected_blob)):
        raise ValueError("revision and expected blob must be full lowercase Git SHA-1s")
    data = source.read_bytes()
    data.decode("utf-8")
    if b"\0" in data or data.startswith(b"version https://git-lfs.github.com/spec/v1\n"):
        raise ValueError("not an ordinary UTF-8 Lean source")
    actual = blob_sha(data)
    if expected_blob is not None and expected_blob != actual:
        raise ValueError("source Git blob hash mismatch")
    lean = str(Path(lean).resolve()) if "/" in lean else lean
    version = subprocess.check_output([lean, "--version"], text=True, timeout=15).strip()
    if f"(version {expect_version}," not in version:
        raise ValueError("unexpected Lean version: " + version)
    out = out.resolve()
    out.mkdir(parents=True, exist_ok=False)
    copy = out / (MODULE + ".lean")
    copy.write_bytes(data)
    audit_source = out / "SniperAxiomAudit.lean"
    audit_source.write_text("import " + MODULE + "\n" + "".join(
        f"#check @{name}\n#print axioms {name}\n" for name in names), encoding="utf-8")
    record = {"schema": 1, "source": source_label or str(source), "source_blob": actual,
              "source_sha256": sha256(data), "claimed_revision": revision, "lean_version": version,
              "module": MODULE, "audit_sha256": sha256(audit_source.read_bytes()), "declarations": names,
              "allowed_axioms": sorted(set(allow)), "timeout_seconds_per_phase": timeout,
              "status": "compiling", "compile": None, "audit": None, "results": [],
              "kernel_replay": {"status": "not-run"} if kernel_replay else None}
    checkpoint(out, record)
    record["compile"] = execute(lean, ["-o", MODULE + ".olean", copy.name], out, "compile.log", timeout)
    if record["compile"]["status"] != "pass" or copy.read_bytes() != data:
        record["status"] = "compile-failed-or-source-changed"
        checkpoint(out, record)
        return 1
    try:
        record["olean_parts_sha256"] = compiled_hashes(out)
    except (OSError, ValueError) as exc:
        record.update(status="compile-failed-or-source-changed", error=str(exc))
        checkpoint(out, record)
        return 1
    record["olean_sha256"] = record["olean_parts_sha256"][MODULE + ".olean"]
    if kernel_replay:
        record.update(status="kernel-replaying", kernel_replay={"status": "running"})
        checkpoint(out, record)
        record["kernel_replay"] = kernel_recheck(lean, out, timeout)
        if record["kernel_replay"]["status"] != "pass" or not inputs_match(out, copy, data, audit_source, record):
            record["status"] = "kernel-replay-failed-or-input-changed"
            checkpoint(out, record)
            return 1
    record["status"] = "auditing"
    checkpoint(out, record)
    record["audit"] = execute(lean, [audit_source.name], out, "audit.log", timeout)
    if record["audit"]["status"] != "pass" or not inputs_match(out, copy, data, audit_source, record):
        record["status"] = "audit-failed-or-input-changed"
        checkpoint(out, record)
        add_name_hints(lean, out, timeout, record,
                       lambda: inputs_match(out, copy, data, audit_source, record))
        if "name_hints" in record:
            checkpoint(out, record)
        return 1
    try:
        record["results"] = parse_audit((out / "audit.log").read_bytes(), names, set(allow))
    except ValueError as exc:
        record.update(status="unparsed", error=str(exc))
        checkpoint(out, record)
        return 1
    outside = any(r["outside_allowlist"] for r in record["results"])
    record["status"] = "audited-outside-allowlist" if outside else "audited-within-allowlist"
    checkpoint(out, record)
    return 2 if outside else 0


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("source", type=Path, help="trusted standalone source, compiled under a fixed module name")
    p.add_argument("--theorem", action="append", required=True, help="exact exported declaration (repeatable)")
    p.add_argument("--allow-axiom", action="append", default=[], help="exact allowed name; default empty")
    p.add_argument("--expected-blob", help="full expected Git blob SHA-1, verified before compilation")
    p.add_argument("--revision", help="optional claimed source revision (not verified by this tool)")
    p.add_argument("--source-label", help="optional repository-relative source path for manifest")
    p.add_argument("--kernel-replay", action="store_true", help="recheck compiled module with bundled leanchecker before axiom audit")
    p.add_argument("--lean", default="lean")
    p.add_argument("--expect-version", default=DEFAULT_VERSION)
    p.add_argument("--timeout", type=int, default=120)
    p.add_argument("--out", type=Path, required=True, help="new output directory")
    a = p.parse_args()
    try:
        return audit(a.source, a.theorem, a.out, lean=a.lean, expect_version=a.expect_version,
                     timeout=a.timeout, expected_blob=a.expected_blob, revision=a.revision,
                     source_label=a.source_label, allow=a.allow_axiom, kernel_replay=a.kernel_replay)
    except (ValueError, OSError, subprocess.SubprocessError) as exc:
        p.error(str(exc))


if __name__ == "__main__":
    raise SystemExit(main())
