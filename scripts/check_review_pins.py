#!/usr/bin/env python3
"""Read-only audit of explicit link-and-blob pairs in research catalogs."""
from __future__ import annotations

import argparse
import re
import subprocess
from pathlib import Path

from research_lookup import DETAIL_SHARD, FENCE, local_targets, research_documents

ROOT = Path(__file__).resolve().parents[1]
# Only adjacent, explicitly labelled blob hashes are paired. Never guess which
# file a detached hash, review prose, or abbreviated commit refers to.
PIN = re.compile(
    r"\]\(([^()\s]+)\)[ \t]*(?:[,;][ \t]*|\([ \t]*)?`?"
    r"(?:at[ \t]+)?(?:(?:exact|pinned)[ \t]+)?blob[ \t]+`?"
    r"([0-9a-f]{40})(?![0-9a-f])`?", re.IGNORECASE,
)
HISTORICAL = re.compile(
    r"https://github\.com/FlareZ123/sniper/blob/[0-9a-f]{40}/problems/[^#?]+"
    r"(?:[?#].*)?\Z", re.IGNORECASE,
)


def extract_pins(source: str, markdown: str):
    """Yield source, line, linked path or historical URL, hash, and pin kind."""
    fence = None
    for number, line in enumerate(markdown.splitlines(), 1):
        marker = FENCE.match(line)
        if marker:
            token = marker.group(1)
            if fence is None:
                fence = token
            elif token[0] == fence[0] and len(token) >= len(fence):
                fence = None
            continue
        if fence is not None:
            continue
        for match in PIN.finditer(line):
            target, sha = match.groups()
            if HISTORICAL.fullmatch(target):
                yield source, number, target, sha.lower(), "historical"
                continue
            for _, path in local_targets(source, match.group(0)):
                if path.startswith("problems/"):
                    yield source, number, path, sha.lower(), "local"


def parse_tree(raw: str) -> dict[str, str]:
    blobs = {}
    for record in raw.split("\0"):
        if not record:
            continue
        metadata, path = record.split("\t", 1)
        _, kind, sha = metadata.split()
        if kind == "blob":
            blobs[path] = sha
    return blobs


def compare(expected: str, actual: str | None) -> str:
    if actual is None:
        return "missing"
    return "match" if actual == expected else "different"


def git(*args: str) -> str:
    return subprocess.check_output(["git", *args], cwd=ROOT, text=True, encoding="utf-8")


def report_pins(pins, blobs, *, issues_only: bool = False, emit=print) -> int:
    """Report all counts and nonmatches; optionally suppress successful per-pin lines."""
    counts = dict(match=0, different=0, missing=0, historical=0)
    for source, number, path, expected, kind in pins:
        location = f"{source}:{number}" if number else source
        if kind == "historical":
            counts[kind] += 1
            emit(f"historical (not checked) {location}: {path} expected={expected}")
            continue
        actual = blobs.get(path)
        status = compare(expected, actual)
        counts[status] += 1
        if not issues_only or status != "match":
            emit(f"{status:9} {location}: {path} expected={expected} actual={actual or '-'}")
    emit("Explicit pin references: " + ", ".join(f"{v} {k}" for k, v in counts.items()))
    emit("Only adjacent full-blob pins are checked. Historical URLs and unpaired hashes are not checked; "
          "a changed blob is a review handoff, not a mathematical verdict.")
    return int(bool(counts["different"] or counts["missing"]))


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rev", default="HEAD", help="committed revision to inspect")
    parser.add_argument("--expect", nargs=2, action="append", metavar=("PATH", "BLOB"),
                        help="compare an exact tracked path and full blob SHA; repeatable; skips catalog scan")
    parser.add_argument("--include-details", action="store_true", help="scan complete tracked detail shards directly linked from the canonical indexes (one hop)")
    parser.add_argument("--issues-only", action="store_true", help="suppress matching per-pin lines; retain all counts, differences, missing and historical records")
    args = parser.parse_args()
    if args.expect and args.include_details:
        parser.error("--include-details cannot be combined with --expect")
    if args.expect and any(not re.fullmatch(r"[0-9a-fA-F]{40}", sha) for _, sha in args.expect):
        parser.error("--expect requires a full 40-hex Git blob SHA")
    try:
        rev = git("rev-parse", "--verify", "--end-of-options", args.rev + "^{commit}").strip()
        blobs = parse_tree(git("ls-tree", "-r", "-z", rev))
        if args.expect:
            pins = [("manual", 0, path, sha.lower(), "local") for path, sha in args.expect]
        else:
            documents = research_documents(rev, set(blobs), include_details=args.include_details)
            pins = [pin for source, markdown in documents.items() for pin in extract_pins(source, markdown)]
    except subprocess.CalledProcessError as exc:
        parser.exit(2, f"Unable to read committed revision: {exc}\n")
    print(f"Revision: {rev}")
    if args.include_details:
        print(f"Expanded scope: {sum(bool(DETAIL_SHARD.fullmatch(p)) for p in documents)} directly linked detail shard files; full files, including historical account text. No recursive shard traversal.")
    return report_pins(pins, blobs, issues_only=args.issues_only)


if __name__ == "__main__":
    raise SystemExit(main())
