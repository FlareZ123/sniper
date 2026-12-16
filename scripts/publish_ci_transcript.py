#!/usr/bin/env python3
"""Publish one CI transcript with exact input/output guards and non-force retries.

For problem-local intermediate evidence only, not research checkpoints.
"""
import argparse
import os
from pathlib import Path, PurePosixPath
import re
import stat
import subprocess
import tempfile
import time

MAX_BYTES = 16 * 1024 * 1024
SHA = re.compile(r"[0-9a-f]{40}")


def git(*args, env=None, data=None, check=True):
    return subprocess.run(["git", *args], env=env, input=data,
                          stdout=subprocess.PIPE, stderr=subprocess.PIPE, check=check)


def value(*args, env=None, data=None):
    return git(*args, env=env, data=data).stdout.decode("ascii").strip()


def path_ok(path):
    parts = path.split("/")
    if (not path or any(p in ("", ".", "..", ".git") for p in parts)
            or any(ord(c) < 32 or ord(c) == 127 for c in path)
            or "\\" in path or str(PurePosixPath(path)) != path):
        raise ValueError(f"not a canonical repository path: {path!r}")
    return parts


def entry(rev, path):
    raw = git("--literal-pathspecs", "ls-tree", "--full-tree", "-z", rev, "--", path).stdout
    if not raw:
        return None
    rows = raw.rstrip(b"\0").split(b"\0")
    if len(rows) != 1:
        raise ValueError(f"ambiguous tree entry: {path}")
    meta, name = rows[0].split(b"\t", 1)
    if name != os.fsencode(path):
        raise ValueError(f"nonexact tree entry: {path}")
    return tuple(meta.decode("ascii").split())  # mode, object type, object ID


def publish(base, branch, guards, output, source, message, attempts=8):
    if (not SHA.fullmatch(base) or value("rev-parse", "--verify", "HEAD^{commit}") != base
            or value("rev-parse", "--show-prefix")):
        raise ValueError("run from repository root with the exact checked-out commit SHA")
    ref = "refs/heads/" + branch
    git("check-ref-format", ref)
    parts = path_ok(output)
    if len(parts) < 4 or parts[0] != "problems" or parts[2] != "im-results":
        raise ValueError("output must be a problem-local im-results file")
    if not guards or len(set(guards)) != len(guards) or output in guards:
        raise ValueError("supply distinct input guards, excluding the output")
    pins = {}
    for path in guards:
        path_ok(path)
        pin = entry(base, path)
        if pin is None:
            raise ValueError(f"input absent at base: {path}")
        if output.startswith(path + "/"):
            raise ValueError(f"input guard contains output: {path}")
        pins[path] = pin
    before = entry(base, output)
    if before and before[:2] != ("100644", "blob"):
        raise ValueError("existing output must be an ordinary nonexecutable file")
    source = Path(source)
    if not stat.S_ISREG(source.lstat().st_mode):
        raise ValueError("transcript must be a regular file, not a symlink")
    with source.open("rb") as f:
        contents = f.read(MAX_BYTES + 1)
    if len(contents) > MAX_BYTES:
        raise ValueError("transcript exceeds 16 MiB; retain the workflow artifact")
    blob = value("hash-object", "-w", "--stdin", data=contents)
    desired = ("100644", "blob", blob)
    provenance = "CI transcript base: " + base + "\n" + "\n".join(
        f"Input: {pin[0]} {pin[2]} {path}" for path, pin in pins.items()
    ) + f"\nOutput: {blob} {output}"
    for attempt in range(attempts):
        fetch = git("fetch", "--no-tags", "--depth=1", "origin", ref, check=False)
        if fetch.returncode == 0:
            head = value("rev-parse", "--verify", "FETCH_HEAD^{commit}")
            for path, pin in pins.items():
                current = entry(head, path)
                if current != pin:
                    raise ValueError(f"input changed at {head}: {path}: {pin} -> {current}; retain artifact")
            current = entry(head, output)
            if current == desired:
                print(f"CI_TRANSCRIPT_ALREADY_PRESENT {head} {blob}")
                return head
            if current != before:
                raise ValueError(f"output changed at {head}: {output}; retain artifact")
            # Never touch the runner's checkout or real index, including sparse checkouts.
            with tempfile.TemporaryDirectory(prefix="ci-transcript-index-") as temp:
                env = dict(os.environ, GIT_INDEX_FILE=str(Path(temp) / "index"))
                opts = ("-c", "core.sparseCheckout=false", "-c", "index.sparse=false")
                git(*opts, "read-tree", head, env=env)
                git(*opts, "update-index", "--add", "--cacheinfo", f"100644,{blob},{output}", env=env)
                tree = value(*opts, "write-tree", env=env)
            commit = value("commit-tree", tree, "-p", head, "-m", message, "-m", provenance)
            push = git("push", "origin", commit + ":" + ref, check=False)
            if push.returncode == 0:
                print(f"CI_TRANSCRIPT_PUBLISHED {commit} {blob}")
                return commit
            failure = push
        else:
            failure = fetch
        print(f"CI_TRANSCRIPT_RETRY {attempt + 1}/{attempts}: "
              + failure.stderr.decode("utf-8", "replace")[-2000:], flush=True)
        if attempt + 1 < attempts:
            time.sleep(min(2 ** attempt, 15))
    raise ValueError("transcript publication exhausted retries; retain workflow artifact")


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--base", required=True)
    p.add_argument("--branch", required=True)
    p.add_argument("--guard", action="append", required=True)
    p.add_argument("--output", required=True)
    p.add_argument("--file", required=True)
    p.add_argument("--message", required=True)
    a = p.parse_args()
    try:
        publish(a.base, a.branch, a.guard, a.output, a.file, a.message)
    except (ValueError, OSError, subprocess.CalledProcessError) as e:
        if isinstance(e, subprocess.CalledProcessError):
            print(e.stderr.decode("utf-8", "replace")[-2000:])
        p.exit(1, f"CI_TRANSCRIPT_REFUSED: {e}\n")


if __name__ == "__main__":
    main()
