#!/usr/bin/env python3
"""Replay tracked problem-local Lean files; preserve revision and diagnostics."""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import time

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_VERSION = "4.36.0-rc2"


def git(*args):
    return subprocess.check_output(["git", *args], cwd=ROOT)


def sources():
    return sorted({p for p in git("ls-files", "-z", "--", "*.lean").decode("utf-8", "surrogateescape").split("\0")
                   if p.startswith("problems/") and p.endswith(".lean")})


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def replay(lean, source, out, timeout, index):
    path = ROOT / source
    log = out / f"{index:03d}.log"
    record = {"source": source, "sha256": None, "log": log.name}
    start = time.monotonic()
    try:
        record["sha256"] = digest(path)
        with log.open("wb") as stream:
            result = subprocess.run(
                [lean, "--json", "--error=hasSorry", source], cwd=ROOT,
                stdout=stream, stderr=subprocess.STDOUT, timeout=timeout,
            )
        record["exit_code"] = result.returncode
        record["status"] = "pass" if result.returncode == 0 else "fail"
        if digest(path) != record["sha256"]:
            record["status"] = "source-changed"
    except subprocess.TimeoutExpired:
        record["status"] = "timeout"
    except OSError as exc:
        record.update(status="error", error=str(exc))
    record["seconds"] = round(time.monotonic() - start, 3)
    return record


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("files", nargs="*", help="exact tracked paths from --list")
    group = parser.add_mutually_exclusive_group()
    group.add_argument("--list", action="store_true")
    group.add_argument("--all", action="store_true")
    parser.add_argument("--lean", default="lean", help="Lean executable on PATH or absolute path")
    parser.add_argument("--expect-version", default=DEFAULT_VERSION)
    parser.add_argument("--timeout", type=int, default=120, help="seconds per file")
    parser.add_argument("--out", type=Path, help="new directory for manifest and logs")
    args = parser.parse_args()
    available = sources()
    if args.list:
        if args.files:
            parser.error("--list takes no file paths")
        print("\n".join(available))
        return 0
    if args.all and args.files:
        parser.error("use either --all or explicit paths")
    selected = available if args.all else list(dict.fromkeys(args.files))
    if not selected or not set(selected) <= set(available):
        parser.error("select at least one tracked path from --list, or --all")
    if args.timeout <= 0 or args.out is None:
        parser.error("positive --timeout and a new --out directory required")
    try:
        version = subprocess.check_output([args.lean, "--version"], text=True, timeout=15).strip()
    except (OSError, subprocess.SubprocessError) as exc:
        parser.error(f"cannot determine Lean version: {exc}")
    if f"(version {args.expect_version}," not in version:
        parser.error(f"unexpected Lean version: {version}")
    out = args.out.resolve()
    out.mkdir(parents=True, exist_ok=False)
    manifest = {"revision": git("rev-parse", "HEAD").decode().strip(),
                "tracked_changes": git("status", "--porcelain", "--untracked-files=no").decode("utf-8", "replace"),
                "lean_version": version, "timeout_seconds": args.timeout,
                "selected": selected, "results": []}

    def checkpoint():
        temp = out / "manifest.tmp"
        temp.write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
        temp.replace(out / "manifest.json")

    checkpoint()
    for index, source in enumerate(selected, 1):
        record = replay(args.lean, source, out, args.timeout, index)
        manifest["results"].append(record)
        checkpoint()
        print(f"{record['status'].upper()} {source}: {record['seconds']}s ({record['log']})", flush=True)
    return int(any(r["status"] != "pass" for r in manifest["results"]))


if __name__ == "__main__":
    raise SystemExit(main())
