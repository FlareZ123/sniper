"""Replay a prepared single-parent research commit; never execute its contents.

Optional publication fallback. No mathematical review or new lease is implied.
"""
import collections
import datetime as dt
import difflib
import json
import os
import re
import subprocess
import time

INDEXES = frozenset({"problems/README.md", "results/README.md",
    "results/complete-solutions.md", "results/candidate-solutions.md",
    "results/partial-results.md", "results/extended-synthesis.md",
    "results/current-findings-detail.md"})
SELF = ("scripts/publish_research_checkpoint.py",
        ".github/workflows/publish-research-checkpoint.yml")
SHA = re.compile(r"[0-9a-f]{40}")
ANCHOR = re.compile(rb'<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"></a>')
MODES = {"100644", "100755"}


def require(ok, message):
    if not ok:
        raise ValueError(message)


def git(*args, data=None, check=True):
    p = subprocess.run(["git", *args], input=data, capture_output=True)
    if check and p.returncode:
        raise RuntimeError(f"git {args[0]}: {p.stderr.decode(errors='replace')}")
    return p


def out(*args):
    return git(*args).stdout.decode("utf-8").strip()


def safe_path(path):
    require(isinstance(path, str) and re.fullmatch(r"[A-Za-z0-9_.-]+(?:/[A-Za-z0-9_.-]+)*", path)
            and all(s.lower() not in {".", "..", ".git"} for s in path.split("/")),
            f"Invalid path: {path!r}")
    return path


def obj(ref, path):
    p = git("rev-parse", "--verify", f"{ref}:{path}", check=False)
    return p.stdout.decode().strip() if p.returncode == 0 else None


def mode(ref, path):
    raw = git("ls-tree", "-z", ref, "--", path).stdout
    if not raw:
        return None
    entry = raw.rstrip(b"\0")
    require(b"\0" not in entry and entry.split(b"\t", 1)[1].decode() == path,
            "Ambiguous tree entry: " + path)
    return entry.split(b" ", 1)[0].decode()


def read(ref, path):
    return git("show", f"{ref}:{path}").stdout


def allowed(path, agent, status):
    safe_path(path)
    if ".lease.json" in path.split("/"):
        return False
    if path in INDEXES:
        return status == "M"
    if re.fullmatch(r"problems/[a-z0-9][a-z0-9-]*/.+", path):
        return True
    if re.fullmatch(r"results/catalog-details-[0-9]{8}-[a-z0-9-]+\.md", path):
        return True
    if path.startswith("agents/" + agent + "/"):
        return True
    # Messages are new files only; nobody else's mailbox is edited/deleted.
    return status == "A" and bool(re.fullmatch(
        r"communications/(?:broadcast/[0-9]{4}/[0-9]{2}/[0-9]{2}/[0-9]{2}|agent[1-9][0-9]*)/[^/]+\.md", path))


def diff_paths(parent, prepared):
    parts = git("diff", "--name-status", "--no-renames", "-z", parent, prepared).stdout.split(b"\0")
    require(parts.pop() == b"" and len(parts) % 2 == 0, "Malformed prepared diff")
    return [(parts[i].decode(), parts[i+1].decode()) for i in range(0, len(parts), 2)]


def anchor_counts(data):
    return collections.Counter(ANCHOR.findall(data))


def replay_hunks(data, hunks, path):
    # Locate all exact original full-line contexts in the *unmodified* input.
    # Replacements may not cause a later hunk to match newly inserted text.
    edits = []
    last = 0
    for old, new, at_start, at_end in hunks:
        pos = data.find(old)
        require(pos >= last and data.find(old, pos + 1) < 0 and pos >= 0,
                "Changed, moved or ambiguous index context: " + path)
        end = pos + len(old)
        require((pos == 0 or data[pos-1:pos] == b"\n") and
                (old.endswith(b"\n") or end == len(data)) and
                (not at_start or pos == 0) and (not at_end or end == len(data)),
                "Index context no longer at original boundary: " + path)
        edits.append((pos, end, new))
        last = end
    result = data
    for pos, end, new in reversed(edits):
        result = result[:pos] + new + result[end:]
    before, after = anchor_counts(data), anchor_counts(result)
    require(all(n <= max(1, before[a]) for a, n in after.items()),
            "Duplicate explicit catalog anchor introduced: " + path)
    return result


