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
import tempfile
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


def _path_preview(path):
    """Bound diagnostic output and escape newlines/control characters."""
    return repr(path if len(path) <= 240 else path[:240] + "...")


def missing_source_message(available, missing):
    """Exact-path failure; bounded hints never substitute or select a source."""
    first = missing[0]
    shown = ", ".join(_path_preview(path) for path in missing[:4])
    if len(missing) > 4:
        shown += f" (+{len(missing) - 4} more)"
    message = "requested Lean source(s) not tracked at this checkout: " + shown
    parts = first.split("/")
    if len(parts) >= 3 and parts[0] == "problems" and parts[1] not in {"", ".", ".."}:
        prefix = f"problems/{parts[1]}/"
        leaf = parts[-1].casefold()
        parent = first.rpartition("/")[0]
        nearby = [
            p for p in available if p.startswith(prefix)
            and (p.rsplit("/", 1)[-1].casefold() == leaf or p.rpartition("/")[0] == parent)
        ]
        nearby.sort(key=lambda p: (p.rsplit("/", 1)[-1].casefold() != leaf, p))
        if nearby:
            message += "; nearby tracked paths (hints only): " + ", ".join(
                _path_preview(p) for p in nearby[:6]
            )
            if len(nearby) > 6:
                message += f" (+{len(nearby) - 6} more)"
        message += "; inspect --list --problem " + _path_preview(parts[1])
    message += "; confirm the exact revision and publish missing evidence before retrying"
    if first.endswith(".lean.gz"):
        message += "; ordinary replay selects .lean only; use a pinned named or inventory audit for .lean.gz"
    return message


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
    available_set = set(available)
    missing = [path for path in selected if path not in available_set]
    if missing:
        raise ValueError(missing_source_message(available, missing))
    if not selected and (not listing or problem is not None):
        if problem is not None:
            raise ValueError("no tracked .lean sources for exact problem " + _path_preview(problem))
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



IMPORT_LINE = re.compile(r"^\s*(?:(?:public|meta)\s+)?import\s+(.+?)\s*$")
MODULE_NAME = re.compile(r"^[A-Za-z_][A-Za-z0-9_]*(?:\.[A-Za-z_][A-Za-z0-9_]*)*$")


def lean_imports(path):
    """Return module names from Lean imports, ignoring nested block and line comments."""
    source = path.read_text(encoding="utf-8")
    visible = []
    index = 0
    block_depth = 0
    line_comment = False
    while index < len(source):
        if block_depth:
            if source.startswith("/-", index):
                block_depth += 1
                index += 2
            elif source.startswith("-/", index):
                block_depth -= 1
                index += 2
            else:
                if source[index] == "\n":
                    visible.append("\n")
                index += 1
        elif line_comment:
            if source[index] == "\n":
                visible.append("\n")
                line_comment = False
            index += 1
        elif source.startswith("--", index):
            line_comment = True
            index += 2
        elif source.startswith("/-", index):
            block_depth = 1
            index += 2
        else:
            visible.append(source[index])
            index += 1

    imports = []
    for line in "".join(visible).splitlines():
        match = IMPORT_LINE.fullmatch(line)
        if match is None:
            continue
        for name in match.group(1).replace(",", " ").split():
            if name != "all" and MODULE_NAME.fullmatch(name):
                imports.append(name)
    return imports


def sibling_dependency_order(source, root, available_sources):
    """Return the tracked same-directory import closure in dependency-first order."""
    available = set(available_sources)
    source_dir = Path(source).parent
    state = {}
    stack = []
    ordered = []

    def visit(relative):
        status = state.get(relative)
        if status == "done":
            return
        if status == "visiting":
            cycle = stack[stack.index(relative):] + [relative]
            raise ValueError("cyclic sibling Lean imports: " + " -> ".join(cycle))

        path = root / relative
        if not path.is_file():
            raise ValueError("tracked sibling Lean source is missing: " + relative)
        state[relative] = "visiting"
        stack.append(relative)
        for module in lean_imports(path):
            module_path = source_dir / Path(*module.split(".")).with_suffix(".lean")
            dependency = module_path.as_posix()
            if dependency in available:
                visit(dependency)
        stack.pop()
        state[relative] = "done"
        if relative != source:
            ordered.append(relative)

    visit(source)
    return ordered


