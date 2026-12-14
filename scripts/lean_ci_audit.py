#!/usr/bin/env python3
"""Prepare and audit a pinned Git blob without checking out historical scripts."""
import argparse
import base64
import binascii
import gzip
import io
import json
import zlib
from pathlib import Path
import subprocess

from audit_lean_axioms import (NAME, SHA, MAX_NAMED_DECLARATIONS, audit,
                              blob_sha, checkpoint, sha256)
from audit_lean_statements import MAX_JSON_BYTES, parse_statements, strict_audit, statement_audit_scope
from replay_lean import SOURCE_PATH
from inventory_lean_declarations import inventory, page_spec


# Compressed sources are optional single-file audit transport, not a new
# Lean module format. Bound both the Git object and its expanded UTF-8 bytes.
MAX_GZIP_DECODED = 2 * 1024 * 1024
MAX_GZIP_ARCHIVE = MAX_GZIP_DECODED + 64 * 1024
# Allow canonical padded Base64 with optional CR/LF wrapping, but bound
# the exact stored text before removing line breaks or decoding.
MAX_BASE64_ARCHIVE = 4 * ((MAX_GZIP_ARCHIVE + 2) // 3) + 64 * 1024


def gzip_source(source):
    return (isinstance(source, str) and source.endswith(".lean.gz")
            and SOURCE_PATH.fullmatch(source[:-3]) is not None)


def base64_gzip_source(source):
    return (isinstance(source, str) and source.endswith(".lean.gz.b64")
            and SOURCE_PATH.fullmatch(source[:-7]) is not None)


def compressed_source(source):
    return gzip_source(source) or base64_gzip_source(source)


def archive_filename(source):
    return "source.lean.gz.b64" if base64_gzip_source(source) else "source.lean.gz"


def archive_limit(source):
    return MAX_BASE64_ARCHIVE if base64_gzip_source(source) else MAX_GZIP_ARCHIVE


def ordinary_lean_bytes(data):
    data.decode("utf-8")
    if b"\0" in data or data.startswith(b"version https://git-lfs.github.com/spec/v1\n"):
        raise ValueError("invalid Lean source bytes")


def decode_gzip_source(archive, expected_blob):
    if (len(archive) > MAX_GZIP_ARCHIVE or not archive.startswith(b"\x1f\x8b")
            or not SHA.fullmatch(expected_blob) or blob_sha(archive) != expected_blob):
        raise ValueError("invalid, oversized or mismatched gzip source archive")
    try:
        with gzip.GzipFile(fileobj=io.BytesIO(archive), mode="rb") as stream:
            data = stream.read(MAX_GZIP_DECODED + 1)
    except (OSError, EOFError, zlib.error) as exc:
        raise ValueError("invalid or incomplete gzip source archive") from exc
    if len(data) > MAX_GZIP_DECODED:
        raise ValueError("expanded gzip Lean source exceeds 2 MiB")
    ordinary_lean_bytes(data)
    transport = {"format": "gzip", "archive_blob": expected_blob,
                 "archive_sha256": sha256(archive), "archive_bytes": len(archive),
                 "decoded_blob": blob_sha(data), "decoded_sha256": sha256(data),
                 "decoded_bytes": len(data)}
    return data, transport


def decode_compressed_source(archive, expected_blob, source):
    if gzip_source(source):
        return decode_gzip_source(archive, expected_blob)
    if not base64_gzip_source(source):
        raise ValueError("unsupported compressed Lean source path")
    if (len(archive) > MAX_BASE64_ARCHIVE or not SHA.fullmatch(expected_blob)
            or blob_sha(archive) != expected_blob):
        raise ValueError("invalid, oversized or mismatched Base64 gzip source archive")
    encoded = archive.replace(b"\r", b"").replace(b"\n", b"")
    try:
        binary = base64.b64decode(encoded, validate=True)
    except (ValueError, binascii.Error) as exc:
        raise ValueError("invalid Base64 gzip source archive") from exc
    if len(binary) > MAX_GZIP_ARCHIVE or base64.b64encode(binary) != encoded:
        raise ValueError("oversized or noncanonical Base64 gzip source archive")
    data, transport = decode_gzip_source(binary, blob_sha(binary))
    # The outer archive pin must be the tracked Base64 text, not the
    # derived gzip bytes. Preserve identities at all three transport layers.
    transport.update(format="gzip-base64", gzip_blob=transport["archive_blob"],
                     gzip_sha256=transport["archive_sha256"], gzip_bytes=transport["archive_bytes"],
                     archive_blob=expected_blob, archive_sha256=sha256(archive),
                     archive_bytes=len(archive))
    return data, transport


def verify_prepared_gzip(prepared, request):
    source = request["source"]
    with (prepared / archive_filename(source)).open("rb") as stream:
        archive = stream.read(archive_limit(source) + 1)
    data, transport = decode_compressed_source(archive, request["blob"], source)
    if transport != request["source_transport"]:
        raise ValueError("prepared gzip transport metadata changed")
    with (prepared / "source.lean").open("rb") as stream:
        if stream.read(MAX_GZIP_DECODED + 1) != data:
            raise ValueError("prepared decoded Lean source changed")
    return archive, transport


def names(csv, *, required=False):
    values = [value.strip() for value in csv.split(",")] if csv else []
    limit = MAX_NAMED_DECLARATIONS if required else 16
    if (required and not values) or len(values) > limit or len(set(values)) != len(values) or not all(NAME.fullmatch(v) for v in values):
        raise ValueError("use comma-separated distinct simple qualified names (1-32 named declarations, 0-16 allowed axioms; strict statement audits remain at 16)")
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
            raise ValueError("inventory cannot be combined with allowlist or expected statements; leave audit_allow_axioms and audit_expected_statements empty and audit_statement_subset false")
    else:
        declarations, allowed = names(declarations, required=True), names(allowed)
        validate_statement_scope(raw, declarations, statement_subset)
    compressed = compressed_source(source)
    if len(source) > 1024 or not (compressed or SOURCE_PATH.fullmatch(source)):
        raise ValueError("source must be an exact ordinary problem-local .lean, .lean.gz or .lean.gz.b64 path")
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
    if compressed and int(git(root, "cat-file", "-s", blob)) > archive_limit(source):
        raise ValueError("gzip source archive exceeds compressed byte limit")
    archive_or_source = git(root, "cat-file", "blob", blob)
    if compressed:
        data, transport = decode_compressed_source(archive_or_source, blob, source)
    else:
        data, transport = archive_or_source, None
        ordinary_lean_bytes(data)
        if blob_sha(data) != blob:
            raise ValueError("invalid or mismatched Lean source bytes")
    out.mkdir(parents=True, exist_ok=False)
    (out / "source.lean").write_bytes(data)
    request = {"source": source, "revision": revision, "blob": blob}
    if transport is not None:
        (out / archive_filename(source)).write_bytes(archive_or_source)
        request["source_transport"] = transport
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
    compressed = compressed_source(request.get("source"))
    if compressed != ("source_transport" in request):
        raise ValueError("prepared gzip source and transport metadata disagree")
    expected = request["blob"]
    if compressed:
        archive, transport = verify_prepared_gzip(prepared, request)
        expected = transport["decoded_blob"]
    code = run_prepared(prepared, out, request, expected, lean=lean, kernel_replay=kernel_replay)
    if compressed:
        # The existing audit checks the expanded source pin. Preserve the
        # exact archive-to-source derivation in the top-level audit artifact.
        record = json.loads((out / "manifest.json").read_text(encoding="utf-8"))
        if (record.get("source") != request["source"]
                or record.get("claimed_revision") != request["revision"]
                or record.get("source_blob") != expected
                or record.get("source_sha256") != transport["decoded_sha256"]):
            raise ValueError("audit manifest does not describe the verified decoded source")
        (out / archive_filename(request["source"])).write_bytes(archive)
        record["source_transport"] = transport
        checkpoint(out, record)
    return code


def run_prepared(prepared, out, request, expected_blob, *, lean, kernel_replay):
    if "inventory" in request:
        selection = request["inventory"]
        keys = {"source", "revision", "blob", "inventory"}
        if "source_transport" in request:
            keys.add("source_transport")
        if (set(request) != keys
                or not isinstance(selection, dict)
                or not (set(selection) == {"offset", "limit"}
                        or (set(selection) == {"offset", "limit", "scope"}
                            and selection["scope"] == "noninternal"))):
            raise ValueError("invalid prepared inventory request")
        return inventory(prepared / "source.lean", out, lean=lean,
                         expected_blob=expected_blob, revision=request["revision"],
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
                            expected_blob=expected_blob, revision=request["revision"],
                            source_label=request["source"], allow=request["allowed_axioms"], **extra)
    validate_statement_scope(b"", request["declarations"], subset)
    extra = {"kernel_replay": True} if kernel_replay else {}
    return audit(prepared / "source.lean", request["declarations"], out,
                 lean=lean, expected_blob=expected_blob, revision=request["revision"],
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
