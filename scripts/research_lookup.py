#!/usr/bin/env python3
"""Read-only, revision-pinned lookup of problem evidence in the shared catalogs."""
from __future__ import annotations

import argparse
import hashlib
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
    "results/extended-synthesis.md",
    "results/current-findings-detail.md",
)


RECORD_PATH = re.compile(r"results/records/[a-z0-9][a-z0-9-]*\.md")


def index_paths(rev: str) -> tuple[str, ...]:
    """Select records on the new layout, and retain exact historical catalog lookup."""
    companions = INDEXES[5:]
    records_dir = "results/records"
    tracked = set(git("ls-tree", "--name-only", rev, "--", *companions, records_dir).splitlines())
    if records_dir in tracked:
        cards = git("ls-tree", "-r", "--name-only", rev, "--", records_dir).splitlines()
        return INDEXES[:2] + tuple(sorted(p for p in cards if RECORD_PATH.fullmatch(p)))
    return INDEXES[:5] + tuple(p for p in companions if p in tracked)
# The canonical catalogs use simple inline Markdown links. This is intentionally
# not a general Markdown parser; reference links, raw URLs and ordinary anchors are not audited.
INLINE_LINK = re.compile(r"\]\(([^()\s]+)\)")
SCHEME = re.compile(r"^[A-Za-z][A-Za-z0-9+.-]*:")
SLUG = re.compile(r"[A-Za-z0-9][A-Za-z0-9_.-]*\Z")
FENCE = re.compile(r"^\s*(`{3,}|~{3,})")


def unfenced_lines(markdown: str):
    """Yield numbered lines outside fenced code blocks."""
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
        if fence is None:
            yield number, line


def local_targets(source: str, markdown: str):
    """Yield (1-based line, resolved repository path) for simple local links."""
    for number, line in unfenced_lines(markdown):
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


CATALOG_ANCHOR = re.compile(r'<a name="(entry-[A-Za-z0-9._-]+)"></a>')
NONCANONICAL_ANCHOR = re.compile(r'<a id="(entry-[A-Za-z0-9._-]+)"></a>')
CATALOG_FRAGMENT = re.compile(r"entry-[A-Za-z0-9._-]+\Z")
CATALOGS = frozenset(INDEXES[2:])
DETAIL_SHARD = re.compile(r"results/catalog-details-[0-9]{8}-[A-Za-z0-9_.-]+\.md\Z")


def linked_detail_paths(documents: dict[str, str], tracked: set[str]) -> tuple[str, ...]:
    """Select only directly linked, tracked detail shards; never infer or recurse."""
    return tuple(sorted({target for source, markdown in documents.items()
                         if source in INDEXES
                         for _, target in local_targets(source, markdown)
                         if DETAIL_SHARD.fullmatch(target) and target in tracked}))


BLOB_BATCH_SIZE = 128


def read_pinned_blobs(revision: str, paths, *, repo: Path | None = None,
                      optional=()) -> dict[str, bytes]:
    """Read exact Git blobs in bounded request batches, preserving source bytes.

    Callers select paths and pin the commit; optional paths may be absent, but
    malformed objects and unexpected responses are not skipped.
    No checkout files, filters, shell interpolation or research code execution.
    """
    if not re.fullmatch(r"[0-9a-f]{40}", revision):
        raise ValueError("blob batch requires a full lowercase commit SHA")
    names = tuple(paths)
    if any(not isinstance(p, str) or not p or any(c in p for c in "\r\n\0") for p in names):
        raise ValueError("invalid blob batch path")
    allowed_missing = set(optional)
    if len(set(names)) != len(names) or not allowed_missing.issubset(names):
        raise ValueError("duplicate blob paths or unrequested optional path")
    result = {}
    for i in range(0, len(names), BLOB_BATCH_SIZE):
        group = names[i:i + BLOB_BATCH_SIZE]
        specs = [f"{revision}:{p}".encode("utf-8") for p in group]
        stream = subprocess.check_output(
            ["git", "cat-file", "--batch"], cwd=ROOT if repo is None else repo,
            input=b"\n".join(specs) + b"\n",
        )
        pos = 0
        for path, spec in zip(group, specs):
            end = stream.find(b"\n", pos)
            if end < 0:
                raise ValueError(f"missing batch header for {path}")
            header = stream[pos:end]
            pos = end + 1
            if header == spec + b" missing":
                if path in allowed_missing:
                    continue
                raise ValueError(f"missing committed source: {path}")
            match = re.fullmatch(rb"([0-9a-f]{40}) blob (0|[1-9][0-9]*)", header)
            if not match:
                raise ValueError(f"unexpected batch header for {path}")
            oid, size_text = match.groups()
            size = int(size_text)
            blob = stream[pos:pos + size]
            if len(blob) != size or stream[pos + size:pos + size + 1] != b"\n":
                raise ValueError(f"incomplete batch blob for {path}")
            actual = hashlib.sha1(b"blob " + size_text + b"\0" + blob).hexdigest().encode("ascii")
            if actual != oid:
                raise ValueError(f"Git blob identity mismatch for {path}")
            result[path] = blob
            pos += size + 1
        if pos != len(stream):
            raise ValueError("unexpected trailing data from Git blob batch")
    return result


