#!/usr/bin/env python3
"""Replay tracked problem-local Lean files with sibling imports; preserve diagnostics."""
import argparse
import base64
import binascii
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import time

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_VERSION = "4.36.0-rc2"
BUNDLE_SCHEMA = "sniper-lean-replay-bundle-v1"
BUNDLE_REPO = "FlareZ123/sniper"
BUNDLE_MAX_BYTES = 8000
SOURCE_PATH = re.compile(r"problems/[A-Za-z0-9][A-Za-z0-9_.-]*/(?:[A-Za-z0-9][A-Za-z0-9_.-]*/)*[A-Za-z0-9][A-Za-z0-9_.-]*\.lean")
FULL_SHA = re.compile(r"[0-9a-f]{40}")


def load_bundle(path):
    """Verify transported source bytes before materializing any path or running Lean."""
    with path.open("rb") as stream:
        raw = stream.read(32769)
    if len(raw) > 32768:
        raise ValueError("bundle JSON exceeds 32 KiB")
    data = json.loads(raw)
    if not isinstance(data, dict) or data.get("schema") != BUNDLE_SCHEMA or data.get("repository") != BUNDLE_REPO:
        raise ValueError("unsupported bundle schema or repository")
    rev = data.get("revision")
    files = data.get("files")
    if not isinstance(rev, str) or not FULL_SHA.fullmatch(rev) or not isinstance(files, list) or not 1 <= len(files) <= 4:
        raise ValueError("bundle needs one full commit SHA and 1-4 sources")
    sources, hashes, slugs = {}, {}, set()
    total = 0
    for entry in files:
        if not isinstance(entry, dict):
            raise ValueError("invalid bundle entry")
        name, blob, size, encoded = (entry.get(k) for k in ("path", "blob_sha", "size", "content_base64"))
        if not isinstance(name, str) or not SOURCE_PATH.fullmatch(name) or name in sources:
            raise ValueError("invalid or duplicate source path")
        if not isinstance(blob, str) or not FULL_SHA.fullmatch(blob) or type(size) is not int or not 0 <= size <= BUNDLE_MAX_BYTES or not isinstance(encoded, str):
            raise ValueError("invalid blob metadata: " + name)
        try:
            content = base64.b64decode(encoded, validate=True)
            content.decode("utf-8")
        except (ValueError, binascii.Error) as exc:
            raise ValueError("invalid encoded source: " + name) from exc
        if content.startswith(b"version https://git-lfs.github.com/spec/v1\n"):
            raise ValueError("Git LFS pointer is not a Lean source: " + name)
        if len(content) != size or base64.b64encode(content).decode("ascii") != encoded:
            raise ValueError("inconsistent source size or encoding: " + name)
        if hashlib.sha1(f"blob {size}\0".encode("ascii") + content).hexdigest() != blob:
            raise ValueError("Git blob hash mismatch: " + name)
        total += size
        if total > BUNDLE_MAX_BYTES:
            raise ValueError("bundle exceeds source-byte limit")
        slugs.add(name.split("/")[1])
        sources[name], hashes[name] = content, blob
    if len(slugs) != 1:
        raise ValueError("bundle sources must belong to one problem")
    if any(b.startswith(a + "/") for a in sources for b in sources if a != b):
        raise ValueError("bundle contains a file/directory collision")
    return rev, sources, hashes, raw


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


def replay(lean, source, out, timeout, index, *, root=None, expected_sha256=None):
    root = ROOT if root is None else root
    path = root / source
    log = out / f"{index:03d}.log"
    record = {"source": source, "sha256": None, "log": log.name}
    start = time.monotonic()
    try:
        record["sha256"] = digest(path)
        if expected_sha256 is not None and record["sha256"] != expected_sha256:
            record["status"] = "source-changed"
        else:
            with log.open("wb") as stream:
                env = os.environ.copy()
                sibling_path = str(path.parent.resolve())
                existing_path = env.get("LEAN_PATH")
                env["LEAN_PATH"] = os.pathsep.join(
                    [sibling_path] + ([existing_path] if existing_path else [])
                )
                result = subprocess.run(
                    [lean, "--json", "--error=hasSorry", source], cwd=root,
                    env=env, stdout=stream, stderr=subprocess.STDOUT, timeout=timeout,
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


def run_replays(lean, selected, out, timeout, manifest, *, root=None, expected_hashes=None):
    """Persist every selected source's state, including unfinished checks."""
    manifest["schema"] = 2
    manifest["results"] = [{"source": source, "status": "not-run"} for source in selected]
    checkpoint(out, manifest)
    for index, source in enumerate(selected, 1):
        manifest["results"][index - 1].update(status="running", log=f"{index:03d}.log")
        checkpoint(out, manifest)
        record = replay(lean, source, out, timeout, index, root=root,
                        expected_sha256=None if expected_hashes is None else expected_hashes[source])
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
    group.add_argument("--bundle", type=Path, help="verified connector bundle; no checkout needed")
    parser.add_argument("--max-files", type=int, help="reject selections larger than this bound; never truncate")
    parser.add_argument("--lean", default="lean", help="Lean executable on PATH or absolute path")
    parser.add_argument("--expect-version", default=DEFAULT_VERSION)
    parser.add_argument("--timeout", type=int, default=120, help="seconds per file")
    parser.add_argument("--out", type=Path, help="new directory for manifest and logs")
    args = parser.parse_args()
    try:
        if args.bundle is None:
            selected = select_sources(sources(), files=args.files, problem=args.problem,
                                      all_files=args.all, listing=args.list, max_files=args.max_files)
        else:
            if args.files or args.problem is not None:
                raise ValueError("--bundle takes no explicit paths or --problem")
            rev, bundle_sources, blob_hashes, raw_bundle = load_bundle(args.bundle)
            selected = select_sources(list(bundle_sources), all_files=True, max_files=args.max_files)
    except (ValueError, OSError, subprocess.SubprocessError) as exc:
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
    manifest = {"lean_version": version, "timeout_seconds": args.timeout, "selected": selected}
    if args.bundle is None:
        manifest.update(revision=git("rev-parse", "HEAD").decode().strip(),
                        tracked_changes=git("status", "--porcelain", "--untracked-files=no").decode("utf-8", "replace"))
        return run_replays(args.lean, selected, out, args.timeout, manifest)
    # The bundle attests the revision/path association; offline hashes verify bytes, not Git ancestry.
    root = out / "sources"
    (out / "bundle.json").write_bytes(raw_bundle)
    expected_hashes = {}
    for name, content in bundle_sources.items():
        path = root / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(content)
        expected_hashes[name] = hashlib.sha256(content).hexdigest()
    manifest.update(revision=rev, tracked_changes=None, input_kind="connector-bundle",
                    source_blobs=blob_hashes, bundle_sha256=hashlib.sha256(raw_bundle).hexdigest())
    lean = str(Path(args.lean).resolve()) if "/" in args.lean else args.lean
    return run_replays(lean, selected, out, args.timeout, manifest, root=root, expected_hashes=expected_hashes)


if __name__ == "__main__":
    raise SystemExit(main())
