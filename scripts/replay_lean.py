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


def select_sources(available, *, files=(), problem=None, all_files=False, listing=False, max_files=None):
    """Select exact tracked sources; problem IDs never act as glob patterns."""
    if problem is not None and (not problem or "/" in problem or "\\" in problem or problem in {".", ".."}):
        raise ValueError("--problem requires one exact problem directory name")
    if files and (listing or all_files or problem is not None):
        raise ValueError("use explicit paths, --all, or --problem; --list takes no file paths")
    if all_files and problem is not None:
        raise ValueError("--all and --problem are mutually exclusive")
    if problem is not None:
        prefix = f"problems/{problem}/"
        selected = [p for p in available if p.startswith(prefix)]
    elif listing or all_files:
        selected = list(available)
    else:
        selected = list(dict.fromkeys(files))
    if (not selected and (not listing or problem is not None)) or not set(selected) <= set(available):
        raise ValueError("select at least one tracked path from --list, --all, or --problem")
    if max_files is not None and (max_files <= 0 or len(selected) > max_files):
        raise ValueError(f"--max-files must be positive and cover all {len(selected)} selected files")
    return selected


def digest(path):
    h = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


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
    if log.exists():
        try:
            record["log_sha256"] = digest(log)
        except OSError as exc:
            record.update(status="error", log_error=str(exc))
    record["seconds"] = round(time.monotonic() - start, 3)
    return record


def checkpoint(out, manifest):
    temp = out / "manifest.tmp"
    temp.write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
    temp.replace(out / "manifest.json")


def run_replays(lean, selected, out, timeout, manifest):
    """Persist every selected source's state, including unfinished checks."""
    manifest["schema"] = 2
    manifest["results"] = [{"source": source, "status": "not-run"} for source in selected]
    checkpoint(out, manifest)
    for index, source in enumerate(selected, 1):
        manifest["results"][index - 1].update(status="running", log=f"{index:03d}.log")
        checkpoint(out, manifest)
        record = replay(lean, source, out, timeout, index)
        manifest["results"][index - 1] = record
        checkpoint(out, manifest)
        print(f"{record['status'].upper()} {source}: {record['seconds']}s ({record['log']})", flush=True)
    return int(any(r["status"] != "pass" for r in manifest["results"]))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("files", nargs="*", help="exact tracked paths from --list")
    group = parser.add_mutually_exclusive_group()
    group.add_argument("--list", action="store_true")
    group.add_argument("--all", action="store_true")
    parser.add_argument("--problem", help="exact problem directory name; may be combined with --list")
    parser.add_argument("--max-files", type=int, help="reject selections larger than this bound; never truncate")
    parser.add_argument("--lean", default="lean", help="Lean executable on PATH or absolute path")
    parser.add_argument("--expect-version", default=DEFAULT_VERSION)
    parser.add_argument("--timeout", type=int, default=120, help="seconds per file")
    parser.add_argument("--out", type=Path, help="new directory for manifest and logs")
    args = parser.parse_args()
    try:
        selected = select_sources(sources(), files=args.files, problem=args.problem,
                                  all_files=args.all, listing=args.list, max_files=args.max_files)
    except ValueError as exc:
        parser.error(str(exc))
    if args.list:
        print("\n".join(selected))
        return 0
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
                "selected": selected}
    return run_replays(args.lean, selected, out, args.timeout, manifest)


if __name__ == "__main__":
    raise SystemExit(main())
