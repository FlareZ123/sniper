#!/usr/bin/env python3
"""Derive a flat, exact-pinned local Lean dependency closure without elaboration."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile

from lean_ci_audit import decode_gzip_source, MAX_GZIP_ARCHIVE

SHA = re.compile(r"[0-9a-f]{40}")
SOURCE = re.compile(r"problems/[A-Za-z0-9][A-Za-z0-9_.-]*/(?:[A-Za-z0-9][A-Za-z0-9_.-]*/)*[A-Za-z0-9][A-Za-z0-9_.-]*\.lean(?:\.gz)?")
MODULE = re.compile(r"[A-Za-z_][A-Za-z0-9_]*")
RESERVED = {"Init", "Lean", "Std", "SniperBundleAudit", "SniperStatementCheck", "SniperAuditSource", "SniperDeclarationInventory"}
MAX_SOURCE = 2 * 1024 * 1024
MAX_MODULES = 8
MAX_CANDIDATES = 512
VERSION = "4.36.0-rc2"


def require(ok, message):
    if not ok:
        raise ValueError(message)


def unique(pairs):
    obj = {}
    for key, value in pairs:
        require(key not in obj, "duplicate request key: " + key)
        obj[key] = value
    return obj


def read_request(path):
    with path.open("rb") as stream:
        raw = stream.read(65537)
    require(len(raw) <= 65536, "request exceeds 64 KiB")
    request = json.loads(raw.decode("utf-8"), object_pairs_hook=unique)
    require(isinstance(request, dict), "request must be an object")
    return request


def git(root, *args):
    return subprocess.check_output(["git", *args], cwd=root, timeout=120)


def plan(root, request, *, lean="lean", fetch_missing=False):
    required = {"revision", "target"}
    optional = {"declarations", "allowed_axioms", "expected_statements", "statement_subset", "declaration_modules", "inventory"}
    require(required <= request.keys() <= required | optional
            and (("declarations" in request) != ("inventory" in request)),
            "target request needs revision, target and declarations OR inventory")
    if "inventory" in request:
        require(set(request) == required | {"inventory"}, "inventory cannot be combined with named/strict audit settings")
    rev, target = request["revision"], request["target"]
    require(isinstance(rev, str) and SHA.fullmatch(rev), "revision must be one full lowercase commit SHA")
    require(isinstance(target, dict) and set(target) == {"source", "blob"}, "target requires exact source and blob")
    source, blob = target["source"], target["blob"]
    require(isinstance(source, str) and len(source) <= 1024 and SOURCE.fullmatch(source)
            and isinstance(blob, str) and SHA.fullmatch(blob), "invalid target path or blob pin")
    try:
        kind = git(root, "cat-file", "-t", rev)
    except subprocess.CalledProcessError:
        if not fetch_missing:
            raise
        git(root, "fetch", "--no-tags", "--depth=1", "origin", rev)
        kind = git(root, "cat-file", "-t", rev)
    require(kind == b"commit\n", "revision is not a commit")
    dossier = "/".join(source.split("/")[:2])
    by_name, by_path = {}, {}
    for record in git(root, "ls-tree", "-r", "-z", rev, "--", dossier).split(b"\0"):
        if not record:
            continue
        header, path_bytes = record.split(b"\t", 1)
        path = path_bytes.decode("utf-8", errors="surrogateescape")
        if not path.endswith((".lean", ".lean.gz")):
            continue
        name = Path(path[:-3] if path.endswith(".lean.gz") else path).stem
        if not MODULE.fullmatch(name):
            continue  # the existing flat-bundle audit cannot represent these names
        mode, kind, oid = header.decode("ascii").split()
        entry = dict(source=path, blob=oid, module=name, ordinary=mode in {"100644", "100755"}
                     and kind == "blob" and len(path) <= 1024 and SOURCE.fullmatch(path) is not None)
        by_name.setdefault(name, []).append(entry)
        by_path[path] = entry
        require(len(by_path) <= MAX_CANDIDATES, "too many Lean candidates in dossier; supply explicit modules")
    initial = by_path.get(source)
    require(initial is not None and initial["ordinary"] and initial["blob"] == blob,
            "target not ordinary/tracked or target blob differs at revision")
    exe = shutil.which(lean)
    require(exe is not None, "Lean executable not found")
    exe = os.path.abspath(exe)
    env = {k: v for k, v in os.environ.items() if not k.startswith("LEAN_")}
    version = subprocess.check_output([exe, "--version"], env=env, text=True, timeout=15).strip()
    require(f"(version {VERSION}," in version, "unexpected Lean version: " + version)
    lib = Path(subprocess.check_output([exe, "--print-libdir"], env=env, text=True, timeout=15).strip()).resolve()
    require(lib.is_dir(), "missing official Lean library directory")
    # --deps invokes Lean's actual header parser and resolves module names to
    # paths, but does not load their contents or elaborate the body. Stubs exist
    # ONLY in this temporary planning directory, never in the audit directory.
    with tempfile.TemporaryDirectory(prefix="sniper-lean-plan-") as temp:
        work = Path(temp).resolve()
        stubs = work / "stubs"
        stubs.mkdir()
        for name in by_name:
            if name not in RESERVED and not (lib / (name + ".olean")).exists():
                (stubs / (name + ".olean")).touch()
        env["LEAN_PATH"] = str(stubs)
        order, graph, visiting, done = [], {}, set(), set()
        total = stored_total = 0

        def visit(name):
            nonlocal total, stored_total
            require(name not in visiting, "cyclic local Lean imports: " + name)
            if name in done:
                return
            entries = by_name.get(name, [])
            require(len(entries) == 1, "ambiguous or missing flat module " + name + ": " + ", ".join(e["source"] for e in entries))
            entry = entries[0]
            require(entry["ordinary"] and name not in RESERVED and not (lib / (name + ".olean")).exists(),
                    "unsupported or shadowing local module: " + entry["source"])
            require(len(visiting) + len(done) < MAX_MODULES, "closure exceeds eight modules; use a different reproduction route")
            size = int(git(root, "cat-file", "-s", entry["blob"]))
            compressed = entry["source"].endswith(".lean.gz")
            stored_total += size
            require(size <= (MAX_GZIP_ARCHIVE if compressed else MAX_SOURCE)
                    and stored_total <= MAX_GZIP_ARCHIVE, "closure exceeds stored-byte limit")
            data = git(root, "cat-file", "blob", entry["blob"])
            actual = hashlib.sha1(f"blob {len(data)}\0".encode() + data).hexdigest()
            require(len(data) == size and actual == entry["blob"], "invalid source bytes: " + entry["source"])
            if compressed:
                data, _ = decode_gzip_source(data, entry["blob"])
            else:
                require(b"\0" not in data and not data.startswith(b"version https://git-lfs.github.com/spec/v1\n"),
                        "invalid source bytes: " + entry["source"])
                data.decode("utf-8")
            total += len(data)
            require(total <= MAX_SOURCE, "closure exceeds aggregate 2 MiB decoded limit")
            src = work / (name + ".lean")
            src.write_bytes(data)
            result = subprocess.run([exe, "--deps", str(src)], cwd=work, env=env,
                                    capture_output=True, text=True, timeout=30)
            require(result.returncode == 0, "Lean header/dependency resolution failed for " + entry["source"] + ": " + (result.stderr + result.stdout)[:2000])
            deps = []
            for line in result.stdout.splitlines():
                dep = Path(line).resolve()
                if dep.parent == stubs and dep.suffix == ".olean":
                    if dep.stem not in deps:
                        deps.append(dep.stem)
                elif dep.is_relative_to(lib) and dep.suffix == ".olean" and dep.is_file():
                    # Reject a repository source that would collide with a flat library import.
                    if dep.parent == lib and dep.stem not in RESERVED:
                        require(dep.stem not in by_name, "local module shadows official import: " + dep.stem)
                else:
                    raise ValueError("unexpected dependency path: " + line[:200])
            visiting.add(name)
            graph[name] = deps
            for child in deps:
                visit(child)
            visiting.remove(name)
            done.add(name)
            order.append({k: entry[k] for k in ("source", "blob")})

        visit(initial["module"])
    require(len(order) >= 2, "target has no local module dependencies; use the standalone exact-pinned audit")
    normalized = {k: v for k, v in request.items() if k != "target"}
    normalized["modules"] = order
    return normalized, dict(revision=rev, target=source, lean_version=version, local_dependencies=graph,
                            source_bytes=total, stored_source_bytes=stored_total, status="planned-not-compiled")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--request", type=Path, required=True)
    parser.add_argument("--out", type=Path)
    parser.add_argument("--graph", type=Path)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument("--lean", default="lean")
    parser.add_argument("--fetch-missing", action="store_true")
    parser.add_argument("--is-target", action="store_true", help="exit 0 for target form, 1 for explicit form")
    args = parser.parse_args()
    try:
        request = read_request(args.request)
        if args.is_target:
            return int("target" not in request)
        require(args.out is not None and args.graph is not None, "--out and --graph required")
        normalized, graph = plan(args.root, request, lean=args.lean, fetch_missing=args.fetch_missing)
        args.out.write_text(json.dumps(normalized, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        args.graph.write_text(json.dumps(graph, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        print(json.dumps(graph, ensure_ascii=False))
    except (ValueError, OSError, subprocess.SubprocessError) as exc:
        parser.error(str(exc))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
