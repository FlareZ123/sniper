#!/usr/bin/env python3
"""Run the existing fixed certificate registry with durable, per-check reports."""
import argparse
import hashlib
import importlib.metadata
import json
from pathlib import Path
import runpy
import shutil
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parents[1]


def registry(root):
    # Reuse the original registry, rather than maintaining a second allowlist.
    data = runpy.run_path(str(root / "sims/reproduce.py"))
    names = list(data["NAMES"])
    groups = {"quick": list(data["QUICK"]),
              "graph-packing": list(data["GRAPH_PACKING"]), "all": names}
    if len(set(names)) != len(names) or set(names) & set(groups):
        raise ValueError("duplicate or ambiguous certificate names")
    if any(not members or not set(members) <= set(names) for members in groups.values()):
        raise ValueError("empty or invalid certificate group")
    return names, groups


def git(root, *args):
    return subprocess.check_output(["git", *args], cwd=root, text=True).rstrip("\n")


def environment(root):
    packages = {}
    for name in ("numpy", "scipy", "sympy"):
        try:
            packages[name] = importlib.metadata.version(name)
        except importlib.metadata.PackageNotFoundError:
            packages[name] = None
    compiler = None
    if shutil.which("g++"):
        try:
            compiler = subprocess.check_output(["g++", "--version"], text=True,
                                               timeout=10).splitlines()[0]
        except (OSError, subprocess.SubprocessError, IndexError):
            pass
    return {"revision": git(root, "rev-parse", "HEAD"),
            "tracked_changes": git(root, "status", "--porcelain=v1", "--untracked-files=no"),
            "python_version": sys.version, "packages": packages, "compiler": compiler}


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest() if hasattr(hashlib, "file_digest") else _digest(stream)


def _digest(stream):
    h = hashlib.sha256()
    for chunk in iter(lambda: stream.read(1024 * 1024), b""):
        h.update(chunk)
    return h.hexdigest()


def checkpoint(out, manifest):
    temp = out / "manifest.tmp"
    temp.write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
    temp.replace(out / "manifest.json")


def replay(root, selection, out, *, keep_going=False):
    names, groups = registry(root)
    if selection not in names and selection not in groups:
        raise ValueError("unknown certificate or group")
    selected = groups.get(selection, [selection])
    out = out.resolve()
    manifest = {"schema": 1, **environment(root), "selection": selection,
                "keep_going": keep_going, "selected": selected,
                "results": [{"name": name, "status": "not-run"} for name in selected]}
    out.mkdir(parents=True, exist_ok=False)
    checkpoint(out, manifest)
    for index, record in enumerate(manifest["results"], 1):
        name = record["name"]
        # Index-only names avoid interpreting registry entries as filesystem paths.
        log = out / f"{index:03d}.log"
        record.update(status="running", log=log.name)
        checkpoint(out, manifest)
        print(f"=== {name} ({index}/{len(selected)}) ===", flush=True)
        start = time.monotonic()
        try:
            with log.open("wb") as stream:
                result = subprocess.run([sys.executable, "-I", "-u",
                                         str(root / "sims/reproduce.py"), name],
                                        cwd=root, stdout=stream, stderr=subprocess.STDOUT)
            record.update(exit_code=result.returncode,
                          status="pass" if result.returncode == 0 else "fail")
        except OSError as exc:
            record.update(status="error", error=str(exc))
        record["seconds"] = round(time.monotonic() - start, 3)
        if log.exists():
            record["log_sha256"] = digest(log)
        checkpoint(out, manifest)
        # Retain the original diagnostic text in CI logs as well as the artifact.
        if log.exists():
            with log.open("r", encoding="utf-8", errors="replace") as stream:
                for line in stream:
                    print(line, end="", flush=True)
        print(f"{record['status'].upper()} {name}: {record['seconds']}s", flush=True)
        if record["status"] != "pass" and not keep_going:
            break
    return int(any(r["status"] != "pass" for r in manifest["results"]))


def main():
    names, groups = registry(ROOT)
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("selection", choices=[*names, *groups], nargs="?")
    parser.add_argument("--list", action="store_true", help="list existing names and groups")
    parser.add_argument("--out", type=Path, help="new directory for manifest and logs")
    parser.add_argument("--keep-going", action="store_true", help="continue after a failed check")
    args = parser.parse_args()
    if args.list:
        if args.selection or args.out or args.keep_going:
            parser.error("--list takes no selection or report options")
        print("\n".join(names))
        for group, members in groups.items():
            print(f"{group}: {', '.join(members)}")
        return 0
    if not args.selection or args.out is None:
        parser.error("a selection and a new --out directory are required")
    try:
        return replay(ROOT, args.selection, args.out, keep_going=args.keep_going)
    except (OSError, ValueError, subprocess.SubprocessError) as exc:
        parser.exit(2, f"Unable to prepare certificate report: {exc}\n")


if __name__ == "__main__":
    raise SystemExit(main())
