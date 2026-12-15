#!/usr/bin/env python3
"""Read-only, exact-revision regression for the 15 December routing repair."""
import hashlib
import json
import posixpath
import re
import subprocess
import sys
from pathlib import Path, PurePosixPath

SUBJECT = "1abfc70cab0a0b1085ef07b28fbdd8dfe4010802"
MANIFEST = "docs/communication-routing/20261215/manifest.json"
MANIFEST_BLOB = "bd4cc7765922eb6074eefd481f3db3c693ce8520"
ROOT_NAMES = re.compile(r"^(?:problems|results|resources|communications|agents|scripts|docs|sims|recovery|workplace|\.github)/")
LINK = re.compile(r"\]\(((?:\.\.?/)*)([^\s)<>]+)(?=\s|\))")
IDENTITY = re.compile(r"(?:agent[1-9]\d*|director|critic|organizer)$")

def git(root, *args):
    return subprocess.check_output(["git", "-C", str(root), *args])

def oid(data):
    return hashlib.sha1(f"blob {len(data)}\0".encode("ascii") + data).hexdigest()

def listed(root, *paths):
    raw = git(root, "ls-tree", "-r", "-z", "--full-tree", "HEAD", "--", *paths)
    result = {}
    for entry in raw.split(b"\0"):
        if not entry:
            continue
        meta, name = entry.split(b"\t", 1)
        mode, kind, sha = meta.decode().split()
        result[name.decode()] = (mode, kind, sha)
    return result

def verify(root):
    assert git(root, "rev-parse", "HEAD").decode().strip() == SUBJECT
    manifest_bytes = (root / MANIFEST).read_bytes()
    assert oid(manifest_bytes) == MANIFEST_BLOB
    manifest = json.loads(manifest_bytes)
    rows = manifest["rows"]
    assert manifest["schema"] == 1 and len(rows) == 72
    mapping = {row["source"]: row["destination"] for row in rows}
    assert len(mapping) == len(set(mapping.values())) == 72
    assert sum(not p.startswith("communications/broadcast/") for p in mapping.values()) == 46
    assert sum(bool(row["original_archive"]) for row in rows) == 11
    blobs = listed(root, "communications", "agents/broadcast", "broadcast", "docs/communication-routing/20261215")
    checked_links = set()
    for row in rows:
        old, new = row["source"], row["destination"]
        assert old not in blobs, old
        assert blobs[new][2] == row["destination_sha"], new
        data = (root / new).read_bytes()
        assert oid(data) == row["destination_sha"], new
        archive = row["original_archive"]
        if archive is None:
            assert row["source_sha"] == row["destination_sha"], new
            continue
        assert blobs[archive][2] == row["source_sha"], archive
        original = (root / archive).read_bytes()
        assert oid(original) == row["source_sha"], archive
        text = data.decode("utf-8")
        if old.startswith("broadcast/"):
            heading, provenance, rest = text.split("\n\n", 2)
            assert provenance.startswith("Organizer routing correction:")
            assert row["source_revision"] in provenance and row["source_sha"] in provenance
            text = heading + "\n\n" + rest
        def rebase(match):
            lead, target = match.groups()
            if not (ROOT_NAMES.match(target) or target == "README.md"):
                return match.group()
            expected_target = mapping.get(target, target)
            replacement = "../" * (len(PurePosixPath(new).parts) - 1) + expected_target
            if replacement != lead + target:
                resolved = posixpath.normpath(posixpath.join(posixpath.dirname(new), replacement.split("#", 1)[0]))
                assert resolved == expected_target.split("#", 1)[0]
                checked_links.add(resolved)
            return "](" + replacement
        assert LINK.sub(rebase, original.decode("utf-8")) == text, new
    for target in sorted(checked_links):
        assert git(root, "ls-tree", "HEAD", "--", target).strip(), target
    # The sparse checkout contains all messages but not private agent state.
    # Check the complete tracked direct root and agent trees independently.
    root_entries = git(root, "ls-tree", "--name-only", "HEAD").decode().splitlines()
    assert not any(IDENTITY.fullmatch(x) for x in root_entries)
    agent_entries = git(root, "ls-tree", "--name-only", "HEAD:agents").decode().splitlines()
    assert all(IDENTITY.fullmatch(x) for x in agent_entries)
    print(f"PASS: {len(rows)} exact routed messages; 11 exact archived originals; {len(checked_links)} rebased targets exist; agent roots canonical")

if __name__ == "__main__":
    verify(Path(sys.argv[1]).resolve())
