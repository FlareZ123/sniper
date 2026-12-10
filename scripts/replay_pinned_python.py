#!/usr/bin/env python3
"""Replay trusted, tracked Python certificates at an exact Git revision."""
import argparse
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import re
import shutil
import signal
import subprocess
import sys
import time

SHA = re.compile(r"[0-9a-f]{40}")


FAILURE_TAIL_BYTES = 2048


def failure_log_tail(log):
    """Return a bounded literal tail without loading a potentially large log."""
    with log.open("rb") as stream:
        stream.seek(0, os.SEEK_END)
        size = stream.tell()
        stream.seek(max(0, size - FAILURE_TAIL_BYTES))
        data = stream.read(FAILURE_TAIL_BYTES)
    return size, data


def show_failure_log(i, case, log):
    """One escaped line per failed case; raw output stays in the artifact."""
    try:
        size, data = failure_log_tail(log)
    except OSError as error:
        print(f"case {i} failure log unavailable: {ascii(str(error))}", flush=True)
        return
    preview = ascii(data.decode("utf-8", errors="backslashreplace"))
    print(f"case {i} {case['status']} (exit={case['exit_code']}, "
          f"{case['seconds']}s) output tail ({len(data)}/{size} bytes, escaped): "
          f"{preview}", flush=True)


def require(condition, message):
    if not condition:
        raise ValueError(message)


def git(repo, *args):
    return subprocess.check_output(["git", "-C", str(repo), "--literal-pathspecs", *args])


def tracked(repo, rev, path, blob):
    require(isinstance(path, str) and path and "\0" not in path, "Invalid path")
    p = PurePosixPath(path)
    require(not p.is_absolute() and p.as_posix() == path and ".." not in p.parts, "Noncanonical path: " + path)
    require(isinstance(blob, str) and SHA.fullmatch(blob), "Full blob SHA required: " + path)
    entry = git(repo, "ls-tree", "-z", rev, "--", path)
    require(entry in [f"{m} blob {blob}\t{path}\0".encode() for m in ("100644", "100755")], "Wrong or nonregular tracked blob: " + path)
    local = repo / path
    require(local.is_file() and local.resolve() == local, "Missing or symlinked path: " + path)
    actual = git(repo, "hash-object", "--no-filters", "--", path).decode().strip()
    require(actual == blob, "Working bytes differ: " + path)
    return local


def clean(repo):
    return not git(repo, "status", "--porcelain", "--untracked-files=all", "--ignored=matching")


def write_manifest(out, report):
    temp = out / "manifest.tmp"
    temp.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    temp.replace(out / "manifest.json")


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def lean_toolchain_info():
    """Record the available pinned release; CI verifies its full archive checksum."""
    executables = {}
    for name in ("lean", "cadical"):
        found = shutil.which(name)
        require(found is not None, f"Missing {name} on PATH; use the pinned Lean distribution")
        path = Path(found).resolve()
        require(path.is_file(), f"Not a regular executable: {path}")
        version = subprocess.check_output([str(path), "--version"], text=True, timeout=15).strip()
        executables[name] = dict(path=str(path), version=version, sha256=digest(path))
    lean, cadical = executables["lean"], executables["cadical"]
    require(Path(lean["path"]).parent == Path(cadical["path"]).parent,
            "Lean and CaDiCaL must resolve to the same distribution bin directory")
    require(lean["version"].startswith("Lean (version 4.36.0-rc2, ") and
            "commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a," in lean["version"],
            "Wrong Lean release or source commit")
    require(cadical["version"] == "2.1.2", "Wrong bundled CaDiCaL version")
    return executables


