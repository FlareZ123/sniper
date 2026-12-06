#!/usr/bin/env python3
"""Bounded, exact-revision navigation across canonical research documents.

Uses the existing research_lookup parser and direct-shard scope. The controller
must be from a trusted checkout; the target repository contributes Git data only.
"""
from __future__ import annotations

import argparse
import json
import re
import subprocess
from pathlib import Path
from urllib.parse import quote

import research_lookup as lookup

SHA = re.compile(r"[0-9a-f]{40}\Z")
PREVIEW_CHARS = 360
MAX_LIMIT = 20
MAX_OFFSET = 1_000_000


def validate(revision: str, kind: str, query: str, offset: int, limit: int) -> None:
    if not SHA.fullmatch(revision):
        raise ValueError("use a full lowercase 40-character commit SHA")
    if kind not in ("slug", "literal"):
        raise ValueError("kind must be slug or literal")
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


def lookup_page(repo: Path, revision: str, kind: str, query: str, *,
                offset: int = 0, limit: int = 10, include_details: bool = False) -> dict:
    validate(revision, kind, query, offset, limit)
    previous_root = lookup.ROOT
    lookup.ROOT = repo.resolve()
    try:
        # A tag/tree/object is not accepted as a substitute for the requested commit.
        actual = lookup.git("rev-parse", "--verify", "--end-of-options", revision + "^{commit}").strip()
        if actual != revision:
            raise ValueError("requested SHA does not identify that exact commit")
        tracked = set(lookup.git("ls-tree", "-r", "--name-only", "-z", revision).split("\0")) - {""}
        documents = lookup.research_documents(revision, tracked, include_details=include_details)
        pattern = re.compile(re.escape(query), re.IGNORECASE if kind == "literal" else 0)
        rows = []
        total = 0
        blobs = {}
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
            "offset": offset, "limit": limit, "total_matching_lines": total,
            "next_offset": offset + limit if offset + limit < total else None,
            "rows": rows,
        }
        if kind == "slug":
            result["problem_directory_tracked"] = any(
                p.startswith("problems/" + query + "/") for p in tracked
            )
        return result
    finally:
        lookup.ROOT = previous_root


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo", type=Path, default=lookup.ROOT)
    parser.add_argument("--revision", required=True)
    parser.add_argument("--kind", choices=("slug", "literal"), required=True)
    parser.add_argument("--query", required=True)
    parser.add_argument("--offset", type=int, default=0)
    parser.add_argument("--limit", type=int, default=10)
    parser.add_argument("--include-details", action="store_true")
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    try:
        result = lookup_page(args.repo, args.revision, args.kind, args.query,
                             offset=args.offset, limit=args.limit,
                             include_details=args.include_details)
    except (ValueError, OSError, subprocess.CalledProcessError) as exc:
        parser.exit(2, f"Lookup failed: {exc}\n")
    if args.output:
        args.output.write_text(json.dumps(result, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    # Each record is one ASCII JSON line, not arbitrary Markdown or a GitHub
    # workflow command. Keep logs bounded even when the matched line is huge.
    print(json.dumps({k: v for k, v in result.items() if k != "rows"}, ensure_ascii=True))
    for row in result["rows"]:
        print(json.dumps(row, ensure_ascii=True))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
