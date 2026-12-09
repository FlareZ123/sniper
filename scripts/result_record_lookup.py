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
from research_lookup import local_targets, unfenced_lines

SHA = re.compile(r"[0-9a-f]{40}\Z")
MAX_RECORD_BYTES = 64 * 1024
MAX_TOTAL_BYTES = 64 * 1024 * 1024
TITLE_CHARS = 120
CHECKS_CHARS = 240


def parse_query(query: str) -> tuple[str, str, str]:
    """Status, optional explicit field selector, and literal text.

    The legacy Status[:literal] syntax searches Checks only. Evidence
    searches Proof and Checks independently, never across their boundary.
    Status@Lean[:literal] searches tracked Lean paths in those dossiers.
    """
    head, sep, term = query.partition(":")
    status, at, field = head.partition("@")
    if (status not in ("Candidate", "Verified") or (sep and not term.strip())
            or (at and (field not in ("Proof", "Checks", "Evidence", "Lean")
                        or (field != "Lean" and not sep)))):
        raise ValueError("result-status requires Candidate or Verified, optionally :literal, @Proof/@Checks/@Evidence:literal or @Lean[:literal]")
    if len(query) > 200 or any(ord(c) < 32 or ord(c) == 127 for c in query):
        raise ValueError("result-status query must be single-line text of at most 200 characters")
    return status, field if at else "Checks", term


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
                "proof": fields["Proof"][1].rstrip(),
            })
            counts[status] += 1
        except (ValueError, UnicodeError):
            issues.append({"source": path, "reason": "malformed result record or visible fields"})
    if pos != len(stream):
        raise ValueError("unexpected trailing data from Git batch reader")
    return {"revision": revision, "record_tree": tree, "direct_entries": len(entries) - 1,
            "parsed_counts": counts, "records": sorted(records, key=lambda x: x["source"]),
            "issues": issues}


def load_lean_inventory(repo: Path, revision: str, records: list[dict]) -> tuple[dict, int]:
    """Inventory ordinary tracked Lean source paths, without fetching their blobs.

    Use exact dossier pathspecs in bounded batches. In particular, do NOT use
    ls-tree -l: that would demand unrelated blob sizes in a partial clone.
    """
    roots = sorted({entry["dossier"].removesuffix("/README.md") for entry in records})
    files = {root: [] for root in roots}
    skipped = 0
    for start in range(0, len(roots), 128):
        stream = subprocess.check_output(
            ["git", "ls-tree", "-r", "-z", "--full-tree", revision, "--",
             *roots[start:start + 128]], cwd=repo)
        entries = stream.split(b"\0")
        if entries[-1] != b"":
            raise ValueError("incomplete Lean source tree listing")
        for entry in entries[:-1]:
            meta, name = entry.split(b"\t", 1)
            if not name.endswith(b".lean"):
                continue
            mode, kind, oid = meta.decode("ascii").split()
            if mode not in ("100644", "100755") or kind != "blob" or not SHA.fullmatch(oid):
                skipped += 1
                continue
            try:
                path = name.decode("utf-8")
            except UnicodeDecodeError:
                skipped += 1
                continue
            root = "/".join(path.split("/")[:2])
            if root not in files:
                raise ValueError("unexpected path outside selected dossier roots")
            files[root].append((path, oid))
    for root in files:
        files[root].sort()
    return files, skipped