def replay(repo, rev, spec, out, *, with_lean=False):
    repo, out = repo.resolve(), out.resolve()
    require(SHA.fullmatch(rev), "Full commit SHA required")
    require(git(repo, "rev-parse", "HEAD").decode().strip() == rev, "Checkout is not requested revision")
    require(Path(os.fsdecode(git(repo, "rev-parse", "--show-toplevel").rstrip(b"\n"))) == repo, "Use the Git repository root")
    require(clean(repo), "Checkout contains modified, untracked or ignored files")
    require(repo not in out.parents and out != repo, "Output must be outside checkout")
    require(isinstance(spec, list) and 1 <= len(spec) <= 8, "Specify 1–8 cases")
    cases = []
    for case in spec:
        require(isinstance(case, dict) and set(case) <= {"source", "blob", "args", "cwd", "timeout", "dependencies"}, "Invalid case keys")
        path, blob = case.get("source"), case.get("blob")
        source = tracked(repo, rev, path, blob)
        parts = PurePosixPath(path).parts
        require(source.suffix == ".py" and (parts[0] == "sims" or (len(parts) >= 4 and parts[0] == "problems" and parts[2] in {"sims", "im-results", "results"})), "Not a supported research Python source: " + path)
        args, cwd, timeout, deps = case.get("args", []), case.get("cwd", "root"), case.get("timeout", 120), case.get("dependencies", {})
        require(isinstance(args, list) and len(args) <= 64 and all(isinstance(a, str) and len(a) <= 4096 and "\0" not in a for a in args), "Invalid argv")
        require(cwd in ("root", "source"), "cwd must be root or source")
        require(type(timeout) is int and 1 <= timeout <= 900, "timeout must be 1–900 seconds")
        require(isinstance(deps, dict) and len(deps) <= 32, "Invalid dependencies")
        for p, sha in deps.items():
            tracked(repo, rev, p, sha)
        cases.append(dict(source=path, blob=blob, args=args, cwd=cwd, timeout=timeout, dependencies=deps, status="not-run"))
    require(sum(c["timeout"] for c in cases) <= 3000, "Total timeout exceeds 3000 seconds")
    toolchain = lean_toolchain_info() if with_lean else None
    out.mkdir(parents=True, exist_ok=False)
    report = dict(schema=1, revision=rev, python=sys.version, cases=cases)
    if toolchain is not None:
        report["available_lean_toolchain"] = toolchain
    write_manifest(out, report)
    for i, case in enumerate(cases, 1):
        source = tracked(repo, rev, case["source"], case["blob"])
        for p, sha in case["dependencies"].items():
            tracked(repo, rev, p, sha)
        folder = out / f"case-{i:02d}"
        folder.mkdir()
        log = folder / "output.log"
        env = dict(os.environ, SNIPER_REPLAY_OUT=str(folder))
        case.update(status="running", log=str(log.relative_to(out)))
        write_manifest(out, report)
        start = time.monotonic()
        with log.open("wb") as stream:
            proc = subprocess.Popen([sys.executable, "-E", "-s", "-B", "-u", str(source), *case["args"]], cwd=repo if case["cwd"] == "root" else source.parent, env=env, stdout=stream, stderr=subprocess.STDOUT, start_new_session=True)
            try:
                code = proc.wait(timeout=case["timeout"])
                status = "pass" if code == 0 else "fail"
            except subprocess.TimeoutExpired:
                code, status = None, "timeout"
            finally:
                # Clean up descendants in the original process group, including on timeout.
                try:
                    os.killpg(proc.pid, signal.SIGKILL)
                except ProcessLookupError:
                    pass
                proc.wait()
        case.update(status=status, exit_code=code, seconds=round(time.monotonic()-start, 3), log_sha256=digest(log))
        if not clean(repo):
            case["execution_status"] = case["status"]
            case["status"] = "dirty-checkout"
        write_manifest(out, report)
        print(f"case {i}: {case['status']}", flush=True)
        if case["status"] != "pass":
            show_failure_log(i, case, log)
        if case["status"] == "dirty-checkout":
            break
    return 0 if all(c["status"] == "pass" for c in cases) else 1


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo", required=True, type=Path)
    parser.add_argument("--revision", required=True)
    parser.add_argument("--spec", required=True, type=Path, help="JSON array of exact replay cases")
    parser.add_argument("--out", required=True, type=Path)
    parser.add_argument("--with-lean", action="store_true", help="Require and record the pinned Lean/CaDiCaL tools on PATH")
    a = parser.parse_args()
    try:
        return replay(a.repo, a.revision, json.loads(a.spec.read_text(encoding="utf-8")), a.out, with_lean=a.with_lean)
    except (ValueError, OSError, subprocess.SubprocessError) as error:
        print(f"Replay error: {error}", file=sys.stderr)
        return 2


if __name__ == "__main__":
    sys.exit(main())
