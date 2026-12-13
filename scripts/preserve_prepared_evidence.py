#!/usr/bin/env python3
"""Archive exact prepared-checkpoint proof objects under an active Organizer lease.

No checkout of prepared contents, canonical research changes, or promotion.
The Git tree transaction is rebuilt against fresh main after every lost push.
"""
import argparse
import datetime as dt
import json
import os
import re
import subprocess
import tempfile
import time
from pathlib import Path

SHA = re.compile(r"[0-9a-f]{40}")
SLUG = re.compile(r"[a-z0-9][a-z0-9-]*")
SAFE = re.compile(r"[A-Za-z0-9_.-]+")
LEASE_PATH = "agents/organizer/.lease.json"
INDEX = "recovery/README.md"
MARKER = b"|---|---|---|\n"
SCHEMA = "prepared-checkpoint-evidence-v1"
REPO = "https://github.com/FlareZ123/sniper"
DIRS = {"im-results", "results", "sims", "workplace", "resources", "formal"}
ORDINARY = {"100644", "100755"}


def require(ok, message):
    if not ok:
        raise ValueError(message)


def git(*args, data=None, env=None, check=True):
    p = subprocess.run(["git", *args], input=data, capture_output=True, env=env)
    if check and p.returncode:
        raise RuntimeError(f"git {args[0]}: {p.stderr.decode(errors='replace')}")
    return p


def out(*args, **kw):
    return git(*args, **kw).stdout.decode("ascii").strip()


def unique_object(pairs):
    result = {}
    for key, value in pairs:
        require(key not in result, "Duplicate JSON key: " + key)
        result[key] = value
    return result


def decode(raw):
    return json.loads(raw, object_pairs_hook=unique_object)


def oid(value):
    return isinstance(value, str) and SHA.fullmatch(value) is not None


def evidence_path(path):
    if not isinstance(path, str) or len(path) > 1024:
        return False
    parts = path.split("/")
    return (4 <= len(parts) <= 20 and parts[0] == "problems"
            and SLUG.fullmatch(parts[1]) and parts[2] in DIRS
            and all(SAFE.fullmatch(x) and x.lower() not in {".", "..", ".git"}
                    for x in parts))


def label(value, maximum):
    return (isinstance(value, str) and 0 < len(value) <= maximum
            and all(ord(ch) >= 32 and ch not in "|[]" for ch in value))


def validate_packets(packets):
    require(isinstance(packets, list) and 1 <= len(packets) <= 4,
            "Require 1-4 packet descriptions")
    seen = set()
    for p in packets:
        require(isinstance(p, dict) and set(p) == {
            "prepared", "pins", "failed_run", "label", "summary"}, "Invalid packet fields")
        require(oid(p["prepared"]) and p["prepared"] not in seen,
                "Invalid or duplicate prepared commit")
        seen.add(p["prepared"])
        pins = p["pins"]
        require(isinstance(pins, dict) and 1 <= len(pins) <= 12,
                "Require 1-12 exact evidence pins per packet")
        require(all(evidence_path(k) and oid(v) for k, v in pins.items()),
                "Unsupported evidence path or blob pin")
        require(len({k.split("/")[1] for k in pins}) == 1, "Use one dossier per packet")
        require(type(p["failed_run"]) is int and p["failed_run"] > 0, "Invalid run ID")
        require(label(p["label"], 180) and label(p["summary"], 1600),
                "Invalid Markdown label or summary")
    return packets


def entry(ref, path):
    raw = git("ls-tree", "-z", ref, "--", path).stdout
    if not raw:
        return None
    require(raw.endswith(b"\0") and raw.count(b"\0") == 1, "Ambiguous path: " + path)
    meta, name = raw[:-1].split(b"\t", 1)
    mode, kind, sha = meta.decode("ascii").split()
    require(name.decode("utf-8") == path and oid(sha), "Invalid tree entry: " + path)
    result = {"sha": sha, "type": kind, "mode": mode}
    if kind == "blob":
        result["bytes"] = int(out("cat-file", "-s", sha))
    return result


