#!/usr/bin/env python3
"""Read-only inventory of every tracked file in one problem at a committed revision."""
from __future__ import annotations

import argparse
import subprocess
from urllib.parse import quote

from research_lookup import SLUG, evidence, git, index_paths


def parse_tree(raw: str) -> dict[str, tuple[str, str, int | None]]:
    """Parse NUL-delimited git ls-tree -r -l output, preserving spaces and tabs in paths."""
    entries = {}
    for record in raw.split("\0"):
        if not record:
            continue
        metadata, path = record.split("\t", 1)
        _, kind, sha, size = metadata.split()
        entries[path] = (kind, sha, None if size == "-" else int(size))
    return entries


def inventory(slug: str, documents: dict[str, str], entries: dict):
    """Return tracked entries with direct citation locations, plus non-file references."""
    prefix = f"problems/{slug}/"
    selected = {p: metadata for p, metadata in entries.items() if p.startswith(prefix)}
    linked = {p: (status, locations) for p, status, locations in evidence(slug, documents, set(selected))}
    files = [(p, *metadata, linked.get(p, (None, []))[1]) for p, metadata in sorted(selected.items())]
    nonfiles = [(p, status, locations) for p, (status, locations) in linked.items() if p not in selected]
    return files, nonfiles


def format_locations(locations: list[tuple[str, int]]) -> str:
    by_source: dict[str, list[str]] = {}
    for source, number in locations:
        by_source.setdefault(source, []).append(str(number))
    return "; ".join(f"{source}:{','.join(numbers)}" for source, numbers in by_source.items())


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("slug", help="exact problem directory name")
    parser.add_argument("--rev", default="HEAD", help="Git revision (default HEAD)")
    args = parser.parse_args()
    if not SLUG.fullmatch(args.slug):
        parser.error("use an exact problem directory name, not a path or pattern")
    prefix = f"problems/{args.slug}/"
    try:
        rev = git("rev-parse", "--verify", "--end-of-options", args.rev + "^{commit}").strip()
        entries = parse_tree(git("ls-tree", "-r", "-l", "-z", "--full-tree", rev, "--", prefix))
        if not entries:
            parser.error(f"problem directory not tracked at {rev}: {args.slug}")
        documents = {p: git("show", f"{rev}:{p}") for p in index_paths(rev)}
        readme = prefix + "README.md"
        if readme in entries and entries[readme][0] == "blob":
            documents[readme] = git("show", f"{rev}:{readme}")
    except subprocess.CalledProcessError as exc:
        parser.exit(2, f"Unable to read committed inventory: {exc}\n")
    print(f"Revision: {rev}")
    if readme not in documents:
        print(f"Note: no tracked blob {readme} at this revision.")
    files, nonfiles = inventory(args.slug, documents, entries)
    cited = 0
    for path, kind, sha, size, locations in files:
        cited += bool(locations)
        status = "cited" if locations else "not-cited"
        size_text = str(size) if size is not None else "-"
        print(f"{status:9} {kind} {sha} {size_text:>8} {path}")
        if kind == "blob":
            print(f"  https://github.com/FlareZ123/sniper/blob/{rev}/{quote(path, safe='/')}")
        if locations:
            print("  cited by " + format_locations(locations))
    missing = 0
    for path, status, locations in nonfiles:
        missing += status == "missing"
        print(f"{status:9} {path}: {format_locations(locations)}")
    print(f"{len(files)} tracked entries; {cited} directly cited; {len(files) - cited} not directly cited; "
          f"{missing} missing linked targets.")
    print("Only simple local links from the canonical research indexes and this problem README are checked. "
          "Not-cited is not orphaned, unreviewed, or incorrect; directory links do not cite every contained file.")
    return int(bool(missing))


if __name__ == "__main__":
    raise SystemExit(main())
