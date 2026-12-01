#!/usr/bin/env python3
"""Read-only, revision-pinned lookup of problem evidence in the shared catalogs."""
from __future__ import annotations

import argparse
import posixpath
import re
import subprocess
from pathlib import Path
from urllib.parse import quote, unquote

ROOT = Path(__file__).resolve().parents[1]
INDEXES = (
    "problems/README.md",
    "results/README.md",
    "results/complete-solutions.md",
    "results/candidate-solutions.md",
    "results/partial-results.md",
)
# The canonical catalogs use simple inline Markdown links. This is intentionally
# not a general Markdown parser; reference links, raw URLs and anchors are not audited.
INLINE_LINK = re.compile(r"\]\(([^()\s]+)\)")
SCHEME = re.compile(r"^[A-Za-z][A-Za-z0-9+.-]*:")
SLUG = re.compile(r"[A-Za-z0-9][A-Za-z0-9_.-]*\Z")
FENCE = re.compile(r"^\s*(`{3,}|~{3,})")


def local_targets(source: str, markdown: str):
    """Yield (1-based line, resolved repository path) for simple local links."""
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
        for match in INLINE_LINK.finditer(line):
            target = match.group(1)
            if target.startswith(("#", "/")) or SCHEME.match(target):
                continue
            path = unquote(target.split("#", 1)[0].split("?", 1)[0])
            if path:
                yield number, posixpath.normpath(posixpath.join(posixpath.dirname(source), path))


def lookup(slug: str, source: str, markdown: str) -> list[int]:
    prefix = f"problems/{slug}/"
    return sorted({n for n, path in local_targets(source, markdown)
                   if path == prefix.rstrip("/") or path.startswith(prefix)})


def evidence(slug: str, documents: dict[str, str], paths: set[str]):
    """Return unique in-problem targets with status and all source locations."""
    root = f"problems/{slug}"
    references: dict[str, set[tuple[str, int]]] = {}
    for source, markdown in documents.items():
        for number, target in local_targets(source, markdown):
            if target == root or target.startswith(root + "/"):
                references.setdefault(target, set()).add((source, number))
    directories = set()
    for path in paths:
        parent = posixpath.dirname(path)
        while parent:
            directories.add(parent)
            parent = posixpath.dirname(parent)
    return [(target, "file" if target in paths else "directory" if target in directories else "missing",
             sorted(locations)) for target, locations in sorted(references.items())]


def audit(documents: dict[str, str], paths: set[str]) -> list[tuple[str, int, str]]:
    entries = set(paths)
    for path in paths:
        parent = posixpath.dirname(path)
        while parent:
            entries.add(parent)
            parent = posixpath.dirname(parent)
    return [(source, n, target) for source, markdown in documents.items()
            for n, target in local_targets(source, markdown) if target not in entries]


def git(*args: str) -> str:
    return subprocess.check_output(["git", *args], cwd=ROOT, text=True, encoding="utf-8")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("slug", nargs="?", help="exact problem directory name")
    parser.add_argument("--rev", default="HEAD", help="Git revision (default HEAD)")
    output = parser.add_mutually_exclusive_group()
    output.add_argument("--full", action="store_true", help="print complete matching lines")
    output.add_argument("--evidence", action="store_true", help="inventory unique linked problem-local evidence, including the problem README")
    parser.add_argument("--check-links", action="store_true", help="audit simple local links in the five indexes")
    args = parser.parse_args()
    if args.check_links == bool(args.slug):
        parser.error("specify exactly one of a problem slug or --check-links")
    if args.check_links and (args.full or args.evidence):
        parser.error("--check-links takes neither --full nor --evidence")
    if args.slug and not SLUG.fullmatch(args.slug):
        parser.error("use an exact problem directory name, not a path or pattern")
    try:
        rev = git("rev-parse", "--verify", "--end-of-options", args.rev + "^{commit}").strip()
        paths = set(git("ls-tree", "-r", "--name-only", "-z", rev).split("\0")) - {""}
        if args.slug and not any(p.startswith(f"problems/{args.slug}/") for p in paths):
            parser.error(f"problem directory not tracked at {rev}: {args.slug}")
        documents = {p: git("show", f"{rev}:{p}") for p in INDEXES}
        if args.evidence:
            problem_readme = f"problems/{args.slug}/README.md"
            if problem_readme in paths:
                documents[problem_readme] = git("show", f"{rev}:{problem_readme}")
    except subprocess.CalledProcessError as exc:
        parser.exit(2, f"Unable to read committed indexes: {exc}\n")
    print(f"Revision: {rev}")
    if args.check_links:
        missing = audit(documents, paths)
        for source, n, target in missing:
            print(f"{source}:{n}: missing tracked target {target}")
        print(f"{len(missing)} unresolved simple local links; anchors and external URLs not checked.")
        return int(bool(missing))
    if args.evidence:
        if problem_readme not in documents:
            print(f"Note: no tracked {problem_readme} at this revision.")
        rows = evidence(args.slug, documents, paths)
        missing = 0
        for target, status, locations in rows:
            print(f"{status:9} {target}")
            if status == "missing":
                missing += 1
            else:
                view = "tree" if status == "directory" else "blob"
                print(f"  https://github.com/FlareZ123/sniper/{view}/{rev}/{quote(target, safe='/')}")
            by_source: dict[str, list[str]] = {}
            for source, n in locations:
                by_source.setdefault(source, []).append(str(n))
            print("  cited by " + "; ".join(f"{source}:{','.join(numbers)}"
                                          for source, numbers in by_source.items()))
        print(f"{len(rows)} unique linked targets; {missing} missing. "
              "Problem-local simple links only; not a complete file inventory or evidence review.")
        return int(bool(missing))
    count = 0
    for source, markdown in documents.items():
        lines = markdown.splitlines()
        for n in lookup(args.slug, source, markdown):
            count += 1
            print(f"{source}:{n}  https://github.com/FlareZ123/sniper/blob/{rev}/{source}#L{n}")
            if args.full:
                print(lines[n - 1])
    print(f"{count} matching lines; results are link-based, not an exhaustive text search.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
