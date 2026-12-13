"""Read-only, exact-commit navigation of the short result records.

Use the publication format parser, not mentions of Candidate or ACCEPT in
dossiers. The research checkout supplies Git objects only.
"""
from __future__ import annotations

import hashlib
import json
import re
import subprocess
from pathlib import Path
from urllib.parse import quote

from result_records import RECORD_PATH, record
from research_lookup import local_targets, unfenced_lines, read_pinned_blobs

SHA = re.compile(r"[0-9a-f]{40}\Z")
MAX_RECORD_BYTES = 64 * 1024
MAX_TOTAL_BYTES = 64 * 1024 * 1024
TITLE_CHARS = 120
CHECKS_CHARS = 240
PORTFOLIO_PATH = "problems/README.md"
MAX_PORTFOLIO_BYTES = 16 * 1024 * 1024
PORTFOLIO_RELATIONS = {"all", "linked", "unlinked", "cross-dossier-only", "not-linked"}
DOSSIER_RELATIONS = {"all", "both", "record-only", "portfolio-only", "unindexed",
                     "unindexed-with-results", "missing-directory"}


def checks_any_literals(term: str, *, selector: str = "ChecksAny", minimum: int = 2) -> list[str]:
    """Decode bounded literal strings; the legacy union requires at least two."""
    try:
        values = json.loads(term)
    except (ValueError, RecursionError) as exc:
        raise ValueError(f"{selector} requires a JSON array of {minimum}..8 literal strings") from exc
    if (not isinstance(values, list) or not minimum <= len(values) <= 8
            or any(not isinstance(value, str) or not value.strip()
                   or any(ord(c) < 32 or ord(c) == 127
                          or 0xD800 <= ord(c) <= 0xDFFF
                          or c in "\x85\u2028\u2029" for c in value)
                   for value in values)):
        raise ValueError(f"{selector} requires {minimum}..8 nonempty single-line literal strings")
    if len({value.casefold() for value in values}) != len(values):
        raise ValueError(f"{selector} literals must be distinct ignoring case")
    return values


def linked_artifact_options(term: str) -> tuple[list[str], list[str]]:
    """Parse bounded, literal suffixes and an optional Checks conjunction."""
    def unique_keys(pairs):
        obj = {}
        for key, value in pairs:
            if key in obj:
                raise ValueError("duplicate LinkedArtifacts key")
            obj[key] = value
        return obj

    try:
        value = json.loads(term, object_pairs_hook=unique_keys)
    except (ValueError, RecursionError) as exc:
        raise ValueError("LinkedArtifacts requires a JSON object with suffixes and checks") from exc
    if not isinstance(value, dict) or set(value) != {"suffixes", "checks"}:
        raise ValueError("LinkedArtifacts requires exactly suffixes and checks")
    suffixes = value["suffixes"]
    if (not isinstance(suffixes, list) or not 1 <= len(suffixes) <= 8
            or any(not isinstance(s, str) or not re.fullmatch(r"(?:\.[a-z0-9]{1,12}){1,3}", s)
                   for s in suffixes)
            or len(set(suffixes)) != len(suffixes)):
        raise ValueError("LinkedArtifacts suffixes must be 1..8 distinct lowercase literal extensions")
    checks = value["checks"]
    if checks != []:
        checks = checks_any_literals(json.dumps(checks), selector="LinkedArtifacts checks", minimum=1)
    return suffixes, checks


