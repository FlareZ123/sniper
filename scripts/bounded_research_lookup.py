#!/usr/bin/env python3
"""Bounded, exact-revision navigation across canonical research documents.

Uses the existing research_lookup parser and direct-shard scope. The controller
must be from a trusted checkout; the target repository contributes Git data only.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import re
import subprocess
from pathlib import Path
from urllib.parse import quote

import research_lookup as lookup
import result_record_lookup as result_lookup

SHA = re.compile(r"[0-9a-f]{40}\Z")
PREVIEW_CHARS = 360
MAX_LIMIT = 20
MAX_OFFSET = 1_000_000


def validate(revision: str, kind: str, query: str, offset: int, limit: int) -> None:
    if not SHA.fullmatch(revision):
        raise ValueError("use a full lowercase 40-character commit SHA")
    if kind not in ("slug", "literal", "result-status", "dossier-coverage"):
        raise ValueError("kind must be slug, literal, result-status or dossier-coverage")
    if kind == "dossier-coverage" and query not in result_lookup.DOSSIER_RELATIONS:
        raise ValueError("unknown dossier-coverage relation")
    if kind == "result-status":
        result_lookup.parse_query(query)
    if not query.strip() or len(query) > 200 or any(ord(c) < 32 or ord(c) == 127 for c in query):
        raise ValueError("query must be nonempty single-line text of at most 200 characters")
    if kind == "slug" and not lookup.SLUG.fullmatch(query):
        raise ValueError("slug must be an exact ordinary problem directory name")
    if not 0 <= offset <= MAX_OFFSET or not 1 <= limit <= MAX_LIMIT:
        raise ValueError("offset must be 0..1000000; limit must be 1..20")


def preview(line: str, position: int) -> dict:
    start = max(0, min(position - 100, len(line) - PREVIEW_CHARS))
    stop = min(start + PREVIEW_CHARS, len(line))
    return {
        "preview": line[start:stop],
        "preview_start": start,
        "line_characters": len(line),
        "truncated_before": start > 0,
        "truncated_after": stop < len(line),
    }


def _lookup_loaded_page(revision: str, kind: str, query: str, offset: int, limit: int,
                        include_details: bool, tracked: set[str],
                        documents: dict[str, str], blobs: dict[str, str]) -> dict:
    pattern = re.compile(re.escape(query), re.IGNORECASE if kind == "literal" else 0)
    rows = []
    total = 0
    for source, markdown in documents.items():
        # Match local links exactly as research_lookup does; a line linking
        # twice into the same problem still counts once. Literal mode scans
        # unfenced lines, without interpreting Markdown status or semantics.
        link_lines = set(lookup.lookup(query, source, markdown)) if kind == "slug" else None
        for number, line in lookup.unfenced_lines(markdown):
            match = pattern.search(line)
            qualifies = number in link_lines if link_lines is not None else match is not None
            if not qualifies:
                continue
            total += 1
            if not offset < total <= offset + limit:
                continue
            if source not in blobs:
                blob = lookup.git("rev-parse", "--verify", "--end-of-options", revision + ":" + source).strip()
                if not SHA.fullmatch(blob):
                    raise ValueError("invalid source blob identity")
                blobs[source] = blob
            position = match.start() if match else 0
            rows.append({
                "source": source, "line": number, "blob": blobs[source],
                "url": "https://github.com/FlareZ123/sniper/blob/" + revision + "/" +
                       quote(source, safe="/") + "#L" + str(number),
                **preview(line, position),
            })
    result = {
        "schema": "sniper-bounded-research-lookup-v1",
        "revision": revision, "kind": kind, "query": query,
        "include_details": include_details,
        "canonical_sources": [p for p in documents if p in lookup.INDEXES],
        "detail_source_count": sum(bool(lookup.DETAIL_SHARD.fullmatch(p)) for p in documents),
        **({"result_record_source_count": count} if
           (count := sum(bool(lookup.RECORD_PATH.fullmatch(p)) for p in documents)) else {}),
        "offset": offset, "limit": limit, "total_matching_lines": total,
        "next_offset": offset + limit if offset + limit < total else None,
        "rows": rows,
    }
    if kind == "slug":
        result["problem_directory_tracked"] = any(
            p.startswith("problems/" + query + "/") for p in tracked
        )
    return result


def lookup_pages(repo: Path, revision: str,
                 requests: list[tuple[str, str, int, int]], *,
                 include_details: bool = False) -> list[dict]:
    """Evaluate validated search requests against one loaded immutable corpus."""
    if not requests:
        return []
    for kind, query, offset, limit in requests:
        validate(revision, kind, query, offset, limit)
    previous_root = lookup.ROOT
    lookup.ROOT = repo.resolve()
    try:
        actual = lookup.git("rev-parse", "--verify", "--end-of-options", revision + "^{commit}").strip()
        if actual != revision:
            raise ValueError("requested SHA does not identify that exact commit")
        status_corpus = (result_lookup.load_result_records(repo, revision)
                         if any(kind in ("result-status", "dossier-coverage") for kind, *_ in requests) else None)
        if any(kind in ("slug", "literal") for kind, *_ in requests):
            tracked = set(lookup.git("ls-tree", "-r", "--name-only", "-z", revision).split("\0")) - {""}
            documents = lookup.research_documents(revision, tracked, include_details=include_details)
        blobs: dict[str, str] = {}
        return [result_lookup.status_page(status_corpus, query, offset, limit, repo=repo)
                if kind == "result-status" else
                result_lookup.dossier_coverage_page(repo, status_corpus, query, offset, limit)
                if kind == "dossier-coverage" else
                _lookup_loaded_page(revision, kind, query, offset, limit, include_details,
                                    tracked, documents, blobs)
                for kind, query, offset, limit in requests]
    finally:
        lookup.ROOT = previous_root


def lookup_page(repo: Path, revision: str, kind: str, query: str, *,
                offset: int = 0, limit: int = 10, include_details: bool = False) -> dict:
    return lookup_pages(repo, revision, [(kind, query, offset, limit)],
                        include_details=include_details)[0]



def record_page(repo: Path, revision: str, source: str, line: int,
                expected_blob: str, *, offset: int = 0, limit: int = 1200,
                _source_cache: dict | None = None) -> dict:
    """Retrieve a bounded exact logical line from a pinned canonical source.

    Match the discovery parser's one-based splitlines() numbering. The
    returned text excludes the line terminator; its exact separate value and
    full physical-line hash are supplied. Offsets count Unicode code points,
    not encoded bytes. The entire underlying Git blob is verified
    inside CI, never sent through the connector.
    """
    if not SHA.fullmatch(revision) or not SHA.fullmatch(expected_blob):
        raise ValueError("record mode requires exact lowercase commit and source blob SHAs")
    if (source not in lookup.INDEXES and not lookup.DETAIL_SHARD.fullmatch(source)
            and not lookup.RECORD_PATH.fullmatch(source)):
        raise ValueError("record mode requires an exact canonical index, result record or direct detail-shard path")
    if not 1 <= line <= 1_000_000 or offset < 0 or not 1 <= limit <= 2000:
        raise ValueError("record mode requires line 1..1000000, offset >= 0 and limit 1..2000")
    # Only a batch-local, one-source cache: repeated adjacent pages share
    # one exact byte/hash check without retaining every 64 MiB source.
    cache_key = (repo.resolve(), revision, source, expected_blob)
    if _source_cache is not None and cache_key in _source_cache:
        oid, size, lines = _source_cache[cache_key]
    else:
        if _source_cache is not None:
            _source_cache.clear()
        def git_bytes(*args):
            return subprocess.check_output(["git", *args], cwd=repo)
        actual = git_bytes("rev-parse", "--verify", "--end-of-options",
                           revision + "^{commit}").decode("ascii").strip()
        if actual != revision:
            raise ValueError("requested SHA does not identify that exact commit")
        entry = git_bytes("ls-tree", "-z", revision, "--", source).decode("utf-8")
        fields = entry.rstrip("\0").split("\t")
        if len(fields) != 2 or fields[1] != source:
            raise ValueError("missing or ambiguous exact source path")
        mode, kind, oid = fields[0].split()
        if mode not in ("100644", "100755") or kind != "blob" or oid != expected_blob:
            raise ValueError("source is not an ordinary file at the expected blob pin")
        size = int(git_bytes("cat-file", "-s", oid))
        if not 0 <= size <= 64 * 1024 * 1024:
            raise ValueError("source exceeds the 64 MiB CI record-read safety bound")
        blob = git_bytes("cat-file", "blob", oid)
        actual_oid = hashlib.sha1(("blob " + str(len(blob)) + "\0").encode("ascii") + blob).hexdigest()
        if len(blob) != size or actual_oid != oid or b"\0" in blob:
            raise ValueError("source byte length, Git object hash or text integrity mismatch")
        lines = blob.decode("utf-8").splitlines(keepends=True)
        if _source_cache is not None:
            _source_cache[cache_key] = (oid, size, lines)
    if not 1 <= line <= len(lines):
        raise ValueError("line outside exact source")
    physical_line = lines[line - 1]
    record = physical_line.splitlines()[0]
    line_ending = physical_line[len(record):]
    if offset > len(record):
        raise ValueError("character offset outside exact record")
    stop = min(offset + limit, len(record))
    return {
        "schema": "sniper-pinned-research-record-v1",
        "revision": revision, "source": source, "blob": oid, "blob_bytes": size,
        "line": line, "line_characters": len(record),
        "line_sha256": hashlib.sha256(record.encode("utf-8")).hexdigest(),
        "line_ending": line_ending,
        "physical_line_sha256": hashlib.sha256(physical_line.encode("utf-8")).hexdigest(),
        "offset": offset, "limit": limit,
        "next_offset": stop if stop < len(record) else None,
        "text": record[offset:stop],
        "url": "https://github.com/FlareZ123/sniper/blob/" + revision + "/" +
               quote(source, safe="/") + "#L" + str(line),
    }


MAX_BATCH_CASES = 8
MAX_BATCH_TEXT_CHARS = 16000


def batch_page(repo: Path, revision: str, query: str, *,
               include_details: bool = False) -> dict:
    """Run 1–8 independent bounded searches or exact record slices at one pin."""
    if not SHA.fullmatch(revision):
        raise ValueError("batch requires a full lowercase 40-character commit SHA")
    if len(query) > 16000:
        raise ValueError("batch JSON exceeds 16000 characters")

    def unique_keys(pairs):
        obj = {}
        for key, value in pairs:
            if key in obj:
                raise ValueError("duplicate batch JSON key: " + key)
            obj[key] = value
        return obj

    cases = json.loads(query, object_pairs_hook=unique_keys)
    if not isinstance(cases, list) or not 1 <= len(cases) <= MAX_BATCH_CASES:
        raise ValueError("batch must be a JSON array of 1..8 cases")
    normalized = []
    searches = []
    text_budget = 0
    for index, case in enumerate(cases):
        if not isinstance(case, dict):
            raise ValueError(f"batch case {index}: expected an object")
        kind = case.get("kind")
        target = case.get("query")
        common = {"kind", "query", "offset", "limit"}
        allowed = common | ({"line", "expected_blob"} if kind == "record" else set())
        if kind not in ("slug", "literal", "record", "result-status", "dossier-coverage") or not isinstance(target, str) or set(case) - allowed:
            raise ValueError(f"batch case {index}: invalid kind, query or extra fields")
        offset = case.get("offset", 0)
        limit = case.get("limit", 1200 if kind == "record" else 10)
        if type(offset) is not int or type(limit) is not int:
            raise ValueError(f"batch case {index}: offset and limit must be integers")
        if kind == "record":
            line, pin = case.get("line"), case.get("expected_blob")
            if (type(line) is not int or not 1 <= line <= 1_000_000 or
                    not isinstance(pin, str) or not SHA.fullmatch(pin) or
                    (target not in lookup.INDEXES and not lookup.DETAIL_SHARD.fullmatch(target)
                     and not lookup.RECORD_PATH.fullmatch(target)) or
                    offset < 0 or not 1 <= limit <= 2000):
                raise ValueError(f"batch case {index}: invalid exact record request")
            normalized.append((kind, target, offset, limit, line, pin))
            text_budget += limit
        else:
            validate(revision, kind, target, offset, limit)
            searches.append((kind, target, offset, limit))
            normalized.append((kind, target, offset, limit, None, None))
            text_budget += limit * PREVIEW_CHARS
    if text_budget > MAX_BATCH_TEXT_CHARS:
        raise ValueError("batch requested preview/text budget exceeds 16000 Unicode characters")

    # A single corpus load and shared source-pin cache for all discovery
    # requests; exact record pages have their own bounded, verified cache.
    search_pages = iter(lookup_pages(repo, revision, searches, include_details=include_details))
    record_cache = {}
    pages = []
    for index, (kind, target, offset, limit, line, pin) in enumerate(normalized):
        if kind == "record":
            page = record_page(repo, revision, target, line, pin, offset=offset,
                               limit=limit, _source_cache=record_cache)
        else:
            page = next(search_pages)
        pages.append({"index": index, "page": page})
    return {"schema": "sniper-bounded-research-batch-v1", "revision": revision,
            "include_details": include_details, "case_count": len(pages), "cases": pages}


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo", type=Path, default=lookup.ROOT)
    parser.add_argument("--revision", required=True)
    parser.add_argument("--kind", choices=("slug", "literal", "record", "batch", "result-status", "dossier-coverage"), required=True)
    parser.add_argument("--query", required=True)
    parser.add_argument("--offset", type=int, default=0)
    parser.add_argument("--limit", type=int, default=10)
    parser.add_argument("--line", type=int, default=0)
    parser.add_argument("--expected-blob", default="")
    parser.add_argument("--include-details", action="store_true")
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    try:
        if args.kind == "batch":
            if args.offset != 0 or args.limit != 10 or args.line != 0 or args.expected_blob:
                raise ValueError("batch uses per-case paging and pins; leave top-level offset, limit, line and expected-blob at defaults")
            result = batch_page(args.repo, args.revision, args.query, include_details=args.include_details)
        elif args.kind == "record":
            result = record_page(args.repo, args.revision, args.query, args.line,
                                 args.expected_blob, offset=args.offset, limit=args.limit)
        else:
            result = lookup_page(args.repo, args.revision, args.kind, args.query,
                                 offset=args.offset, limit=args.limit,
                                 include_details=args.include_details)
    except (ValueError, OSError, subprocess.CalledProcessError) as exc:
        parser.exit(2, f"Lookup failed: {exc}\n")
    if args.output:
        args.output.write_text(json.dumps(result, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    # Each record is one ASCII JSON line, not arbitrary Markdown or a GitHub
    # workflow command. Keep logs bounded even when the matched line is huge.
    if args.kind == "batch":
        print(json.dumps({k: v for k, v in result.items() if k != "cases"}, ensure_ascii=True))
        for case in result["cases"]:
            page = case["page"]
            print(json.dumps({"case": case["index"], "page": {k: v for k, v in page.items() if k != "rows"}},
                             ensure_ascii=True))
            for row in page.get("rows", []):
                print(json.dumps({"case": case["index"], "row": row}, ensure_ascii=True))
    elif args.kind == "record":
        print(json.dumps(result, ensure_ascii=True))
    else:
        print(json.dumps({k: v for k, v in result.items() if k != "rows"}, ensure_ascii=True))
        for row in result["rows"]:
            print(json.dumps(row, ensure_ascii=True))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