def ordinary(e):
    return e is not None and e["type"] == "blob" and e["mode"] in ORDINARY


def blocked_ancestor(ref, path):
    parts = path.split("/")
    for i in range(1, len(parts)):
        e = entry(ref, "/".join(parts[:i]))
        if e is None:
            return None
        if e["type"] != "tree" or e["mode"] != "040000":
            return e
    return None


def read(ref, path):
    return git("show", f"{ref}:{path}").stdout


def parent_of(prepared):
    raw = git("cat-file", "commit", prepared).stdout.split(b"\n\n", 1)[0]
    parents = [l[7:].decode("ascii") for l in raw.splitlines() if l.startswith(b"parent ")]
    require(len(parents) == 1 and oid(parents[0]), "Prepared commit must have one parent")
    require(out("cat-file", "-t", parents[0]) == "commit", "Prepared parent unavailable")
    return parents[0]


def validate_lease(head, lease, now=None):
    require(isinstance(lease, dict) and set(lease) == {"run_id", "claimed_at"}
            and isinstance(lease["run_id"], str) and lease["run_id"]
            and isinstance(lease["claimed_at"], str), "Invalid Organizer lease input")
    require(ordinary(entry(head, LEASE_PATH)) and decode(read(head, LEASE_PATH)) == lease,
            "Organizer lease changed or absent")
    stamp = dt.datetime.fromisoformat(lease["claimed_at"].replace("Z", "+00:00"))
    require(stamp.tzinfo is not None, "Lease timestamp must be timezone aware")
    now = now or dt.datetime.now(dt.timezone.utc)
    age = (now - stamp).total_seconds()
    require(0 <= age < 6000, "Organizer lease is future-dated or expired")


def hash_blob(data):
    return out("hash-object", "-w", "--stdin", data=data)


def index_row(p, slug):
    prepared = p["prepared"]
    return (f"| [{p['label']}](prepared-checkpoints/{prepared}/MANIFEST.json) | "
            f"[Dossier](../problems/{slug}/README.md), "
            f"[rejected run]({REPO}/actions/runs/{p['failed_run']}), "
            f"[prepared commit]({REPO}/commit/{prepared}) | {p['summary']} |\n").encode()


def plan(head, packets, lease, now=None):
    validate_lease(head, lease, now)
    require(ordinary(entry(head, INDEX)), "Recovery index missing or nonordinary")
    old_index = read(head, INDEX)
    require(old_index.count(MARKER) == 1, "Recovery index table marker changed")
    edits, rows = {}, []
    for p in validate_packets(packets):
        prepared = p["prepared"]
        parent = parent_of(prepared)
        slug = next(iter(p["pins"])).split("/")[1]
        root = f"recovery/prepared-checkpoints/{prepared}"
        manifest_path = root + "/MANIFEST.json"
        index_link = f"](prepared-checkpoints/{prepared}/MANIFEST.json)".encode()
        entries, copies = [], {}
        for source, pin in sorted(p["pins"].items()):
            a, b, c = entry(parent, source), entry(head, source), entry(prepared, source)
            require(ordinary(c) and c["sha"] == pin, "Prepared ordinary-file pin mismatch: " + source)
            require(not blocked_ancestor(parent, source) and (a is None or ordinary(a)),
                    "Prepared source replaces nonordinary path: " + source)
            require(not a or a["sha"] != pin, "Source unchanged from prepared parent: " + source)
            blocked = blocked_ancestor(head, source)
            relation = ("already-live" if ordinary(b) and b["sha"] == pin else
                        "live-ancestor-blocked" if blocked else "live-different" if b else "live-absent")
            dest = None if relation == "already-live" else root + "/" + source
            if dest:
                copies[dest] = pin
            entries.append({"source": source, "parent": a, "prepared": c, "live": b,
                            "liveBlocked": blocked, "relation": relation, "destination": dest})
        if entry(head, root):
            # Reconcile a previously successful/ambiguous push, never overwrite.
            require(ordinary(entry(head, manifest_path)) and old_index.count(index_link) == 1,
                    "Occupied or unindexed archive: " + root)
            manifest = decode(read(head, manifest_path))
            require(manifest.get("schema") == SCHEMA and manifest.get("prepared") == prepared
                    and manifest.get("parent") == parent, "Existing manifest differs: " + root)
            prior = {e["source"]: e for e in manifest["entries"]}
            for source, pin in p["pins"].items():
                e = prior.get(source)
                require(e and e["prepared"]["sha"] == pin, "Existing packet lacks selected pin: " + source)
                canonical = entry(head, source)
                archived = entry(head, root + "/" + source)
                require(ordinary(canonical) and canonical["sha"] == pin or
                        ordinary(archived) and archived["mode"] == "100644" and archived["sha"] == pin,
                        "Existing packet has incomplete exact coverage: " + source)
            print("ALREADY_ARCHIVED", root, flush=True)
            continue
        require(not blocked_ancestor(head, root) and index_link not in old_index,
                "Archive ancestor blocked or stale index entry: " + root)
        if not copies:
            print("ALREADY_LIVE", prepared, flush=True)
            continue
        manifest = {"schema": SCHEMA, "prepared": prepared, "parent": parent,
                    "observedLive": head, "entries": entries,
                    "note": "Exact selected author evidence only; not a published checkpoint, proof review, or change of status. Archived files are inert, with original modes recorded. Reconcile against current dependencies before any canonical integration."}
        edits.update(copies)
        edits[manifest_path] = hash_blob((json.dumps(manifest, indent=2) + "\n").encode())
        rows.append(index_row(p, slug))
    if rows:
        edits[INDEX] = hash_blob(old_index.replace(MARKER, MARKER + b"".join(rows), 1))
    return edits