def research_documents(rev: str, tracked: set[str], *, include_details: bool = False) -> dict[str, str]:
    """Load canonical documents and optional directly linked shards at one revision."""
    if not re.fullmatch(r"[0-9a-f]{40}", rev):
        rev = git("rev-parse", "--verify", "--end-of-options", rev + "^{commit}").strip()

    def read(paths):
        # Match the universal-newline behavior of the former text-mode git show.
        return {p: blob.decode("utf-8").replace("\r\n", "\n").replace("\r", "\n")
                for p, blob in read_pinned_blobs(rev, paths).items()}

    documents = read(index_paths(rev))
    if include_details:
        documents.update(read(linked_detail_paths(documents, tracked)))
    return documents


def catalog_anchor_issues(documents: dict[str, str], *, include_details: bool = False) -> list[tuple[str, int, str]]:
    """Check explicit entry-* anchors; expanded mode includes root and loaded detail shards."""
    catalogs = CATALOGS
    if include_details:
        catalogs = catalogs | {"results/README.md"} | {p for p in documents if DETAIL_SHARD.fullmatch(p)}
    definitions: dict[tuple[str, str], int] = {}
    issues: list[tuple[str, int, str]] = []
    for source in sorted(catalogs & documents.keys()):
        for number, line in unfenced_lines(documents[source]):
            for match in NONCANONICAL_ANCHOR.finditer(line):
                issues.append((source, number, f'noncanonical anchor #{match.group(1)} (use name, not id)'))
            for match in CATALOG_ANCHOR.finditer(line):
                name = match.group(1)
                key = source, name
                if key in definitions:
                    issues.append((source, number, f"duplicate anchor #{name} (first at line {definitions[key]})"))
                else:
                    definitions[key] = number
    for source, markdown in documents.items():
        for number, line in unfenced_lines(markdown):
            for match in INLINE_LINK.finditer(line):
                target = match.group(1)
                if target.startswith("/") or SCHEME.match(target):
                    continue
                path, separator, fragment = target.partition("#")
                if not separator or not CATALOG_FRAGMENT.fullmatch(fragment):
                    continue
                resolved = (posixpath.normpath(posixpath.join(posixpath.dirname(source), unquote(path.split("?", 1)[0])))
                            if path else source)
                if resolved in catalogs and (resolved, fragment) not in definitions:
                    issues.append((source, number, f"missing catalog anchor {resolved}#{fragment}"))
    return sorted(issues)


def git(*args: str) -> str:
    return subprocess.check_output(["git", *args], cwd=ROOT, text=True, encoding="utf-8")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("slug", nargs="?", help="exact problem directory name")
    parser.add_argument("--rev", default="HEAD", help="Git revision (default HEAD)")
    output = parser.add_mutually_exclusive_group()
    output.add_argument("--full", action="store_true", help="print complete matching lines")
    output.add_argument("--evidence", action="store_true", help="inventory unique linked problem-local evidence, including the problem README")
    parser.add_argument("--check-links", action="store_true", help="audit simple local links and explicit catalog anchors in the research indexes")
    parser.add_argument("--include-details", action="store_true", help="also read complete tracked detail shards directly linked by the canonical indexes (one hop)")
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
        documents = research_documents(rev, paths, include_details=args.include_details)
        if args.evidence:
            problem_readme = f"problems/{args.slug}/README.md"
            if problem_readme in paths:
                documents[problem_readme] = git("show", f"{rev}:{problem_readme}")
    except (ValueError, OSError, subprocess.CalledProcessError) as exc:
        parser.exit(2, f"Unable to read committed indexes: {exc}\n")
    print(f"Revision: {rev}")
    if args.include_details:
        print(f"Expanded scope: {sum(bool(DETAIL_SHARD.fullmatch(p)) for p in documents)} directly linked detail shard files; full files, not just linked sections. No recursive shard traversal.")
    if args.check_links:
        missing = audit(documents, paths)
        for source, n, target in missing:
            print(f"{source}:{n}: missing tracked target {target}")
        anchor_issues = catalog_anchor_issues(documents, include_details=args.include_details)
        for source, n, issue in anchor_issues:
            print(f"{source}:{n}: {issue}")
        print(f"{len(missing)} unresolved simple local links; {len(anchor_issues)} explicit catalog anchor issues. "
              "Ordinary anchors and external URLs not checked.")
        return int(bool(missing or anchor_issues))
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
