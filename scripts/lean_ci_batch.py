#!/usr/bin/env python3
"""Optional bounded batch of exact-pinned Lean CI audits, including disjoint same-source groups."""
import argparse
import json
from pathlib import Path
import subprocess
import tempfile

from audit_lean_axioms import NAME, SHA, blob_sha, checkpoint, sha256
from audit_lean_statements import parse_statements, unique_object
from lean_ci_audit import compressed_source, prepare, run, verify_prepared_gzip
from replay_lean import SOURCE_PATH

MAX_BYTES = 60 * 1024
SCHEMA = "sniper-lean-audit-batch-v1"
REQUIRED = {"source", "revision", "blob", "declarations"}
OPTIONAL = {"allowed_axioms", "expected_statements", "kernel_replay"}


def name_list(value, required):
    if (not isinstance(value, list) or not (int(required) <= len(value) <= 16)
            or not all(isinstance(n, str) and NAME.fullmatch(n) for n in value)
            or len(set(value)) != len(value)):
        raise ValueError("use distinct qualified names, 1-16 declarations or 0-16 allowed axioms")
    return value


def parse_batch(raw):
    if len(raw) > MAX_BYTES:
        raise ValueError("batch JSON exceeds 60 KiB")
    entries = json.loads(raw.decode("utf-8"), object_pairs_hook=unique_object)
    if not isinstance(entries, list) or not 2 <= len(entries) <= 4:
        raise ValueError("batch requires 2-4 independent pinned requests")
    selected, seen = [], {}
    for entry in entries:
        if not isinstance(entry, dict) or not REQUIRED <= set(entry) <= REQUIRED | OPTIONAL:
            raise ValueError("invalid batch request fields")
        source, revision, blob = (entry[k] for k in ("source", "revision", "blob"))
        if (not isinstance(source, str) or len(source) > 1024 or not (SOURCE_PATH.fullmatch(source) or compressed_source(source))
                or not all(isinstance(s, str) and SHA.fullmatch(s) for s in (revision, blob))):
            raise ValueError("every request needs an exact problem-local .lean, .lean.gz or .lean.gz.b64 path, commit and blob")
        declarations = name_list(entry["declarations"], True)
        # Multiple bounded groups may audit the same exact historical source.
        # Reject inconsistent pins and overlapping names rather than merging
        # scopes or silently repeating checks under another allowlist.
        key = (source, revision)
        if key in seen:
            prior_blob, prior_names = seen[key]
            if prior_blob != blob:
                raise ValueError("same source/revision has conflicting blob pins")
            overlap = prior_names.intersection(declarations)
            if overlap:
                raise ValueError("overlapping declaration groups for same source/revision: "
                                 + ", ".join(sorted(overlap)))
            prior_names.update(declarations)
        else:
            seen[key] = (blob, set(declarations))
        allowed = name_list(entry.get("allowed_axioms", []), False)
        kernel = entry.get("kernel_replay", True)
        if type(kernel) is not bool:
            raise ValueError("kernel_replay must be boolean")
        statements = ""
        if "expected_statements" in entry:
            if not isinstance(entry["expected_statements"], dict):
                raise ValueError("expected_statements must be a JSON object")
            statements = json.dumps(entry["expected_statements"], ensure_ascii=False, allow_nan=False)
            if set(parse_statements(statements.encode("utf-8"))) != set(declarations) or not kernel:
                raise ValueError("strict statement audit requires matching names and kernel replay")
        selected.append(dict(source=source, revision=revision, blob=blob, declarations=declarations,
                             allowed_axioms=allowed, kernel_replay=kernel, statements_json=statements))
    return selected


def prepare_batch(root, out, raw, *, fetch_missing=False):
    selected = parse_batch(raw)
    out = out.resolve()
    if out.exists():
        raise ValueError("prepared output directory already exists")
    # All pins must resolve before publication of a prepared batch. A failed
    # later request cannot leave a seemingly complete prepared directory.
    with tempfile.TemporaryDirectory(prefix=".lean-batch-", dir=out.parent) as tmp:
        stage = Path(tmp) / "prepared"
        stage.mkdir()
        entries = []
        for i, spec in enumerate(selected, 1):
            ident = f"{i:02d}"
            directory = stage / ident
            request = prepare(root, directory, source=spec["source"], expected_blob=spec["blob"],
                              revision=spec["revision"], declarations=",".join(spec["declarations"]),
                              allowed=",".join(spec["allowed_axioms"]),
                              statements_json=spec["statements_json"], fetch_missing=fetch_missing)
            entries.append(dict(id=ident, request=request, kernel_replay=spec["kernel_replay"],
                                request_sha256=sha256((directory / "request.json").read_bytes())))
        (stage / "batch.json").write_bytes(raw)
        manifest = {"schema": SCHEMA, "batch_sha256": sha256(raw), "entries": entries}
        checkpoint(stage, manifest)
        stage.rename(out)
    return manifest