def build_tree(head, edits):
    require(edits and INDEX in edits, "Empty or unindexed archive transaction")
    with tempfile.TemporaryDirectory() as td:
        env = dict(os.environ, GIT_INDEX_FILE=str(Path(td) / "index"))
        git("read-tree", head, env=env)
        payload = "".join(f"100644 {sha}\t{path}\n" for path, sha in sorted(edits.items())).encode()
        # Explicitly materialize and validate replacement blobs. Inherited
        # entries remain lazy in a partial clone.
        for sha in set(edits.values()):
            require(out("cat-file", "-t", sha) == "blob", "Non-blob replacement")
        git("update-index", "--index-info", data=payload, env=env)
        tree = out("write-tree", "--missing-ok", env=env)
    raw = git("diff-tree", "--no-commit-id", "--name-status", "-r", "--no-renames", "-z",
              head, tree).stdout.split(b"\0")
    require(raw.pop() == b"" and len(raw) % 2 == 0, "Malformed tree delta")
    actual = {raw[i+1].decode(): raw[i].decode() for i in range(0, len(raw), 2)}
    expected = {p: "M" if p == INDEX else "A" for p in edits}
    require(actual == expected, "Unexpected tree delta: " + repr(actual))
    for path, sha in edits.items():
        e = entry(tree, path)
        require(ordinary(e) and e["mode"] == "100644" and e["sha"] == sha,
                "Unexpected staged pin: " + path)
    return tree


def fetch_main():
    git("fetch", "--no-tags", "--depth=1", "--filter=blob:none", "origin",
        "+refs/heads/main:refs/remotes/origin/main")
    return out("rev-parse", "refs/remotes/origin/main")