def lean_status_page(repo: Path, corpus: dict, query: str, status: str, term: str,
                     offset: int, limit: int) -> dict:
    """Page record/source pairs; file presence is not proof or statement fidelity."""
    revision = corpus["revision"]
    selected = [entry for entry in corpus["records"] if entry["status"] == status]
    cache = corpus.setdefault("_lean_inventory", {})
    if status not in cache:
        cache[status] = load_lean_inventory(repo, revision, selected)
    files, skipped = cache[status]
    rows = []
    total = 0
    matching_records, matching_files, matching_dossiers = set(), set(), set()
    for entry in selected:
        root = entry["dossier"].removesuffix("/README.md")
        # A local link is only an explicit navigation witness, not a proof pin.
        linked = {field: {path for _, path in local_targets(entry["source"], entry[field.lower()])}
                  for field in ("Proof", "Checks")}
        for path, oid in files[root]:
            if term.casefold() not in path.casefold():
                continue
            total += 1
            matching_records.add(entry["source"])
            matching_files.add(path)
            matching_dossiers.add(root)
            if not offset < total <= offset + limit:
                continue
            base = "https://github.com/FlareZ123/sniper/blob/" + revision + "/"
            rows.append({
                "source": entry["source"], "blob": entry["blob"],
                "dossier": entry["dossier"], "status": status,
                "title": entry["title"][:TITLE_CHARS],
                "url": base + quote(entry["source"], safe="/") + "#L" + str(entry["line"]),
                "lean_path": path, "lean_blob": oid,
                "lean_url": base + quote(path, safe="/"),
                "linked_fields": [field for field in ("Proof", "Checks") if path in linked[field]],
            })
    issues = corpus["issues"]
    return {
        "schema": "sniper-result-lean-source-page-v1", "revision": revision,
        "record_tree": corpus["record_tree"], "kind": "result-status",
        "query": query, "status": status, "field_selector": "Lean", "path_literal": term,
        "direct_entries": corpus["direct_entries"], "parsed_counts": corpus["parsed_counts"],
        "unclassified_count": len(issues), "unclassified_examples": issues[:5],
        "skipped_nonordinary_lean_entries": skipped,
        "offset": offset, "limit": limit, "total_matching_pairs": total,
        "total_matching_records": len(matching_records),
        "total_matching_files": len(matching_files),
        "total_matching_dossiers": len(matching_dossiers),
        "next_offset": offset + limit if offset + limit < total else None,
        "rows": rows,
        "scope_note": ("Ordinary tracked .lean paths under dossiers of parsed records with the written status, "
                       "at one exact commit; page units are record/file pairs, not distinct solutions. "
                       "The optional literal filters paths case-insensitively. linked_fields reports only "
                       "simple local Proof/Checks links to that path, not their revision or correctness. "
                       "No Lean source was read or executed; existence does not establish theorem coverage, "
                       "kernel acceptance, statement fidelity, review status, or novelty. "
                       "Shared sources outside the dossier and unclassified records are excluded."),
    }


def status_page(corpus: dict, query: str, offset: int, limit: int, *, repo: Path | None = None) -> dict:
    status, selector, term = parse_query(query)
    explicit = "@" in query.partition(":")[0]
    fields = ("Proof", "Checks") if selector == "Evidence" else (selector,)
    if not 0 <= offset <= 1_000_000 or not 1 <= limit <= 20:
        raise ValueError("offset must be 0..1000000; limit must be 1..20")
    if selector == "Lean":
        if repo is None:
            raise ValueError("Lean path lookup requires the pinned research repository")
        return lean_status_page(repo, corpus, query, status, term, offset, limit)
    pattern = re.compile(re.escape(term), re.IGNORECASE) if term else None
    rows = []
    total = 0
    revision = corpus["revision"]
    for entry in corpus["records"]:
        if entry["status"] != status:
            continue
        matches = [(field, pattern.search(entry[field.lower()]) if pattern else None)
                   for field in fields]
        if pattern:
            matches = [(field, match) for field, match in matches if match is not None]
        if not matches:
            continue
        total += 1
        if not offset < total <= offset + limit:
            continue
        field, match = matches[0]
        key = field.lower()
        value = entry[key]
        start = max(0, min((match.start() if match else 0) - 40,
                           len(value) - CHECKS_CHARS))
        stop = min(start + CHECKS_CHARS, len(value))
        url = ("https://github.com/FlareZ123/sniper/blob/" + revision + "/"
               + quote(entry["source"], safe="/"))
        anchor = entry[key + "_line"] if explicit else entry["line"]
        rows.append({
            **{k: v for k, v in entry.items() if k not in ("title", "checks", "proof")},
            "title": entry["title"][:TITLE_CHARS],
            "title_truncated": len(entry["title"]) > TITLE_CHARS,
            key + "_preview": value[start:stop],
            key + "_preview_start": start,
            key + "_truncated_before": start > 0,
            key + "_truncated_after": stop < len(value),
            **({"match_field": field, "matched_fields": [name for name, _ in matches],
                "match_line": anchor} if explicit else {}),
            "url": url + "#L" + str(anchor),
        })
    issues = corpus["issues"]
    return {
        "schema": "sniper-result-status-page-v1", "revision": revision,
        "record_tree": corpus["record_tree"], "kind": "result-status",
        "query": query, "status": status, "checks_literal": term if selector == "Checks" else "",
        **({"field_selector": selector, "field_literal": term} if explicit else {}),
        "direct_entries": corpus["direct_entries"],
        "parsed_counts": corpus["parsed_counts"],
        "unclassified_count": len(issues), "unclassified_examples": issues[:5],
        "offset": offset, "limit": limit, "total_matching_records": total,
        "next_offset": offset + limit if offset + limit < total else None,
        "rows": rows,
        "scope_note": ("Written record status and literal " + selector +
                       (" (Proof or Checks)" if selector == "Evidence" else "") +
                       " text only; not a review, novelty verdict, or distinct-solution recount. Unclassified entries are excluded from matching."),
    }