def replay(lean, source, out, timeout, index, *, root=None, expected_sha256=None,
           available_sources=None, expected_hashes=None):
    root = ROOT if root is None else root
    path = root / source
    log = out / f"{index:03d}.log"
    record = {"source": source, "sha256": None, "log": log.name, "dependencies": []}
    start = time.monotonic()
    try:
        record["sha256"] = digest(path)
        if expected_sha256 is not None and record["sha256"] != expected_sha256:
            record["status"] = "source-changed"
        else:
            available = {source} if available_sources is None else set(available_sources)
            dependencies = sibling_dependency_order(source, root, available)
            dependency_hashes = {dep: digest(root / dep) for dep in dependencies}
            record["dependencies"] = dependencies
            record["dependency_sha256"] = dependency_hashes
            with log.open("wb") as stream:
                env = os.environ.copy()
                existing_path = env.get("LEAN_PATH")
                with tempfile.TemporaryDirectory(prefix="lean-replay-") as build_name:
                    build_dir = Path(build_name)
                    search_paths = [str(build_dir)]
                    if existing_path:
                        search_paths.append(existing_path)
                    env["LEAN_PATH"] = os.pathsep.join(search_paths)
                    deadline = start + timeout
                    failed = False
                    for dep in dependencies:
                        dep_path = root / dep
                        current_hash = dependency_hashes[dep]
                        expected = None if expected_hashes is None else expected_hashes.get(dep)
                        if expected is not None and current_hash != expected:
                            record.update(status="source-changed", changed_dependency=dep)
                            failed = True
                            break
                        module_path = Path(dep).relative_to(Path(source).parent)
                        output = build_dir / module_path.with_suffix(".olean")
                        output.parent.mkdir(parents=True, exist_ok=True)
                        remaining = deadline - time.monotonic()
                        if remaining <= 0:
                            record.update(status="timeout", timed_out_dependency=dep)
                            failed = True
                            break
                        stream.write(("Building sibling dependency: " + dep + "\n").encode("utf-8"))
                        result = subprocess.run(
                            [lean, "--json", "--error=hasSorry", "-o", str(output), dep],
                            cwd=root, env=env, stdout=stream, stderr=subprocess.STDOUT,
                            timeout=remaining,
                        )
                        record.setdefault("dependency_builds", []).append(
                            {"source": dep, "exit_code": result.returncode}
                        )
                        if result.returncode != 0:
                            record.update(status="fail", failed_dependency=dep)
                            failed = True
                            break
                        if digest(dep_path) != current_hash:
                            record.update(status="source-changed", changed_dependency=dep)
                            failed = True
                            break
                    if not failed:
                        remaining = deadline - time.monotonic()
                        if remaining <= 0:
                            record["status"] = "timeout"
                        else:
                            result = subprocess.run(
                                [lean, "--json", "--error=hasSorry", source], cwd=root,
                                env=env, stdout=stream, stderr=subprocess.STDOUT, timeout=remaining,
                            )
                            record["exit_code"] = result.returncode
                            record["status"] = "pass" if result.returncode == 0 else "fail"
                            if (digest(path) != record["sha256"] or
                                    any(digest(root / dep) != dependency_hashes[dep] for dep in dependencies)):
                                record["status"] = "source-changed"
    except subprocess.TimeoutExpired:
        record["status"] = "timeout"
    except (OSError, ValueError) as exc:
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


def run_replays(lean, selected, out, timeout, manifest, *, root=None, expected_hashes=None,
                available_sources=None):
    """Persist every selected source's state, including unfinished checks."""
    manifest["schema"] = 2
    manifest["results"] = [{"source": source, "status": "not-run"} for source in selected]
    checkpoint(out, manifest)
    available = selected if available_sources is None else available_sources
    for index, source in enumerate(selected, 1):
        manifest["results"][index - 1].update(status="running", log=f"{index:03d}.log")
        checkpoint(out, manifest)
        record = replay(
            lean, source, out, timeout, index, root=root,
            expected_sha256=None if expected_hashes is None else expected_hashes[source],
            available_sources=available, expected_hashes=expected_hashes,
        )
        manifest["results"][index - 1] = record
        checkpoint(out, manifest)
        print(f"{record['status'].upper()} {source}: {record['seconds']}s ({record['log']})", flush=True)
    return int(any(r["status"] != "pass" for r in manifest["results"]))

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("files", nargs="*", help="exact tracked paths from --list")
    group = parser.add_mutually_exclusive_group()
    group.add_argument("--list", action="store_true")
    group.add_argument("--select-only", action="store_true",
                       help="validate explicit paths or --problem and print selection; do not invoke Lean")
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
            available_sources = sources()
            selected = select_sources(available_sources, files=args.files, problem=args.problem,
                                      all_files=args.all, listing=args.list, max_files=args.max_files)
        else:
            if args.files or args.problem is not None:
                raise ValueError("--bundle takes no explicit paths or --problem")
            rev, bundle_sources, blob_hashes, raw_bundle = load_bundle(args.bundle)
            available_sources = list(bundle_sources)
            selected = select_sources(available_sources, all_files=True, max_files=args.max_files)
    except (ValueError, OSError, subprocess.SubprocessError) as exc:
        parser.error(str(exc))
    if args.list or args.select_only:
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
        return run_replays(args.lean, selected, out, args.timeout, manifest, available_sources=available_sources)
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
    return run_replays(lean, selected, out, args.timeout, manifest, root=root, expected_hashes=expected_hashes,
                       available_sources=available_sources)


if __name__ == "__main__":
    raise SystemExit(main())
