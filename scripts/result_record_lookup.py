"""Read-only, exact-commit navigation of the short result records.

Use the publication format parser, not mentions of Candidate or ACCEPT in
dossiers. The research checkout supplies Git objects only.
"""
from __future__ import annotations

import hashlib
import re
import subprocess
from pathlib import Path
from urllib.parse import quote

from result_records import RECORD_PATH, record
from research_lookup import unfenced_lines

SHA = re.compile(r"[0-9a-f]{40}\Z")
MAX_RECORD_BYTES = 64 * 1024
MAX_TOTAL_BYTES = 64 * 1024 * 1024
TITLE_CHARS = 120
CHECKS_CHARS = 240


def parse_query(query: str) -> tuple[str, str]:
    """Candidate or Verified, optionally followed by :literal Checks text."""
    status, sep, term = query.partition(":")
    if status not in ("Candidate", "Verified") or (sep and not term.strip()):
        raise ValueError("result-status query requires Candidate or Verified, optionally :literal")
    if len(query) > 200 or any(ord(c) < 32 or ord(c) == 127 for c in query):
        raise ValueError("result-status query must be single-line text of at most 200 characters")
    return status, term


def load_result_records(repo: Path, revision: str) -> dict:
    """Load one complete direct record tree and one bounded batch of blobs."""
    if not SHA.fullmatch(revision):
        raise ValueError("result-status requires a full lowercase commit SHA")

    def git(*args, **kwargs):
        return subprocess.check_output(["git", *args], cwd=repo, **kwargs)

    actual = git("rev-parse", "--verify", "--end-of-options",
                 revision + "^{commit}").decode("ascii").strip()
    if actual != revision:
        raise ValueError("requested SHA does not identify that exact commit")
    # An absent historical records directory is not an empty modern queue.
    try:
        tree = git("rev-parse", "--verify", "--end-of-options",
                   revision + ":results/records").decode("ascii").strip()
    except subprocess.CalledProcessError as exc:
        raise ValueError("result-status requires the modern results/records directory") from exc
    if not SHA.fullmatch(tree) or git("cat-file", "-t", tree) != b"tree\n":
        raise ValueError("results/records is not a tracked tree")
    entries = git("ls-tree", "-l", "-z", tree).split(b"\0")
    if entries[-1] != b"":
        raise ValueError("incomplete direct record-tree listing")
    pending, issues = [], []
    total_bytes = 0
    for entry in entries[:-1]:
        meta, name = entry.split(b"\t", 1)
        mode, kind, oid, size = meta.decode("ascii").split()
        path = "results/records/" + name.decode("utf-8", errors="backslashreplace")
        if (mode not in ("100644", "100755") or kind != "blob"
                or not RECORD_PATH.fullmatch(path) or not SHA.fullmatch(oid)):
            issues.append({"source": path, "reason": "not an ordinary direct result record"})
            continue
        n = int(size)
        if not 0 <= n <= MAX_RECORD_BYTES:
            issues.append({"source": path, "reason": "record exceeds 64 KiB bound"})
            continue
        total_bytes += n
        if total_bytes > MAX_TOTAL_BYTES:
            raise ValueError("result record corpus exceeds 64 MiB bound")
        pending.append((path, oid, n))
    # No shell expansion, worktree reads, or execution of historical sources.
    # Object names are validated SHA strings, with sizes bounded above.
    stream = git("cat-file", "--batch",
                 input="".join(oid + "\n" for _, oid, _ in pending).encode("ascii")) if pending else b""
    pos = 0
    records = []
    counts = {"Candidate": 0, "Verified": 0}
    for path, oid, n in pending:
        end = stream.find(b"\n", pos)
        if end < 0 or stream[pos:end] != f"{oid} blob {n}".encode("ascii"):
            raise ValueError("unexpected batch header for " + path)
        blob = stream[end + 1:end + 1 + n]
        pos = end + 1 + n
        if (len(blob) != n or stream[pos:pos + 1] != b"\n"
                or hashlib.sha1(f"blob {n}\0".encode("ascii") + blob).hexdigest() != oid):
            raise ValueError("Git object integrity mismatch for " + path)
        pos += 1
        try:
            if b"\0" in blob:
                raise ValueError("not ordinary text")
            dossier, status = record(blob, path)
            markdown = blob.decode("utf-8")
            visible = list(unfenced_lines(markdown))
            fields = {}
            for field in ("Status", "Dossier", "Result", "Proof", "Checks"):
                prefix = f"**{field}:** "
                hits = [(line, value[len(prefix):]) for line, value in visible
                        if value.startswith(prefix)]
                if len(hits) != 1:
                    raise ValueError("missing or ambiguous visible field")
                fields[field] = hits[0]
            if fields["Status"][1].strip() != status:
                raise ValueError("inconsistent status field")
            records.append({
                "source": path, "blob": oid, "dossier": dossier + "/README.md",
                "status": status, "title": markdown.splitlines()[0][2:],
                "line": fields["Status"][0], "proof_line": fields["Proof"][0],
                "checks_line": fields["Checks"][0], "checks": fields["Checks"][1].rstrip(),
            })
            counts[status] += 1
        except (ValueError, UnicodeError):
            issues.append({"source": path, "reason": "malformed result record or visible fields"})
    if pos != len(stream):
        raise ValueError("unexpected trailing data from Git batch reader")
    return {"revision": revision, "record_tree": tree, "direct_entries": len(entries) - 1,
            "parsed_counts": counts, "records": sorted(records, key=lambda x: x["source"]),
            "issues": issues}


def status_page(corpus: dict, query: str, offset: int, limit: int) -> dict:
    status, term = parse_query(query)
    if not 0 <= offset <= 1_000_000 or not 1 <= limit <= 20:
        raise ValueError("offset must be 0..1000000; limit must be 1..20")
    pattern = re.compile(re.escape(term), re.IGNORECASE) if term else None
    rows = []
    total = 0
    revision = corpus["revision"]
    for entry in corpus["records"]:
        if entry["status"] != status:
            continue
        checks = entry["checks"]
        match = pattern.search(checks) if pattern else None
        if pattern and not match:
            continue
        total += 1
        if not offset < total <= offset + limit:
            continue
        start = max(0, min((match.start() if match else 0) - 40,
                           len(checks) - CHECKS_CHARS))
        stop = min(start + CHECKS_CHARS, len(checks))
        url = ("https://github.com/FlareZ123/sniper/blob/" + revision + "/"
               + quote(entry["source"], safe="/"))
        rows.append({
            **{k: v for k, v in entry.items() if k not in ("title", "checks")},
            "title": entry["title"][:TITLE_CHARS],
            "title_truncated": len(entry["title"]) > TITLE_CHARS,
            "checks_preview": checks[start:stop],
            "checks_preview_start": start,
            "checks_truncated_before": start > 0,
            "checks_truncated_after": stop < len(checks),
            "url": url + "#L" + str(entry["line"]),
        })
    issues = corpus["issues"]
    return {
        "schema": "sniper-result-status-page-v1", "revision": revision,
        "record_tree": corpus["record_tree"], "kind": "result-status",
        "query": query, "status": status, "checks_literal": term,
        "direct_entries": corpus["direct_entries"],
        "parsed_counts": corpus["parsed_counts"],
        "unclassified_count": len(issues), "unclassified_examples": issues[:5],
        "offset": offset, "limit": limit, "total_matching_records": total,
        "next_offset": offset + limit if offset + limit < total else None,
        "rows": rows,
        "scope_note": "Written record status and literal Checks text only; not a review, novelty verdict, or distinct-solution recount. Unclassified entries are excluded from matching.",
    }