def make_hunks(old, new, path):
    # Exact UTF-8 bytes; no whitespace normalization, fuzzy patch or count bump.
    old.decode("utf-8")
    new.decode("utf-8")
    a, b = old.splitlines(keepends=True), new.splitlines(keepends=True)
    hunks = []
    for group in difflib.SequenceMatcher(None, a, b, autojunk=False).get_grouped_opcodes(2):
        _, i, _, k, _ = group[0]
        _, _, j, _, l = group[-1]
        left, right = b"".join(a[i:j]), b"".join(b[k:l])
        require(left.strip() and left != right, "Empty or invalid index context: " + path)
        hunks.append((left, right, i == 0, j == len(a)))
    require(hunks and replay_hunks(old, hunks, path) == new,
            "Prepared index diff cannot be reconstructed exactly: " + path)
    return hunks


def check_lease(ref, agent, lease):
    path = f"agents/{agent}/.lease.json"
    require(mode(ref, path) == "100644" and json.loads(read(ref, path)) == lease,
            "Identity lease lost or changed")
    stamp = dt.datetime.fromisoformat(lease["claimed_at"].replace("Z", "+00:00"))
    require(stamp.tzinfo is not None, "Lease timestamp must be timezone aware")
    age = (dt.datetime.now(dt.timezone.utc) - stamp).total_seconds()
    require(0 <= age < 6000, "Lease is future-dated or at least 100 minutes old")


def prepare(parent, prepared, agent, replay, guards):
    changes = diff_paths(parent, prepared)
    require(1 <= len(changes) <= 100, "Expected 1-100 prepared file changes")
    require(len({p for _, p in changes}) == len(changes), "Duplicate prepared paths")
    require(set(replay) <= {p for _, p in changes}, "Replay index not in prepared diff")
    specs = {}
    guards = dict(guards)
    for status, path in changes:
        require(status in {"A", "M", "D"} and allowed(path, agent, status),
                "Unsupported prepared change: " + status + " " + path)
        old, new = obj(parent, path), obj(prepared, path)
        m0, m1 = mode(parent, path), mode(prepared, path)
        require((m0 is None or m0 in MODES) and (m1 is None or m1 in MODES),
                "Only ordinary files may be replayed: " + path)
        require((old is None) == (status == "A") and (new is None) == (status == "D"),
                "Prepared diff/object mismatch: " + path)
        hunks = None
        if path in replay:
            require(m0 == m1 == "100644", "Canonical replay requires ordinary text index")
            hunks = make_hunks(read(parent, path), read(prepared, path), path)
        specs[path] = (old, new, m0, m1, hunks)
        if path.startswith("problems/") and path != "problems/README.md":
            root = "/".join(path.split("/")[:2])
            expected = obj(parent, root)
            require(root not in guards or guards[root] == expected, "Problem tree guard mismatch: " + root)
            guards[root] = expected
    require(not set(guards) & set(specs), "Read guard overlaps a changed file")
    for path, sha in guards.items():
        safe_path(path)
        require(sha is None or isinstance(sha, str) and SHA.fullmatch(sha), "Invalid guard SHA: " + path)
        require(obj(parent, path) == sha, "Prepared parent dependency mismatch: " + path)
    return specs, guards


def build_tree(head, specs, guards):
    for path, expected in guards.items():
        require(obj(head, path) == expected, "Read dependency changed: " + path)
    staged = {}
    git("read-tree", head)
    for path, (old, new, m0, m1, hunks) in specs.items():
        require(mode(head, path) == m0, "File mode or presence changed: " + path)
        if hunks is None:
            require(obj(head, path) == old, "Related file changed: " + path)
        else:
            new = git("hash-object", "-w", "--stdin", data=replay_hunks(read(head, path), hunks, path)).stdout.decode().strip()
        if new is None:
            git("update-index", "--force-remove", "--", path)
        else:
            git("update-index", "--add", "--cacheinfo", f"{m1},{new},{path}")
        staged[path] = new
    tree = out("write-tree")
    actual = set(git("diff-tree", "--no-commit-id", "--name-only", "--no-renames", "-r", "-z", head, tree).stdout.decode().rstrip("\0").split("\0"))
    require(actual == set(staged), "Unexpected or empty staged change set")
    require(all(obj(tree, p) == s for p, s in staged.items()), "Staged object mismatch")
    return tree