def validate_prepared(prepared):
    raw = (prepared / "batch.json").read_bytes()
    selected = parse_batch(raw)
    manifest = json.loads((prepared / "manifest.json").read_text(encoding="utf-8"))
    entries = manifest.get("entries")
    if (manifest.get("schema") != SCHEMA or manifest.get("batch_sha256") != sha256(raw)
            or not isinstance(entries, list) or len(entries) != len(selected)):
        raise ValueError("prepared batch manifest mismatch")
    for i, (entry, spec) in enumerate(zip(entries, selected), 1):
        ident = f"{i:02d}"
        expected = {k: spec[k] for k in ("source", "revision", "blob", "declarations", "allowed_axioms")}
        if spec["statements_json"]:
            expected["expected_statements_sha256"] = sha256(spec["statements_json"].encode("utf-8"))
        recorded = entry.get("request")
        if not isinstance(recorded, dict):
            raise ValueError("invalid prepared request: " + ident)
        if compressed_source(spec["source"]):
            # The archive pin is still the literal request blob. Only the
            # derived transport metadata is additional; validate_entry
            # independently checks it against the original archive and text.
            expected["source_transport"] = recorded.get("source_transport")
        if (entry.get("id") != ident or recorded != expected
                or entry.get("kernel_replay") is not spec["kernel_replay"]):
            raise ValueError("prepared request metadata mismatch: " + ident)
        validate_entry(prepared, entry)
    return manifest


def validate_entry(prepared, entry):
    directory = prepared / entry["id"]
    raw = (directory / "request.json").read_bytes()
    if sha256(raw) != entry["request_sha256"] or json.loads(raw) != entry["request"]:
        raise ValueError("prepared request changed: " + entry["id"])
    request = entry["request"]
    if compressed_source(request["source"]):
        verify_prepared_gzip(directory, request)
    elif blob_sha((directory / "source.lean").read_bytes()) != request["blob"]:
        raise ValueError("prepared source changed: " + entry["id"])
    expected = entry["request"].get("expected_statements_sha256")
    if expected is not None and sha256((directory / "expected-statements.json").read_bytes()) != expected:
        raise ValueError("prepared statements changed: " + entry["id"])


def run_batch(prepared, out, *, lean="lean"):
    prepared, out = prepared.resolve(), out.resolve()
    manifest = validate_prepared(prepared)
    out.mkdir(parents=True, exist_ok=False)
    results = [{"id": e["id"], "request": e["request"], "kernel_replay": e["kernel_replay"],
                "status": "not-run"} for e in manifest["entries"]]
    report = {"schema": SCHEMA, "batch_sha256": manifest["batch_sha256"], "results": results}
    checkpoint(out, report)
    for entry, result in zip(manifest["entries"], results):
        ident = entry["id"]
        result["status"] = "running"
        checkpoint(out, report)
        try:
            validate_entry(prepared, entry)
            code = run(prepared / ident, out / ident, lean=lean, kernel_replay=entry["kernel_replay"])
            result.update(exit_code=code, status={0: "pass", 2: "outside-allowlist"}.get(code, "fail"))
            artifact = out / ident / "manifest.json"
            if artifact.is_file():
                result.update(manifest=f"{ident}/manifest.json", manifest_sha256=sha256(artifact.read_bytes()))
            elif code in (0, 2):
                raise ValueError("audit returned a verdict without a manifest")
        except (ValueError, OSError, subprocess.SubprocessError) as exc:
            result.update(status="error", error=str(exc))
        checkpoint(out, report)
        print(f"{ident} {result['status'].upper()} {entry['request']['source']}", flush=True)
    # A failure/outside-allowlist never suppresses independent later checks.
    # A batch pass is not a mathematical review or a novelty determination.
    return int(any(r["status"] != "pass" for r in results))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="command", required=True)
    p = sub.add_parser("prepare")
    p.add_argument("--root", type=Path, default=Path.cwd())
    p.add_argument("--requests", type=Path, required=True)
    p.add_argument("--out", type=Path, required=True)
    p.add_argument("--fetch-missing", action="store_true")
    p = sub.add_parser("run")
    p.add_argument("--prepared", type=Path, required=True)
    p.add_argument("--out", type=Path, required=True)
    p.add_argument("--lean", default="lean")
    a = parser.parse_args()
    try:
        if a.command == "prepare":
            with a.requests.open("rb") as stream:
                raw = stream.read(MAX_BYTES + 1)
            print(json.dumps(prepare_batch(a.root, a.out, raw, fetch_missing=a.fetch_missing), indent=2))
            return 0
        return run_batch(a.prepared, a.out, lean=a.lean)
    except (ValueError, OSError, subprocess.SubprocessError) as exc:
        parser.error(str(exc))


if __name__ == "__main__":
    raise SystemExit(main())
