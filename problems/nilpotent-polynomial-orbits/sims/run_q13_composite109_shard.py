#!/usr/bin/env python3
"""Safely extract and replay one exact shard of Agent 109's quotient-13 census."""
import argparse
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import shutil
import subprocess
import sys
import tarfile
import tempfile
import time

ROOT = Path(__file__).resolve().parent
ARCHIVES = ("q13_factor58.tar.gz", "q13_low109.tar.gz")


def sha256(path):
    h = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def safe_extract(archive, destination):
    destination.mkdir(parents=True, exist_ok=True)
    root = destination.resolve()
    rows = []
    with tarfile.open(archive, "r:gz") as bundle:
        for member in bundle.getmembers():
            if member.issym() or member.islnk() or member.isdev() or member.isfifo():
                raise ValueError(f"unsupported tar member type: {member.name!r}")
            if member.name.startswith("/") or "\\" in member.name:
                raise ValueError(f"unsafe tar path: {member.name!r}")
            parts = tuple(p for p in PurePosixPath(member.name).parts if p not in ("", "."))
            if not parts or ".." in parts:
                raise ValueError(f"unsafe tar path: {member.name!r}")
            target = destination.joinpath(*parts)
            resolved = target.resolve()
            if resolved != root and root not in resolved.parents:
                raise ValueError(f"tar path escapes destination: {member.name!r}")
            if member.isdir():
                target.mkdir(parents=True, exist_ok=True)
                rows.append({"name": "/".join(parts) + "/", "type": "directory"})
            elif member.isfile():
                target.parent.mkdir(parents=True, exist_ok=True)
                source = bundle.extractfile(member)
                if source is None:
                    raise ValueError(f"missing tar payload: {member.name!r}")
                data = source.read()
                if target.exists():
                    if not target.is_file() or target.read_bytes() != data:
                        raise ValueError(f"conflicting duplicate tar path: {member.name!r}")
                else:
                    target.write_bytes(data)
                rows.append({"name": "/".join(parts), "type": "file",
                             "size": len(data), "sha256": hashlib.sha256(data).hexdigest()})
            else:
                raise ValueError(f"unsupported tar member: {member.name!r}")
    return rows


def extract_sources(destination):
    rows = []
    archive_rows = []
    for name in ARCHIVES:
        archive = ROOT / name
        if not archive.is_file():
            raise FileNotFoundError(archive)
        archive_rows.append({"name": name, "size": archive.stat().st_size,
                             "sha256": sha256(archive)})
        rows.extend(safe_extract(archive, destination))
    return archive_rows, rows


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--inspect", action="store_true",
                        help="extract sources as inert data; do not execute them")
    parser.add_argument("--lo", type=int)
    parser.add_argument("--hi", type=int)
    parser.add_argument("--workers", type=int, default=2)
    parser.add_argument("--batch", type=int, default=1024)
    args = parser.parse_args()

    out_value = os.environ.get("SNIPER_REPLAY_OUT")
    if not out_value:
        raise RuntimeError("SNIPER_REPLAY_OUT must be supplied by the pinned replay runner")
    out = Path(out_value).resolve()
    out.mkdir(parents=True, exist_ok=True)

    if args.inspect:
        source_dir = out / "sources"
        archive_rows, source_rows = extract_sources(source_dir)
        manifest = {"mode": "inspect-only", "archives": archive_rows, "members": source_rows}
        (out / "source-manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
        print("Q13_SOURCE_INSPECTION_PASS")
        print(json.dumps(manifest, sort_keys=True))
        return 0

    if args.lo is None or args.hi is None or args.lo < 2 or args.hi <= args.lo:
        parser.error("run mode requires 2 <= --lo < --hi (half-open range)")
    if args.workers < 1 or args.batch < 1:
        parser.error("--workers and --batch must be positive")

    start = time.monotonic()
    with tempfile.TemporaryDirectory(prefix="q13-composite109-") as temp:
        work = Path(temp)
        archive_rows, source_rows = extract_sources(work)
        census = [work / p for p in ("census109.py",)]
        checker = [work / p for p in ("factorcheck109.cpp",)]
        if len([p for p in census if p.is_file()]) != 1:
            raise FileNotFoundError("expected exactly one root census109.py")
        if len([p for p in checker if p.is_file()]) != 1:
            raise FileNotFoundError("expected exactly one root factorcheck109.cpp")
        census_script, checker_source = census[0], checker[0]

        if not shutil.which("g++"):
            raise RuntimeError("g++ is unavailable")
        if not Path("/usr/include/gmpxx.h").is_file():
            subprocess.run(["sudo", "apt-get", "update", "-qq"], check=True)
            subprocess.run(["sudo", "apt-get", "install", "-y", "-qq", "libgmp-dev"], check=True)

        binary = work / "factorcheck109"
        subprocess.run(["g++", "-O3", "-std=c++17", str(checker_source),
                        "-lgmpxx", "-lgmp", "-o", str(binary)], cwd=work, check=True)
        output = out / "census.jsonl"
        command = [sys.executable, "-B", "-u", str(census_script),
                   "--lo", str(args.lo), "--hi", str(args.hi),
                   "--workers", str(args.workers), "--batch", str(args.batch),
                   "--out", str(output)]
        print("COMMAND", json.dumps(command))
        subprocess.run(command, cwd=work, check=True)

        if not output.is_file():
            raise FileNotFoundError("census script did not create its output")
        line_count = 0
        with output.open("rb") as stream:
            for _ in stream:
                line_count += 1
        manifest = {
            "mode": "census",
            "lo": args.lo,
            "hi_exclusive": args.hi,
            "workers": args.workers,
            "batch": args.batch,
            "archives": archive_rows,
            "members": source_rows,
            "checker_sha256": sha256(checker_source),
            "census_script_sha256": sha256(census_script),
            "output": {"name": output.name, "size": output.stat().st_size,
                       "lines": line_count, "sha256": sha256(output)},
            "elapsed_seconds": round(time.monotonic() - start, 3),
        }
        (out / "run-manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
        print("Q13_CENSUS_SHARD_PASS")
        print(json.dumps(manifest, sort_keys=True))
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except Exception as error:
        print(f"Q13_CENSUS_SHARD_FAIL: {type(error).__name__}: {error}", file=sys.stderr)
        raise