def retryable_push_rejection(push, commit, head, observed):
    """Classify a single, explicit porcelain rejection of our main update.

    GitHub can reject at ref-lock time after advertising the old head. Only
    accept the exact stale-expected-head diagnostic, not arbitrary remote
    rejections or transport failures. Reachability must be checked first.
    """
    if push.returncode == 0 or observed == head:
        return False
    rows = [line.split("\t") for line in push.stdout.decode(errors="replace").splitlines()
            if line.startswith("!\t")]
    if len(rows) != 1 or len(rows[0]) != 3 or rows[0][1] != commit + ":refs/heads/main":
        return False
    reason = rows[0][2]
    if reason in {"[rejected] (fetch first)", "[rejected] (non-fast-forward)"}:
        return True
    race = re.fullmatch(
        r"\[remote rejected\] \(cannot lock ref 'refs/heads/main': is at "
        r"([0-9a-f]{40}) but expected ([0-9a-f]{40})\)", reason)
    return bool(race and race.group(2) == head and race.group(1) != head)

def main():
    prepared, agent = os.environ["PREPARED"], os.environ["AGENT"]
    require(SHA.fullmatch(prepared) and re.fullmatch(r"agent[1-9][0-9]*", agent), "Invalid prepared SHA or agent")
    lease = {"run_id": os.environ["RUN_ID"], "claimed_at": os.environ["CLAIMED_AT"]}
    require(bool(lease["run_id"]), "Empty run ID")
    replay = json.loads(os.environ["REPLAY_INDEXES"])
    guards = json.loads(os.environ["READ_DEPENDENCIES"])
    require(isinstance(replay, list) and all(isinstance(p, str) and p in INDEXES for p in replay)
            and len(set(replay)) == len(replay) and isinstance(guards, dict) and len(guards) <= 100,
            "Invalid replay indexes or read dependencies")
    trusted = out("rev-parse", "HEAD")
    trusted_blobs = {p: obj(trusted, p) for p in SELF}
    require(all(trusted_blobs.values()), "Missing trusted publication infrastructure")
    git("fetch", "--depth=2", "origin", prepared)
    require(out("rev-parse", "FETCH_HEAD") == prepared, "Prepared fetch mismatch")
    parents = out("show", "-s", "--format=%P", prepared).split()
    require(len(parents) == 1, "Prepared commit must have one parent")
    parent = parents[0]
    check_lease(parent, agent, lease)
    message = out("show", "-s", "--format=%s", prepared)
    require(message.startswith(f"Agent {agent[5:]}: "), "Prepared title must use claimed agent prefix")
    specs, guards = prepare(parent, prepared, agent, replay, guards)
    git("config", "user.name", "github-actions[bot]")
    git("config", "user.email", "41898282+github-actions[bot]@users.noreply.github.com")
    for attempt in range(1, 21):
        git("fetch", "--depth=32", "origin", "main")
        head = out("rev-parse", "FETCH_HEAD")
        check_lease(head, agent, lease)
        require(all(obj(head, p) == s for p, s in trusted_blobs.items()), "Publication infrastructure changed")
        tree = build_tree(head, specs, guards)
        commit = out("commit-tree", tree, "-p", head, "-m", message)
        print("PREPARED", commit, "against", head, flush=True)
        push = git("push", "--porcelain", "origin", commit + ":refs/heads/main", check=False)
        report = (push.stdout + push.stderr).decode(errors="replace")
        print(report, flush=True)
        git("fetch", "--depth=32", "origin", "main")
        observed = out("rev-parse", "FETCH_HEAD")
        if git("merge-base", "--is-ancestor", commit, observed, check=False).returncode == 0:
            print("PUBLISHED", commit, "observed", observed, flush=True)
            return
        # Explicit non-fast-forward or stale ref-lock rejection only, after
        # fetching main and checking reachability. All guards are re-run above.
        require(retryable_push_rejection(push, commit, head, observed),
                "Publication not confirmed; inspect attempted commit before retrying: " + commit)
        time.sleep(min(2, attempt / 4))
    raise RuntimeError("Non-force push contention exhausted; prepared commit remains intact")


if __name__ == "__main__":
    main()
