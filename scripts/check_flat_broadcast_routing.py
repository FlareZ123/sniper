#!/usr/bin/env python3
"""Verify an exact-blob flat broadcast migration at two Git revisions."""
import argparse
import datetime
import json
import re
import subprocess
from pathlib import Path

ROOT = "communications/broadcast/"
STAMP = re.compile(
    r"(?P<year>\d{4})-?(?P<month>\d{2})-?(?P<day>\d{2})T"
    r"(?P<hour>[01]\d|2[0-3])(?P<minute>[0-5]\d)"
    r"(?:[0-5]\d)?Z[-_].+\.md\Z"
)
SHA = re.compile(r"[0-9a-f]{40}\Z")


def git(*args):
    return subprocess.check_output(["git", *args])


def entry(rev, path):
    raw = git("ls-tree", "-z", rev, "--", path)
    if not raw:
        return None
    meta, name = raw.rstrip(b"\0").split(b"\t", 1)
    if name.decode("utf-8") != path:
        raise ValueError(f"unexpected tree entry for {path}")
    mode, kind, sha = meta.decode("ascii").split()
    return mode, kind, sha


def verify(manifest, revision):
    source = manifest["sourceRevision"]
    if not SHA.fullmatch(source):
        raise ValueError("sourceRevision must be a full Git SHA")
    revision = git("rev-parse", "--verify", revision + "^{commit}").decode().strip()
    records = manifest["records"]
    if not records or manifest["removedFlatPaths"] != len(records):
        raise ValueError("route count mismatch")
    sources, targets = set(), set()
    for row in records:
        old, new = row["sourcePath"], row["targetPath"]
        if not old.startswith(ROOT):
            raise ValueError(f"non-broadcast source: {old}")
        name = old[len(ROOT):]
        match = STAMP.fullmatch(name)
        if "/" in name or not match:
            raise ValueError(f"not a strict UTC-Z flat notice: {old}")
        year, month, day, hour = (match[k] for k in ("year", "month", "day", "hour"))
        datetime.date(int(year), int(month), int(day))
        expected = f"{ROOT}{year}/{month}/{day}/{hour}/{name}"
        if new != expected or old in sources or new in targets:
            raise ValueError(f"noncanonical or duplicate route: {old} -> {new}")
        sources.add(old)
        targets.add(new)
        sha = row["sourceBlob"]
        if not SHA.fullmatch(sha) or row["targetBlob"] != sha or row["mode"] != "100644":
            raise ValueError(f"not an exact regular-file move: {old}")
        pin = ("100644", "blob", sha)
        if entry(source, old) != pin or entry(source, new) is not None:
            raise ValueError(f"source pin or destination vacancy mismatch: {old}")
        if entry(revision, old) is not None or entry(revision, new) != pin:
            raise ValueError(f"checkpoint route mismatch: {new}")
    print(f"PASS: {len(records)} exact-blob flat routes at {revision}; source {source}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("manifest", type=Path)
    parser.add_argument("--revision", default="HEAD")
    args = parser.parse_args()
    verify(json.loads(args.manifest.read_text(encoding="utf-8")), args.revision)