def publish(packets, lease):
    validate_packets(packets)
    for p in packets:
        git("fetch", "--no-tags", "--depth=2", "--filter=blob:none", "origin", p["prepared"])
        parent_of(p["prepared"])
    for attempt in range(1, 13):
        head = fetch_main()
        edits = plan(head, packets, lease)
        if not edits:
            print("NO_NEW_ARCHIVE", head, flush=True)
            return
        tree = build_tree(head, edits)
        commit = out("commit-tree", tree, "-p", head, "-m",
                     "Organizer: preserve exact rejected research evidence")
        print("PREPARED_ARCHIVE", commit, "BASE", head, flush=True)
        push = git("push", "origin", commit + ":refs/heads/main", check=False)
        if push.returncode == 0:
            print("PUSHED", commit, flush=True)
            live = fetch_main()
            for path, sha in edits.items():
                if path == INDEX:
                    continue  # unrelated subsequent index additions are allowed
                e = entry(live, path)
                require(ordinary(e) and e["sha"] == sha and e["mode"] == "100644",
                        "Published exact object absent: " + path)
            index = read(live, INDEX)
            for path in edits:
                if path.endswith("/MANIFEST.json"):
                    require(index.count(("](" + path.removeprefix("recovery/") + ")").encode()) == 1,
                            "Published archive not uniquely indexed: " + path)
            print("VERIFIED", commit, "AT", live, flush=True)
            return
        print("PUSH_REJECTED", attempt, push.stderr.decode(errors="replace")[-2000:], flush=True)
        time.sleep(min(attempt, 5))
    raise RuntimeError("Archive publication lost all 12 non-force attempts; no force push")


def self_test():
    cwd = os.getcwd()
    with tempfile.TemporaryDirectory() as td:
        os.chdir(td)
        try:
            git("init", "-q")
            git("config", "user.name", "test")
            git("config", "user.email", "test@example.invalid")
            now = dt.datetime(2026, 12, 13, 9, 0, tzinfo=dt.timezone.utc)
            lease = {"run_id": "test", "claimed_at": now.isoformat()}
            Path(LEASE_PATH).parent.mkdir(parents=True)
            Path(LEASE_PATH).write_text(json.dumps(lease))
            Path(INDEX).parent.mkdir(parents=True)
            Path(INDEX).write_bytes(b"# Recovery\n\n| Packet | Evidence | Disposition |\n" + MARKER)
            git("add", ".")
            git("commit", "-qm", "base")
            base = out("rev-parse", "HEAD")
            source = "problems/test/formal/source.lean.gz"
            Path(source).parent.mkdir(parents=True)
            Path(source).write_bytes(b"\x1f\x8b\x00\xff")
            git("add", ".")
            git("commit", "-qm", "prepared")
            prepared = out("rev-parse", "HEAD")
            pin = entry(prepared, source)["sha"]
            packets = [{"prepared": prepared, "pins": {source: pin}, "failed_run": 123,
                        "label": "Exact test evidence", "summary": "Author-level; no promotion."}]
            edits = plan(base, packets, lease, now)
            tree = build_tree(base, edits)
            dest = "recovery/prepared-checkpoints/" + prepared + "/" + source
            require(entry(tree, dest)["sha"] == pin and entry(tree, source) is None,
                    "Archive changed canonical path or binary pin")
            archived = out("commit-tree", tree, "-p", base, "-m", "archive")
            require(plan(archived, packets, lease, now) == {}, "Archive retry not idempotent")
            require(plan(prepared, packets, lease, now) == {}, "Already-live evidence copied")
            def reject(fn, phrase):
                try:
                    fn()
                except ValueError as exc:
                    require(phrase in str(exc), "Wrong rejection: " + str(exc))
                else:
                    raise AssertionError("Expected rejection: " + phrase)
            reject(lambda: plan(base, packets, {"run_id": "wrong", "claimed_at": lease["claimed_at"]}, now),
                   "lease changed")
            reject(lambda: plan(base, packets, lease, now + dt.timedelta(minutes=101)), "expired")
            reject(lambda: plan(base, [{**packets[0], "pins": {source: "0" * 40}}], lease, now), "pin mismatch")
            reject(lambda: validate_packets([{**packets[0], "pins": {"agents/agent1/memory.md": pin}}]), "Unsupported")
            reject(lambda: validate_packets([{**packets[0], "summary": "bad|row"}]), "Invalid Markdown")
            print("PASS: binary exact pin, no canonical change, index delta, idempotent retry, live skip, lease and input guards")
        finally:
            os.chdir(cwd)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--self-test", action="store_true")
    args = parser.parse_args()
    if args.self_test:
        self_test()
    else:
        publish(decode(os.environ["PACKETS"]), decode(os.environ["ORGANIZER_LEASE"]))


if __name__ == "__main__":
    main()