def parse_query(query: str) -> tuple[str, str, str]:
    """Status, optional explicit field selector, and literal text.

    The legacy Status[:literal] syntax searches Checks only. Evidence
    searches Proof and Checks independently, never across their boundary.
    Status@Lean[:literal] searches tracked Lean paths in those dossiers.
    Status@LeanLinked[:literal] restricts that inventory to local Proof/Checks links.
    Status@Portfolio[:relation] joins records to exact current portfolio rows.
    Status@ChecksAny:["literal", "alternative"] unions literal Checks matches.
    Status@LeanLinkedChecks:["literal", "literal"] intersects linked Lean paths
    with all specified literal Checks matches.
    Status@LinkedArtifacts:{"suffixes":[".py"],"checks":["pending"]} selects
    exact local Proof/Checks artifact links by suffix and same-record Checks.
    """
    # This is a structural selection, not a third mathematical status.
    if query == "Unclassified":
        return "Unclassified", "Issues", ""
    head, sep, term = query.partition(":")
    status, at, field = head.partition("@")
    if (status not in ("Candidate", "Verified") or (sep and not term.strip())
            or (at and (field not in ("Proof", "Checks", "Evidence", "Lean", "LeanLinked", "Portfolio", "ChecksAny", "LeanLinkedChecks", "LinkedArtifacts")
                        or (field not in ("Lean", "LeanLinked", "Portfolio") and not sep)
                        or (field == "Portfolio" and sep and term not in PORTFOLIO_RELATIONS)))):
        raise ValueError("result-status requires Unclassified (exact query) or Candidate or Verified, optionally :literal, @Proof/@Checks/@Evidence:literal or @Lean[:literal], @LeanLinked[:literal], @Portfolio[:relation] or @ChecksAny/@LeanLinkedChecks:[JSON literals] or @LinkedArtifacts:{JSON options}")
    if len(query) > 200 or any(ord(c) < 32 or ord(c) == 127 for c in query):
        raise ValueError("result-status query must be single-line text of at most 200 characters")
    if field in ("ChecksAny", "LeanLinkedChecks"):
        checks_any_literals(term, selector=field, minimum=1 if field == "LeanLinkedChecks" else 2)
    if field == "LinkedArtifacts":
        linked_artifact_options(term)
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
            issues.append({"source": path, "object": oid, "mode": mode, "object_type": kind,
                           "reason": "not an ordinary direct result record"})
            continue
        n = int(size)
        if not 0 <= n <= MAX_RECORD_BYTES:
            issues.append({"source": path, "blob": oid, "bytes": n,
                           "reason": "record exceeds 64 KiB bound"})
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
                    raise ValueError(f"{field}: expected one visible field outside fenced code, found {len(hits)}")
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
        except (ValueError, UnicodeError) as exc:
            detail = "invalid UTF-8" if isinstance(exc, UnicodeError) else str(exc)
            issues.append({"source": path, "blob": oid, "bytes": n,
                           "reason": "malformed result record or visible fields",
                           "diagnostic": detail[:512]})
    if pos != len(stream):
        raise ValueError("unexpected trailing data from Git batch reader")
    return {"revision": revision, "record_tree": tree, "direct_entries": len(entries) - 1,
            "parsed_counts": counts, "records": sorted(records, key=lambda x: x["source"]),
            "issues": sorted(issues, key=lambda x: x["source"])}


