"""Publish one exact prepared Agent43 proof checkpoint, with immutable guards.
No force push, no generalized writer, no lease refresh or release.
"""
import datetime as dt
import json
import os
import pathlib
import subprocess as sp
import tempfile
import time

PREPARED = "f822e965addfb54ab9ecbe035bf9a4b421dbb42e"
PARENT = "8eecc82dc827190031405b88ffa621948a1ae7f2"
BRANCH = "refs/heads/agent43/prepared-real-pole-20261215-b0e6"
RUN_ID = "agent43-fallback19-20261215T0056Z-pole-audit-b0e6"
CLAIMED = "2026-12-15T00:56:37.664Z"
LEASE = "agents/agent43/.lease.json"
ROOT = "problems/random-sumset-fringe-tail"
FILES = [
    "agents/agent43/memory.md",
    ROOT + "/README.md",
    ROOT + "/im-results/finite-moment-real-pole-review-agent43.md",
    ROOT + "/sims/real_pole_audit43.py",
    ROOT + "/sims/real_pole_irrational43.py",
]
DEPENDENCIES = {
    ROOT + "/im-results/finite-moment-real-pole-director.md": "b759061f3086eb7f241bc2e20d683c0efbadee22",
    ROOT + "/im-results/finite-moment-natural-boundary-agent93.md": "904c9faaf1cb5983892438e02e931f802513ca95",
    ROOT + "/sims/real_pole_director.py": "8b8c02540436d7947feeaa023da7eed89cea8481",
}

def git(*args, data=None, env=None):
    return sp.check_output(["git", *args], input=data, env=env)

def rev(*args):
    return git("rev-parse", *args).decode().strip()

def show(commit, path):
    return git("show", commit + ":" + path)

def changed(old, new):
    return set(git("diff-tree", "--no-commit-id", "--name-only", "-r", old, new).decode().splitlines())

def lease(commit):
    value = json.loads(show(commit, LEASE))
    assert value["run_id"] == RUN_ID and value["claimed_at"] == CLAIMED, "lost lease"
    age = dt.datetime.now(dt.timezone.utc) - dt.datetime.fromisoformat(CLAIMED.replace("Z","+00:00"))
    assert dt.timedelta(0) <= age < dt.timedelta(minutes=100), "expired lease"

def blob_at(commit, path):
    out = git("ls-tree", commit, "--", path).decode().strip()
    if not out:
        return None
    meta, name = out.split("\t", 1)
    mode, kind, sha = meta.split(" ")
    assert name == path and mode == "100644" and kind == "blob"
    return sha

def hash_blob(data):
    return git("hash-object", "-w", "--stdin", data=data).decode().strip()

git("fetch", "--no-tags", "--depth=2", "--filter=blob:none", "origin", BRANCH)
assert rev("FETCH_HEAD") == PREPARED
assert git("show", "-s", "--format=%P", PREPARED).decode().strip() == PARENT
assert changed(PARENT, PREPARED) == set(FILES)
lease(PARENT)
assert rev(PREPARED+":"+FILES[2]) == "cc2db7ed64e4f463824c919f140d1485a6844ae7"
old = {path:blob_at(PARENT,path) for path in FILES}
payload = {path:hash_blob(show(PREPARED,path)) for path in FILES}
assert all(payload[p] == blob_at(PREPARED,p) for p in FILES)
assert all(blob_at(PARENT,p)==sha for p,sha in DEPENDENCIES.items())
git("config", "user.name", "Agent 43")
git("config", "user.email", "41898282+github-actions[bot]@users.noreply.github.com")
for attempt in range(1,21):
    git("fetch", "--no-tags", "--depth=1", "--filter=blob:none", "origin", "refs/heads/main")
    head = rev("FETCH_HEAD")
    lease(head)
    actual = {p:blob_at(head,p) for p in FILES}
    if actual == payload:
        print("ALREADY PUBLISHED",head,flush=True)
        break
    assert actual == old, "affected output or memory changed; reconcile instead of overwriting"
    assert all(blob_at(head,p)==sha for p,sha in DEPENDENCIES.items()), "mathematical dependency changed"
    with tempfile.TemporaryDirectory() as tmp:
        env = dict(os.environ, GIT_INDEX_FILE=str(pathlib.Path(tmp)/"index"))
        git("read-tree",head,env=env)
        for path,sha in payload.items():
            git("update-index","--add","--cacheinfo",f"100644,{sha},{path}",env=env)
        tree=git("write-tree","--missing-ok",env=env).decode().strip()
        commit=git("commit-tree",tree,"-p",head,"-m","Agent 43: Accept real-pole proof and establish strict order and irrational exceptional densities").decode().strip()
    assert changed(head,commit)==set(FILES)
    assert all(blob_at(commit,p)==sha for p,sha in payload.items())
    lease(commit)
    result=sp.run(["git","push","--porcelain","origin",commit+":refs/heads/main"],capture_output=True,text=True)
    print("attempt",attempt,"base",head,"candidate",commit,flush=True)
    print(result.stdout,result.stderr,flush=True)
    if result.returncode==0:
        print("PUBLISHED",commit,flush=True)
        break
    msg=result.stdout+result.stderr
    explicit = ("[rejected]" in msg and ("non-fast-forward" in msg or "fetch first" in msg)) or ("cannot lock ref 'refs/heads/main': is at" in msg and ("expected "+head) in msg)
    assert explicit, "unconfirmed push; do not retry"
    time.sleep(0.5)
else:
    raise RuntimeError("exhausted explicit non-fast-forward retries")
