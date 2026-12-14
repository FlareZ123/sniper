#!/usr/bin/env python3
"""Retrieve and retain one checksum-pinned arXiv TeX member without executing it."""
import argparse
import gzip
import hashlib
import io
import json
import re
import subprocess
import tarfile
import tempfile
from pathlib import Path

ID = re.compile(r"[0-9]{4}\.[0-9]{4,5}v[1-9][0-9]{0,2}\Z")
SHA256 = re.compile(r"[0-9a-f]{64}\Z")
MAX_RAW = 16 * 1024 * 1024
MAX_EXPANDED = 48 * 1024 * 1024
MAX_TEX = 4 * 1024 * 1024


def physical_line_count(data):
    if not data:
        return 0
    lines = re.split(rb"\r\n|\r|\n", data)
    if lines[-1] == b"":
        lines.pop()
    return len(lines)


def extract_member(raw, member_name):
    if not raw or len(raw) > MAX_RAW:
        raise ValueError("raw source size outside bounds")
    if raw.startswith(b"\x1f\x8b"):
        with gzip.GzipFile(fileobj=io.BytesIO(raw)) as stream:
            expanded = stream.read(MAX_EXPANDED + 1)
    else:
        expanded = raw
    if len(expanded) > MAX_EXPANDED:
        raise ValueError("expanded source exceeds bound")
    try:
        archive = tarfile.open(fileobj=io.BytesIO(expanded), mode="r:")
    except tarfile.ReadError as exc:
        raise ValueError("source is not a tar archive") from exc
    with archive:
        matches = [m for m in archive.getmembers() if m.isfile() and m.name == member_name]
        if len(matches) != 1:
            raise ValueError("expected exactly one regular member named " + member_name)
        member = matches[0]
        if member.size > MAX_TEX:
            raise ValueError("TeX member exceeds bound")
        stream = archive.extractfile(member)
        if stream is None:
            raise ValueError("missing TeX member payload")
        with stream:
            tex = stream.read(member.size + 1)
        if len(tex) != member.size:
            raise ValueError("incomplete TeX member")
        return tex


def retrieve(arxiv_id, archive_sha256, member_name, member_sha256, expected_lines, out):
    if not ID.fullmatch(arxiv_id):
        raise ValueError("require an explicit versioned modern arXiv identifier")
    if not SHA256.fullmatch(archive_sha256) or not SHA256.fullmatch(member_sha256):
        raise ValueError("expected SHA256 values must be lowercase 64-hex strings")
    if not re.fullmatch(r"[A-Za-z0-9_.-]+\.tex", member_name):
        raise ValueError("member must be a plain TeX filename")
    if type(expected_lines) is not int or expected_lines < 1:
        raise ValueError("expected line count must be positive")
    errors = []
    for host in ("export.arxiv.org", "arxiv.org"):
        url = f"https://{host}/e-print/{arxiv_id}"
        try:
            with tempfile.TemporaryDirectory() as tmp:
                archive_path = Path(tmp) / "source.bin"
                proc = subprocess.run(
                    ["curl", "--fail", "--silent", "--show-error", "--location",
                     "--proto", "=https", "--proto-redir", "=https",
                     "--connect-timeout", "10", "--max-time", "40",
                     "--max-filesize", str(MAX_RAW), "--output", str(archive_path), url],
                    capture_output=True, timeout=45)
                if proc.returncode:
                    raise ValueError("curl exit " + str(proc.returncode))
                raw = archive_path.read_bytes()
                if len(raw) > MAX_RAW:
                    raise ValueError("raw source exceeds bound")
                actual_archive_sha = hashlib.sha256(raw).hexdigest()
                if actual_archive_sha != archive_sha256:
                    raise ValueError("archive SHA256 mismatch: " + actual_archive_sha)
                tex = extract_member(raw, member_name)
                actual_member_sha = hashlib.sha256(tex).hexdigest()
                if actual_member_sha != member_sha256:
                    raise ValueError("member SHA256 mismatch: " + actual_member_sha)
                lines = physical_line_count(tex)
                if lines != expected_lines:
                    raise ValueError("member line count mismatch: " + str(lines))
                out.mkdir(parents=True, exist_ok=False)
                (out / "source.archive").write_bytes(raw)
                (out / member_name).write_bytes(tex)
                manifest = {
                    "requested_id": arxiv_id,
                    "requested_url": url,
                    "archive_sha256": actual_archive_sha,
                    "archive_bytes": len(raw),
                    "member": member_name,
                    "member_sha256": actual_member_sha,
                    "member_bytes": len(tex),
                    "member_lines": lines,
                    "execution": "not-run",
                }
                (out / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
                return manifest
        except (OSError, ValueError, EOFError, tarfile.TarError, subprocess.TimeoutExpired) as exc:
            errors.append({"url": url, "error": str(exc)[:240]})
    raise RuntimeError(json.dumps({"requested_id": arxiv_id, "failed_attempts": errors}, ensure_ascii=True))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--id", required=True)
    parser.add_argument("--archive-sha256", required=True)
    parser.add_argument("--member", required=True)
    parser.add_argument("--member-sha256", required=True)
    parser.add_argument("--expected-lines", type=int, required=True)
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    result = retrieve(args.id, args.archive_sha256, args.member, args.member_sha256,
                      args.expected_lines, args.out)
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