def load_lean_inventory(repo: Path, revision: str, records: list[dict]) -> tuple[dict, int]:
    """Inventory ordinary tracked .lean and .lean.gz paths, without fetching their blobs.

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
            if not name.endswith((b".lean", b".lean.gz")):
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
                     offset: int, limit: int, *, linked_only: bool = False,
                     checks_literals: list[str] | None = None) -> dict:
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
    patterns = [re.compile(re.escape(value), re.IGNORECASE) for value in checks_literals or []]
    for entry in selected:
        # Literal conjunction on Checks only, never on a proof, title, or another record.
        check_matches = [pattern.search(entry["checks"]) for pattern in patterns]
        if any(match is None for match in check_matches):
            continue
        root = entry["dossier"].removesuffix("/README.md")
        # A local link is only an explicit navigation witness, not a proof pin.
        linked = {field: {path for _, path in local_targets(entry["source"], entry[field.lower()])}
                  for field in ("Proof", "Checks")}
        for path, oid in files[root]:
            if term.casefold() not in path.casefold():
                continue
            linked_fields = [field for field in ("Proof", "Checks") if path in linked[field]]
            if linked_only and not linked_fields:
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
                "lean_transport": "gzip" if path.endswith(".lean.gz") else "plain",
                "linked_fields": linked_fields,
            })
            if checks_literals is not None:
                value = entry["checks"]
                position = min(match.start() for match in check_matches)
                start = max(0, min(position - 40, len(value) - CHECKS_CHARS))
                stop = min(start + CHECKS_CHARS, len(value))
                rows[-1].update({
                    "checks_line": entry["checks_line"],
                    "checks_url": base + quote(entry["source"], safe="/") + "#L" + str(entry["checks_line"]),
                    "checks_preview": value[start:stop],
                    "checks_preview_start": start,
                    "checks_truncated_before": start > 0,
                    "checks_truncated_after": stop < len(value),
                })
    issues = corpus["issues"]
    return {
        "schema": "sniper-result-lean-source-page-v1", "revision": revision,
        "record_tree": corpus["record_tree"], "kind": "result-status",
        "query": query, "status": status,
        "field_selector": ("LeanLinkedChecks" if checks_literals is not None else
                           "LeanLinked" if linked_only else "Lean"),
        "path_literal": term,
        **({"checks_literals": checks_literals} if checks_literals is not None else {}),
        "inventory_formats": ["plain", "gzip"],
        "direct_entries": corpus["direct_entries"], "parsed_counts": corpus["parsed_counts"],
        "unclassified_count": len(issues), "unclassified_examples": issues[:5],
        "skipped_nonordinary_lean_entries": skipped,
        "offset": offset, "limit": limit, "total_matching_pairs": total,
        "total_matching_records": len(matching_records),
        "total_matching_files": len(matching_files),
        "total_matching_dossiers": len(matching_dossiers),
        "next_offset": offset + limit if offset + limit < total else None,
        "rows": rows,
        "scope_note": ("Ordinary tracked .lean and .lean.gz paths under dossiers of parsed records with the written status, "
                       "at one exact commit; page units are record/file pairs, not distinct solutions. "
                       "The optional literal filters paths case-insensitively. LeanLinked selects only pairs "
                       "with a simple local Proof/Checks link; linked_fields does not validate the link's "
                       "reviewed revision or correctness. lean_blob is the tracked Git blob (the archive, "
                       "not decoded text, for gzip). No Lean source or archive was read, decoded or executed; "
                       "existence does not establish theorem coverage, "
                       "kernel acceptance, statement fidelity, review status, or novelty. "
                       "Shared sources outside the dossier and unclassified records are excluded." +
                        (" LeanLinkedChecks additionally requires all literal Checks phrases in the same record; "
                         "the bounded preview may omit some matches. These phrases do not identify independent reviewers "
                         "or establish any pending obligation." if checks_literals is not None else "")),
    }



def load_portfolio_index(repo: Path, revision: str) -> dict:
    """Read and validate the one compact portfolio table at the record revision."""
    if not SHA.fullmatch(revision):
        raise ValueError("portfolio lookup requires a full lowercase commit SHA")
    meta = subprocess.check_output(
        ["git", "ls-tree", "-l", "-z", "--full-tree", revision, "--", PORTFOLIO_PATH],
        cwd=repo)
    match = re.fullmatch(rb"(100644|100755) blob ([0-9a-f]{40}) +([0-9]+)\tproblems/README\.md\0", meta)
    if not match or int(match[3]) > MAX_PORTFOLIO_BYTES:
        raise ValueError("portfolio is not an ordinary tracked file within the 16 MiB bound")
    oid = match[2].decode("ascii")
    blob = read_pinned_blobs(revision, [PORTFOLIO_PATH], repo=repo)[PORTFOLIO_PATH]
    if (len(blob) != int(match[3])
            or hashlib.sha1(f"blob {len(blob)}\0".encode("ascii") + blob).hexdigest() != oid):
        raise ValueError("portfolio blob identity mismatch")
    markdown = blob.decode("utf-8")
    if "\0" in markdown:
        raise ValueError("portfolio is not ordinary text")
    lines = markdown.splitlines()
    header = "| Problem | Status | Current result / next obligation |"
    headers = [n for n, line in unfenced_lines(markdown) if line == header]
    if len(headers) != 1:
        raise ValueError("expected one visible compact portfolio table")
    start = headers[0]  # 1-based header line, 0-based separator index
    if start >= len(lines) or not re.fullmatch(r"\|(?:\s*:?-{3,}:?\s*\|){3}\s*", lines[start]):
        raise ValueError("missing compact portfolio table separator")
    by_dossier, by_record = {}, {}
    row_count = 0
    i = start + 1
    while i < len(lines) and lines[i].startswith("|"):
        line = lines[i]
        pipes = [m.end() - 1 for m in re.finditer(r"(\\*)\|", line)
                 if len(m[1]) % 2 == 0]
        first = re.match(r"^\|\s*\[[^\]]+\]\(([a-z0-9][a-z0-9-]*)/README\.md\)", line)
        if (len(pipes) != 4 or pipes[-1] != len(line) - 1 or first is None
                or first.end() > pipes[1]):
            raise ValueError(f"malformed or noncanonical compact portfolio row at line {i+1}")
        status = line[pipes[1] + 1:pipes[2]].strip()
        if not status:
            raise ValueError(f"empty compact portfolio status at line {i+1}")
        dossier = "problems/" + first[1] + "/README.md"
        row = {"line": i + 1, "dossier": dossier, "status": status[:120],
               "status_truncated": len(status) > 120}
        by_dossier.setdefault(dossier, []).append(row)
        # One witness per row even if it links the same card more than once.
        # Only the result cell is scanned; the first column identifies its dossier.
        result_cell = line[pipes[2] + 1:pipes[3]]
        links = {path for _, path in local_targets(PORTFOLIO_PATH, result_cell)
                 if RECORD_PATH.fullmatch(path)}
        for path in links:
            by_record.setdefault(path, []).append(row)
        row_count += 1
        i += 1
    if not row_count or any(line.startswith("|") for line in lines[i:]):
        raise ValueError("empty or detached compact portfolio table")
    return {"blob": oid, "row_count": row_count, "by_dossier": by_dossier, "by_record": by_record}


def portfolio_status_page(repo: Path, corpus: dict, query: str, status: str, term: str,
                          offset: int, limit: int) -> dict:
    """Join literal current result cards to portfolio links, without changing status."""
    if "_portfolio_index" not in corpus:
        corpus["_portfolio_index"] = load_portfolio_index(repo, corpus["revision"])
    index = corpus["_portfolio_index"]
    revision = corpus["revision"]
    selected = term or "all"
    counts = {"linked": 0, "unlinked": 0, "cross-dossier-only": 0}
    base = "https://github.com/FlareZ123/sniper/blob/" + revision + "/"
    rows = []
    total = 0
    for entry in corpus["records"]:
        if entry["status"] != status:
            continue
        docket = index["by_dossier"].get(entry["dossier"], [])
        links = index["by_record"].get(entry["source"], [])
        same = [row for row in links if row["dossier"] == entry["dossier"]]
        relation = "linked" if same else "cross-dossier-only" if links else "unlinked"
        counts[relation] += 1
        if selected not in ("all", relation) and not (selected == "not-linked" and not same):
            continue
        total += 1
        if not offset < total <= offset + limit:
            continue
        rows.append({
            "source": entry["source"], "blob": entry["blob"], "dossier": entry["dossier"],
            "status": status, "title": entry["title"][:TITLE_CHARS],
            "url": base + quote(entry["source"], safe="/") + "#L" + str(entry["line"]),
            "relation": relation, "dossier_row_count": len(docket),
            "linked_row_count": len(links), "same_dossier_link_count": len(same),
            "dossier_rows": docket[:5], "linked_rows": links[:5],
        })
    issues = corpus["issues"]
    present = {entry["source"] for entry in corpus["records"]} | {issue["source"] for issue in issues}
    dangling = sorted(set(index["by_record"]) - present)
    return {
        "schema": "sniper-result-portfolio-link-page-v1", "revision": revision,
        "record_tree": corpus["record_tree"], "kind": "result-status", "query": query,
        "status": status, "field_selector": "Portfolio", "relation_filter": selected,
        "direct_entries": corpus["direct_entries"], "parsed_counts": corpus["parsed_counts"],
        "unclassified_count": len(issues), "unclassified_examples": issues[:5],
        "portfolio_blob": index["blob"], "portfolio_row_count": index["row_count"],
        "portfolio_url": base + PORTFOLIO_PATH, "relation_counts": counts,
        "dangling_record_target_count": len(dangling), "dangling_record_target_examples": dangling[:5],
        "offset": offset, "limit": limit, "total_matching_records": total,
        "next_offset": offset + limit if offset + limit < total else None, "rows": rows,
        "scope_note": ("Literal simple local result-record links in the third cell of the canonical compact "
                       "portfolio table at the same commit, joined by exact dossier and record paths. "
                       "A linked record has at least one same-dossier witness; cross-dossier-only has links "
                       "but none in its dossier; unlinked has no witness. Not-linked includes both latter cases. "
                       "Rows and link witnesses are bounded previews, with full counts. Written row status "
                       "is not a mathematical verdict; mixed open/verified dossiers and cross-links may be "
                       "intentional. Missing links do not establish an absent proof, stale mathematical status, "
                       "or an unclaimed task. No dossier or proof was read and no counts or files were changed."),
    }


def load_dossier_coverage(repo: Path, corpus: dict) -> dict:
    """Join direct dossier trees, compact portfolio rows and parsed result cards.

    Read only Git metadata for the dossiers themselves. A directory not indexed
    by either source is a navigation lead, not an unregistered open problem.
    """
    revision = corpus["revision"]
    if "_portfolio_index" not in corpus:
        corpus["_portfolio_index"] = load_portfolio_index(repo, revision)
    index = corpus["_portfolio_index"]

    def git(*args):
        return subprocess.check_output(["git", *args], cwd=repo)

    tree = git("rev-parse", "--verify", revision + ":problems").decode("ascii").strip()
    if not SHA.fullmatch(tree) or git("cat-file", "-t", tree) != b"tree\n":
        raise ValueError("expected tracked problems tree")

    def entries(raw):
        if raw and not raw.endswith(b"\0"):
            raise ValueError("incomplete dossier tree listing")
        seen = set()
        for item in raw.split(b"\0")[:-1]:
            meta, name = item.split(b"\t", 1)
            mode, kind, oid = meta.decode("ascii").split()
            path = name.decode("utf-8")
            if not path or path in seen or not SHA.fullmatch(oid):
                raise ValueError("invalid or duplicate dossier tree metadata")
            seen.add(path)
            yield path, mode, kind, oid

    directories = {}
    for name, mode, kind, oid in entries(git("ls-tree", "-z", tree)):
        if "/" in name or name in (".", ".."):
            raise ValueError("invalid direct problem tree path")
        if kind == "tree" and mode == "040000":
            directories["problems/" + name + "/README.md"] = oid
    cards = {}
    for entry in corpus["records"]:
        cards.setdefault(entry["dossier"], []).append(entry)
    all_dossiers = sorted(set(directories) | set(index["by_dossier"]) | set(cards))
    relations = {}
    for dossier in all_dossiers:
        in_portfolio, in_records = dossier in index["by_dossier"], dossier in cards
        relations[dossier] = (
            "missing-directory" if dossier not in directories else
            "both" if in_portfolio and in_records else
            "portfolio-only" if in_portfolio else
            "record-only" if in_records else "unindexed")
    # Exact canonical names contain no Git pathspec metacharacters. Query only
    # their two immediate paths, in bounded batches; never read proof blobs.
    # Noncanonical directory names remain visible, with metadata marked unknown.
    roots = sorted(d.removesuffix("/README.md") for d, relation in relations.items()
                   if relation == "unindexed"
                   and re.fullmatch(r"problems/[a-z0-9][a-z0-9-]*", d.removesuffix("/README.md")))
    metadata = {}
    for start in range(0, len(roots), 64):
        batch = roots[start:start+64]
        paths = {root + suffix for root in batch for suffix in ("/README.md", "/results")}
        found = {}
        for path, mode, kind, oid in entries(git("ls-tree", "-z", "--full-tree", revision,
                                                 "--", *sorted(paths))):
            if path not in paths:
                raise ValueError("unexpected path in exact dossier metadata lookup")
            found[path] = (mode, kind, oid)
        for root in batch:
            readme = found.get(root + "/README.md")
            results = found.get(root + "/results")
            metadata[root + "/README.md"] = {
                "readme_blob": readme[2] if readme and readme[:2] in
                (("100644", "blob"), ("100755", "blob")) else None,
                "results_tree": results[2] if results and results[:2] == ("040000", "tree") else None,
            }
    return {"problem_tree": tree, "directories": directories, "cards": cards,
            "relations": relations, "unindexed_metadata": metadata}


def dossier_coverage_page(repo: Path, corpus: dict, query: str, offset: int, limit: int) -> dict:
    if query not in DOSSIER_RELATIONS or not 0 <= offset <= 1_000_000 or not 1 <= limit <= 20:
        raise ValueError("invalid dossier-coverage relation or paging")
    if "_dossier_coverage" not in corpus:
        corpus["_dossier_coverage"] = load_dossier_coverage(repo, corpus)
    coverage = corpus["_dossier_coverage"]
    index = corpus["_portfolio_index"]
    revision = corpus["revision"]
    root_url = "https://github.com/FlareZ123/sniper/"
    counts = dict.fromkeys(sorted(DOSSIER_RELATIONS - {"all", "unindexed-with-results"}), 0)
    counts["unindexed-with-results"] = 0  # subset, not an extra relation
    total, rows = 0, []
    for dossier, relation in coverage["relations"].items():
        counts[relation] += 1
        meta = coverage["unindexed_metadata"].get(dossier)
        has_results = meta is not None and meta["results_tree"] is not None
        counts["unindexed-with-results"] += int(has_results)
        if query not in ("all", relation) and not (query == "unindexed-with-results" and has_results):
            continue
        total += 1
        if not offset < total <= offset + limit:
            continue
        cards = coverage["cards"].get(dossier, [])
        portfolio = index["by_dossier"].get(dossier, [])
        tree = coverage["directories"].get(dossier)
        rows.append({
            "dossier": dossier, "relation": relation, "dossier_tree": tree,
            "directory_url": root_url + "tree/" + revision + "/" +
                quote(dossier.removesuffix("/README.md"), safe="/") if tree else None,
            "portfolio_row_count": len(portfolio), "portfolio_rows": portfolio[:3],
            "record_count": len(cards),
            "candidate_count": sum(c["status"] == "Candidate" for c in cards),
            "verified_count": sum(c["status"] == "Verified" for c in cards),
            "record_examples": [{k: c[k] for k in ("source", "blob", "status")} for c in cards[:3]],
            "unindexed_metadata_checked": meta is not None,
            **(meta or {}),
        })
    issues = corpus["issues"]
    return {
        "schema": "sniper-dossier-coverage-page-v1", "revision": revision,
        "kind": "dossier-coverage", "query": query,
        "problem_tree": coverage["problem_tree"], "record_tree": corpus["record_tree"],
        "portfolio_blob": index["blob"], "portfolio_row_count": index["row_count"],
        "directory_count": len(coverage["directories"]),
        "parsed_counts": corpus["parsed_counts"], "unclassified_count": len(issues),
        "unclassified_examples": issues[:5], "relation_counts": counts,
        "offset": offset, "limit": limit, "total_matching_dossiers": total,
        "next_offset": offset + limit if offset + limit < total else None, "rows": rows,
        "scope_note": ("Exact direct problem directories, literal compact portfolio rows and "
                       "successfully parsed result cards at one revision. Unindexed means neither "
                       "a row nor a parsed card, not necessarily unregistered or unresolved; closed, "
                       "shelved and support directories can be intentional. Unclassified cards may "
                       "hide further links. Unindexed-with-results is a metadata-only subset with "
                       "a tracked direct results tree, not evidence of a complete proof. Metadata "
                       "for noncanonical directory names is not probed. Missing-directory means a "
                       "row or parsed card names a nonpresent direct tree. No dossier or proof bodies read, "
                       "verdicts inferred, or changes made."),
    }


def linked_artifact_status_page(repo: Path, corpus: dict, query: str, status: str,
                                term: str, offset: int, limit: int) -> dict:
    """Locate only explicitly linked same-dossier ordinary blobs; never read them."""
    suffixes, checks = linked_artifact_options(term)
    revision = corpus["revision"]
    patterns = [re.compile(re.escape(value), re.IGNORECASE) for value in checks]
    pairs = []
    for entry in corpus["records"]:
        if entry["status"] != status:
            continue
        hits = [pattern.search(entry["checks"]) for pattern in patterns]
        if any(hit is None for hit in hits):
            continue
        root = entry["dossier"].removesuffix("/README.md") + "/"
        linked = {}
        for field in ("Proof", "Checks"):
            for _, path in local_targets(entry["source"], entry[field.lower()]):
                if (path.startswith(root) and path.casefold().endswith(tuple(suffixes))
                        and not any(ord(c) < 32 or ord(c) == 127 or 0xD800 <= ord(c) <= 0xDFFF
                                    for c in path)
                        and len(path.encode("utf-8")) <= 4096):
                    linked.setdefault(path, set()).add(field)
        for path, fields in sorted(linked.items()):
            pairs.append((entry, path, sorted(fields, key=("Proof", "Checks").index), hits))
        if len(pairs) > 20000:
            raise ValueError("LinkedArtifacts exceeds 20,000 record/link pairs; narrow suffixes or Checks")
    paths = sorted({path for _, path, _, _ in pairs})
    # Exact literal pathspecs, not globs; no recursive corpus inventory or blob
    # size requests. Cache negative as well as positive metadata across a batch.
    cache = corpus.setdefault("_linked_artifact_meta", {})
    pending = [path for path in paths if path not in cache]
    for start in range(0, len(pending), 128):
        group = pending[start:start + 128]
        stream = subprocess.check_output(
            ["git", "--literal-pathspecs", "ls-tree", "-z", "--full-tree",
             revision, "--", *group], cwd=repo)
        entries = stream.split(b"\0")
        if entries[-1] != b"":
            raise ValueError("incomplete linked artifact tree listing")
        found = {}
        for raw in entries[:-1]:
            meta, name = raw.split(b"\t", 1)
            mode, kind, oid = meta.decode("ascii").split()
            path = name.decode("utf-8")
            if path not in group or path in found:
                raise ValueError("unexpected linked artifact tree path")
            if not SHA.fullmatch(oid):
                raise ValueError("invalid linked artifact object ID")
            found[path] = (oid if kind == "blob" and mode in ("100644", "100755") else None)
        for path in group:
            cache[path] = found.get(path)
    rows, unresolved = [], []
    total = unresolved_count = 0
    matching_records, matching_files, matching_dossiers = set(), set(), set()
    base = "https://github.com/FlareZ123/sniper/blob/" + revision + "/"
    for entry, path, fields, hits in pairs:
        oid = cache[path]
        if oid is None:
            unresolved_count += 1
            if len(unresolved) < 5:
                unresolved.append({"source": entry["source"], "artifact_path": path,
                                   "linked_fields": fields})
            continue
        total += 1
        matching_records.add(entry["source"])
        matching_files.add(path)
        matching_dossiers.add(entry["dossier"])
        if not offset < total <= offset + limit:
            continue
        value = entry["checks"]
        position = min((hit.start() for hit in hits), default=0)
        start = max(0, min(position - 40, len(value) - CHECKS_CHARS))
        stop = min(start + CHECKS_CHARS, len(value))
        row = {
            "source": entry["source"], "blob": entry["blob"], "dossier": entry["dossier"],
            "status": status, "title": entry["title"][:TITLE_CHARS],
            "url": base + quote(entry["source"], safe="/") + "#L" + str(entry["line"]),
            "artifact_path": path, "artifact_blob": oid,
            "artifact_url": base + quote(path, safe="/"), "linked_fields": fields,
            "checks_line": entry["checks_line"],
            "checks_url": base + quote(entry["source"], safe="/") + "#L" + str(entry["checks_line"]),
            "checks_preview": value[start:stop], "checks_preview_start": start,
            "checks_truncated_before": start > 0, "checks_truncated_after": stop < len(value),
        }
        rows.append(row)
    issues = corpus["issues"]
    return {
        "schema": "sniper-result-linked-artifact-page-v1", "revision": revision,
        "record_tree": corpus["record_tree"], "kind": "result-status",
        "query": query, "status": status, "field_selector": "LinkedArtifacts",
        "suffixes": suffixes, "checks_literals": checks,
        "direct_entries": corpus["direct_entries"], "parsed_counts": corpus["parsed_counts"],
        "unclassified_count": len(issues), "unclassified_examples": issues[:5],
        "offset": offset, "limit": limit, "total_matching_pairs": total,
        "total_matching_records": len(matching_records), "total_matching_files": len(matching_files),
        "total_matching_dossiers": len(matching_dossiers),
        "unresolved_link_pairs": unresolved_count, "unresolved_examples": unresolved,
        "next_offset": offset + limit if offset + limit < total else None,
        "rows": rows,
        "scope_note": ("Same-record literal Checks conjunction (empty means no Checks filter) and "
                       "case-insensitive literal artifact suffixes, only explicit simple local Proof/Checks "
                       "links to ordinary tracked blobs within that record's own dossier at the pinned "
                       "revision. Unresolved pairs are missing or nonordinary at that revision. "
                       "Page units are record/file pairs, not distinct solutions. No artifact body was read "
                       "or executed; links do not establish reviewed pins, executable arguments, "
                       "completeness, correctness, novelty, or a pending obligation."),
    }


def status_page(corpus: dict, query: str, offset: int, limit: int, *, repo: Path | None = None) -> dict:
    status, selector, term = parse_query(query)
    if not 0 <= offset <= 1_000_000 or not 1 <= limit <= 20:
        raise ValueError("offset must be 0..1000000; limit must be 1..20")
    if selector == "Issues":
        issues = corpus["issues"]
        revision = corpus["revision"]
        return {
            "schema": "sniper-result-record-issues-page-v1", "revision": revision,
            "record_tree": corpus["record_tree"], "kind": "result-status",
            "query": query, "selection": "Unclassified",
            "direct_entries": corpus["direct_entries"],
            "parsed_counts": corpus["parsed_counts"], "unclassified_count": len(issues),
            "offset": offset, "limit": limit, "total_matching_entries": len(issues),
            "next_offset": offset + limit if offset + limit < len(issues) else None,
            "rows": [{**issue,
                      "url": "https://github.com/FlareZ123/sniper/blob/" + revision + "/" +
                             quote(issue["source"], safe="/")}
                     for issue in issues[offset:offset + limit]],
            "scope_note": ("Structural lookup only; no mathematical status inferred. "
                           "Do not promote, withdraw, or change counters based on these rows alone."),
        }
    explicit = "@" in query.partition(":")[0]
    literals = checks_any_literals(term) if selector == "ChecksAny" else None
    alternatives = [re.compile(re.escape(value), re.IGNORECASE) for value in literals] if literals is not None else []
    fields = ("Proof", "Checks") if selector == "Evidence" else ("Checks",) if literals is not None else (selector,)
    if selector in ("Lean", "LeanLinked", "LeanLinkedChecks"):
        if repo is None:
            raise ValueError("Lean path lookup requires the pinned research repository")
        checks = (checks_any_literals(term, selector=selector, minimum=1)
                  if selector == "LeanLinkedChecks" else None)
        return lean_status_page(repo, corpus, query, status, "" if checks is not None else term,
                                offset, limit, linked_only=selector != "Lean", checks_literals=checks)
    if selector == "LinkedArtifacts":
        if repo is None:
            raise ValueError("linked artifact lookup requires the pinned research repository")
        return linked_artifact_status_page(repo, corpus, query, status, term, offset, limit)
    if selector == "Portfolio":
        if repo is None:
            raise ValueError("portfolio link lookup requires the pinned research repository")
        return portfolio_status_page(repo, corpus, query, status, term, offset, limit)
    pattern = re.compile(re.escape(term), re.IGNORECASE) if term and literals is None else None
    rows = []
    total = 0
    revision = corpus["revision"]
    for entry in corpus["records"]:
        if entry["status"] != status:
            continue
        if literals is not None:
            hits = [(i, match) for i, alternative in enumerate(alternatives)
                    if (match := alternative.search(entry["checks"])) is not None]
            if not hits:
                continue
            # One record regardless of how many alternatives match. For the
            # preview choose the earliest occurrence; ties use input order.
            matches = [("Checks", min(hits, key=lambda hit: hit[1].start())[1])]
        else:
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
            **({"matched_literal_indices": [i for i, _ in hits]} if literals is not None else {}),
            "url": url + "#L" + str(anchor),
        })
    issues = corpus["issues"]
    return {
        "schema": "sniper-result-status-page-v1", "revision": revision,
        "record_tree": corpus["record_tree"], "kind": "result-status",
        "query": query, "status": status, "checks_literal": term if selector == "Checks" else "",
        **({"field_selector": selector, "field_literals": literals} if literals is not None else
           {"field_selector": selector, "field_literal": term} if explicit else {}),
        "direct_entries": corpus["direct_entries"],
        "parsed_counts": corpus["parsed_counts"],
        "unclassified_count": len(issues), "unclassified_examples": issues[:5],
        "offset": offset, "limit": limit, "total_matching_records": total,
        "next_offset": offset + limit if offset + limit < total else None,
        "rows": rows,
        "scope_note": ("Written record status and literal " +
                       ("Checks alternatives (union)" if literals is not None else selector) +
                       (" (Proof or Checks)" if selector == "Evidence" else "") +
                       " text only; not a review, novelty verdict, or distinct-solution recount. Unclassified entries are excluded from matching."),
    }
