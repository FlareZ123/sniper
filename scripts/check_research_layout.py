#!/usr/bin/env python3
"""Check portfolio rendering and forecast repository-wide Contents API limits."""
from __future__ import annotations

from pathlib import Path, PurePosixPath
import re
import subprocess
import sys

from research_lookup import INDEXES, audit, local_targets, unfenced_lines

ROOT = Path(__file__).resolve().parents[1]
HEADER = "| Problem | Status | Current result / next obligation |"
DIVIDER = re.compile(r"\|(?:\s*:?-{3,}:?\s*\|){3}\s*\Z")
FIRST_LINK = re.compile(r"^\|\s*\[[^\]]+\]\(([^()\s]+)\)")
WARN_AT = 700
API_LIMIT = 1000


# Advisory budgets, not platform hard limits or research approval gates.
INDEX_WARN_BYTES = 400 * 1024
PORTFOLIO_ROW_WARN_BYTES = 2 * 1024
RESULT_CARD_WARN_BYTES = 4 * 1024
DETAIL_SHARD_WARN_BYTES = 128 * 1024
DETAIL_SHARD_EARLY_WARN_BYTES = int(DETAIL_SHARD_WARN_BYTES * 0.8)


def index_capacity_warnings(documents: dict[str, str]) -> list[str]:
    """Report large indexes and the largest portfolio rows, using UTF-8 bytes."""
    warnings = []
    for path, content in sorted(documents.items()):
        size = len(content.encode("utf-8"))
        if size >= INDEX_WARN_BYTES:
            warnings.append(
                f"{path}: {size:,} bytes (advisory {INDEX_WARN_BYTES:,}-byte index budget); "
                "consolidate duplicate detail into linked problem-level synthesis"
            )
    portfolio = documents.get("problems/README.md", "")
    oversized = []
    for number, line in enumerate(portfolio.splitlines(), 1):
        if line.startswith("| ["):
            size = len(line.encode("utf-8"))
            if size > PORTFOLIO_ROW_WARN_BYTES:
                oversized.append((size, number, line.split(" | ", 1)[0][2:]))
    if oversized:
        warnings.append(
            f"portfolio: {len(oversized)} rows exceed the advisory "
            f"{PORTFOLIO_ROW_WARN_BYTES:,}-byte row budget; largest 10 follow"
        )
        for size, number, label in sorted(oversized, reverse=True)[:10]:
            warnings.append(f"problems/README.md:{number}: {size:,} bytes — {label}")
    return warnings


def result_card_capacity_warnings(record_sizes: dict[str, int]) -> list[str]:
    """Advisory: keep per-question cards short; do not infer proof validity."""
    oversized = sorted(
        ((size, path) for path, size in record_sizes.items()
         if re.fullmatch(r"results/records/[a-z0-9][a-z0-9-]*\.md", path)
         and size > RESULT_CARD_WARN_BYTES),
        key=lambda item: (-item[0], item[1]),
    )
    if not oversized:
        return []
    warnings = [
        f"result records: {len(oversized)} exceed the advisory "
        f"{RESULT_CARD_WARN_BYTES:,}-byte card budget; largest 10 follow"
    ]
    for size, path in oversized[:10]:
        warnings.append(
            f"{path}: {size:,} bytes; consolidate companion detail in the dossier, "
            "preserving the original statement, exact proof/review pins and unique evidence"
        )
    return warnings


def detail_shard_capacity_warnings(shard_sizes: dict[str, int]) -> list[str]:
    """Report root detail shards approaching or exceeding the 128 KiB target."""
    warnings = []
    for path, size in sorted(shard_sizes.items()):
        posix = PurePosixPath(path)
        if posix.parent != PurePosixPath("results") or not posix.name.startswith("catalog-details-") or posix.suffix != ".md":
            continue
        if size > DETAIL_SHARD_WARN_BYTES:
            warnings.append(
                f"{path}: {size:,} bytes (exceeds {DETAIL_SHARD_WARN_BYTES:,}-byte detail-shard target); "
                "compact or split independent accounts into bounded same-directory shards while preserving anchors and evidence"
            )
        elif size >= DETAIL_SHARD_EARLY_WARN_BYTES:
            warnings.append(
                f"{path}: {size:,} bytes (approaching {DETAIL_SHARD_WARN_BYTES:,}-byte detail-shard target); "
                "keep the account bounded"
            )
    return warnings


ROOT_CATALOG_HEADING = "## Start with the three catalogs"


def root_navigation_warnings(markdown: str) -> list[str]:
    """Advisory: keep catalog navigation ahead of the growing research account."""
    visible = list(unfenced_lines(markdown))
    headings = [number for number, line in visible if line == ROOT_CATALOG_HEADING]
    if len(headings) != 1:
        return [f"results/README.md: expected one visible catalog-navigation heading, found {len(headings)}"]
    navigation = headings[0]
    preceding = [number for number, line in visible
                 if number < navigation and (line.startswith("- ") or line.startswith("## "))]
    if not preceding:
        return []
    return [f"results/README.md:{navigation}: catalog navigation follows {len(preceding)} "
            f"research bullets/headings (first at line {preceding[0]}); "
            "keep the count and three-catalog navigation above research findings"]


ROOT_HISTORICAL_HEADING = "## Historical section anchors"
ROOT_EVIDENCE_LINK = re.compile(
    r"\]\((?:\.\./problems/|(?:complete-solutions|candidate-solutions|partial-results|"
    r"extended-synthesis|current-findings-detail)\.md#entry-)"
)
ROOT_LINK_ONLY = re.compile(r"^- \[[^\]\r\n]+\]\([^()\s]+\)\.?\s*$")


def root_historical_warnings(markdown: str) -> list[str]:
    """Advisory: keep substantive findings out of the historical alias block."""
    visible = []
    comment = False
    for number, line in unfenced_lines(markdown):
        before = comment
        for token in re.finditer(r"<!--|-->", line):
            comment = token.group() == "<!--"
        if before or comment or "<!--" in line or "-->" in line:
            continue
        visible.append((number, line))
    history = [n for n, line in visible if line == ROOT_HISTORICAL_HEADING]
    if not history:
        return []
    if len(history) != 1:
        return [f"results/README.md: expected at most one historical alias heading, found {len(history)}"]
    start = history[0]
    late = [n for n, line in visible if n > start and line.startswith("## ")]
    end = late[0] if late else float("inf")
    records = [n for n, line in visible if start < n < end and line.startswith("- ")
               and ROOT_EVIDENCE_LINK.search(line) and not ROOT_LINK_ONLY.fullmatch(line)]
    warnings = []
    if records:
        warnings.append(f"results/README.md:{records[0]}: {len(records)} research bullets in historical aliases; "
                        "move current records to current findings and preserve old heading links")
    if late:
        warnings.append(f"results/README.md:{late[0]}: {len(late)} level-two sections follow historical aliases; "
                        "keep active sections before the status labels and historical aliases")
    return warnings


SCOREBOARD_HEADLINE = re.compile(r"\*\*(?:0|[1-9][0-9]*) internally verified complete original-problem solutions\*\*[ \t]*\Z")
SCOREBOARD_SECTIONS = {"## When to create or update a record", "## Record format", "## Migration note for agents"}
SCOREBOARD_DOSSIER_LINK = re.compile(r"\]\(\.\./problems/[a-z0-9][a-z0-9-]*/")


# The exact canonical operating notice is not problem-level research prose.
SCOREBOARD_NOTICE = (
    "> [!IMPORTANT]",
    "> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**",
    "> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.",
    "> Update the dossier, result record, and any affected counts in the same commit.",
)

def root_scoreboard_warnings(markdown: str) -> list[str]:
    """Advisory: keep problem-level write-ups out of the compact scoreboard."""
    visible = list(unfenced_lines(markdown))
    headlines = [number for number, line in visible if SCOREBOARD_HEADLINE.fullmatch(line)]
    if len(headlines) != 1:
        return [f"results/README.md: expected one visible verified headline, found {len(headlines)}"]
    headline = headlines[0]
    before_lines = [(number, line) for number, line in visible
                    if number < headline and line.strip() and not line.startswith("# ")]
    # Only exempt one exact contiguous canonical notice at the start; other
    # quoted prose, edited notices, and any additional lines still warn.
    n = len(SCOREBOARD_NOTICE)
    prefix = before_lines[:n]
    if (tuple(line for _, line in prefix) == SCOREBOARD_NOTICE
            and prefix[-1][0] - prefix[0][0] == n - 1):
        before_lines = before_lines[n:]
    before = [number for number, _ in before_lines]
    headings = [number for number, line in visible if number > headline and re.match(r"^#{2,6}\s", line) and line not in SCOREBOARD_SECTIONS]
    evidence = [number for number, line in visible if SCOREBOARD_DOSSIER_LINK.search(line)]
    warnings = []
    if before:
        warnings.append(f"results/README.md:{before[0]}: {len(before)} non-title lines before the verified headline; keep the compact scoreboard first")
    if headings:
        warnings.append(f"results/README.md:{headings[0]}: {len(headings)} nonstandard scoreboard headings; move problem write-ups to their dossiers")
    if evidence:
        warnings.append(f"results/README.md:{evidence[0]}: {len(evidence)} lines link individual problem evidence; keep these links in the dossier or result record")
    return warnings


def pipe_count(line: str) -> int:
    """GFM table separators are pipes preceded by an even number of backslashes."""
    return sum(len(m.group(1)) % 2 == 0 for m in re.finditer(r"(\\*)\|", line))


SUPPORT_HEADING = "## Supporting directories for already registered questions"
SUPPORT_LINK = re.compile(r"^- \[[^\]]+\]\(([A-Za-z0-9][A-Za-z0-9_.-]*)/README\.md\)")


def documented_supporting_directories(portfolio: str, tracked: set[str], registered: set[str]) -> set[str]:
    """Recognize explicit aliases, not incidental mentions or chains of unregistered aliases."""
    active = False
    aliases: set[str] = set()
    for _, line in unfenced_lines(portfolio):
        if re.match(r"^#{1,2}(?:\s|$)", line):
            active = line == SUPPORT_HEADING
            continue
        if not active:
            continue
        match = SUPPORT_LINK.match(line)
        if not match:
            continue
        slug = match.group(1)
        if f"problems/{slug}/README.md" not in tracked:
            continue
        for _, target in local_targets("problems/README.md", line[match.end():]):
            parts = PurePosixPath(target).parts
            if (len(parts) >= 3 and parts[0] == "problems" and parts[1] in registered
                    and parts[1] != slug and target in tracked):
                aliases.add(slug)
                break
    return aliases


def check(portfolio: str, paths: list[str]) -> tuple[list[str], list[str]]:
    errors, warnings = [], []
    tracked = set(paths)
    children: dict[str, set[str]] = {}
    for path in tracked:
        parts = PurePosixPath(path).parts
        for i, part in enumerate(parts):
            parent = "/".join(parts[:i]) or "."
            children.setdefault(parent, set()).add(part)
    for parent, entries in sorted(children.items()):
        n = len(entries)
        if n >= WARN_AT:
            level = "at/over API cap" if n >= API_LIMIT else "approaching API cap"
            warnings.append(f"{parent}: {n} tracked entries ({level} of {API_LIMIT})")

    lines = portfolio.splitlines()
    headers = [i for i, line in enumerate(lines) if line == HEADER]
    if len(headers) != 1:
        return [f"portfolio: expected exactly one canonical header, found {len(headers)}"], warnings
    h = headers[0]
    if h + 1 >= len(lines) or not DIVIDER.fullmatch(lines[h + 1]):
        errors.append(f"portfolio:{h+2}: separator must immediately follow header")
    row_indices = [i for i in range(h + 1, len(lines)) if lines[i].startswith("|")]
    seen: set[str] = set()
    compact = re.search(r"(?m)^\*\*(?:0|[1-9][0-9]*) open research dossiers · "
                        r"(?:0|[1-9][0-9]*) complete candidates awaiting verification\.\*\*(?= |$)", portfolio)
    dossier_lines: dict[str, int] = {}
    if not row_indices:
        errors.append("portfolio: missing table rows")
    else:
        for i in range(h + 1, row_indices[-1] + 1):
            row = lines[i]
            if DIVIDER.fullmatch(row) and i == h + 1:
                continue
            if not row.startswith("|") or not row.endswith("|") or pipe_count(row) != 4:
                errors.append(f"portfolio:{i+1}: expected contiguous three-column table row")
                continue
            m = FIRST_LINK.match(row)
            if not m:
                errors.append(f"portfolio:{i+1}: missing first problem link")
                continue
            target = m.group(1).split("#", 1)[0]
            parts = PurePosixPath(target).parts
            if len(parts) < 2 or target.startswith("/") or ".." in parts:
                errors.append(f"portfolio:{i+1}: expected problem-relative path: {target}")
                continue
            if f"problems/{target}" not in tracked:
                errors.append(f"portfolio:{i+1}: untracked problem link: {target}")
            if compact:
                canonical = re.fullmatch(r"([a-z0-9][a-z0-9-]*)/README\.md", m.group(1))
                if not canonical:
                    errors.append(f"portfolio:{i+1}: compact row must link exact slug/README.md: {m.group(1)}")
                elif canonical.group(1) in dossier_lines:
                    errors.append(f"portfolio:{i+1}: duplicate compact dossier {canonical.group(1)}; "
                                  f"first at line {dossier_lines[canonical.group(1)]}")
                else:
                    dossier_lines[canonical.group(1)] = i+1
            seen.add(parts[0])
    aliases = documented_supporting_directories(portfolio, tracked, seen)
    for directory in sorted(children.get("problems", set()) - seen - aliases):
        if f"problems/{directory}" in children:
            warnings.append(f"problems/{directory}: no portfolio row; register or document alias/support status")
    # Reuse the canonical link parser so working-tree validation catches bad
    # evidence links as well as the first link of each row. Directory links
    # and URL-encoded paths are accepted; external links and anchors are not audited.
    for source, line, target in audit({"problems/README.md": portfolio}, tracked):
        errors.append(f"{source}:{line}: untracked local link target: {target}")
    return errors, warnings


RECOVERY_HEADER = "| Packet | Canonical evidence | Current disposition |"
RECOVERY_DIVIDER = "|---|---|---|"
RECOVERY_END = "## Reconciliation convention"
RECOVERY_PREPARED_SECTION = "## Prepared-checkpoint evidence preservation"
RECOVERY_PACKET_ROOT = r"(?:[A-Za-z0-9_.-]+/[0-9]+-[0-9]+|prepared-checkpoints/[0-9a-f]{40})"
RECOVERY_PACKET = re.compile(r"^recovery/(" + RECOVERY_PACKET_ROOT + r")/.+$")
RECOVERY_ROW_LINK = re.compile(r"^\|\s*\[[^\]]+\]\((" + RECOVERY_PACKET_ROOT + r")/([^()\s]+)\)")


def recovery_inventory_check(inventory: str, paths: list[str]) -> tuple[list[str], list[str]]:
    """Audit both packet families; an unindexed packet is not a proof status."""
    errors, warnings = [], []
    tracked = set(paths)
    expected = {m.group(1) for path in tracked if (m := RECOVERY_PACKET.fullmatch(path))}
    lines = inventory.splitlines()
    headers = [i for i, line in enumerate(lines) if line == RECOVERY_HEADER]
    ends = [i for i, line in enumerate(lines) if line == RECOVERY_END]
    prepared_sections = [i for i, line in enumerate(lines) if line == RECOVERY_PREPARED_SECTION]
    if len(headers) != 1 or len(ends) != 1 or ends[0] <= headers[0] + 1:
        return ["recovery inventory: expected one canonical table before reconciliation convention"], warnings
    h, end = headers[0], ends[0]
    if prepared_sections:
        if len(prepared_sections) != 1 or not h + 1 < prepared_sections[0] < end:
            return ["recovery inventory: misplaced or duplicate prepared-checkpoint section"], warnings
        end = prepared_sections[0]
    if lines[h + 1] != RECOVERY_DIVIDER:
        errors.append("recovery inventory: separator must immediately follow header")
    body = lines[h + 2:end]
    while body and not body[-1].strip():
        body.pop()
    indexed = set()
    for i, line in enumerate(body, h + 3):
        match = RECOVERY_ROW_LINK.match(line)
        if not match or not line.endswith("|") or pipe_count(line) != 4:
            errors.append(f"recovery/README.md:{i}: expected contiguous three-column packet row")
            continue
        packet, target = match.groups()
        if packet in indexed:
            errors.append(f"recovery/README.md:{i}: duplicate packet {packet}")
        indexed.add(packet)
        if packet not in expected:
            errors.append(f"recovery/README.md:{i}: no tracked packet {packet}")
        elif packet.startswith("prepared-checkpoints/") and target != "MANIFEST.json":
            errors.append(f"recovery/README.md:{i}: prepared packet row must link MANIFEST.json: {packet}")
        elif f"recovery/{packet}/{target}" not in tracked:
            errors.append(f"recovery/README.md:{i}: untracked packet link {packet}/{target}")
    for packet in sorted(expected):
        if packet.startswith("prepared-checkpoints/") and f"recovery/{packet}/MANIFEST.json" not in tracked:
            errors.append(f"recovery/{packet}: missing tracked MANIFEST.json")
    for packet in sorted(expected - indexed):
        warnings.append(f"recovery/{packet}: absent from recovery inventory; assess and index, not a proof status")
    return errors, warnings


def main() -> int:
    paths = subprocess.check_output(["git", "ls-files", "-z"], cwd=ROOT).decode("utf-8", "surrogateescape").split("\0")
    paths = [p for p in paths if p]
    errors, warnings = check((ROOT / "problems/README.md").read_text(encoding="utf-8"), paths)
    documents = {
        path: (ROOT / path).read_text(encoding="utf-8")
        for path in INDEXES
        if (ROOT / path).is_file()
    }
    warnings.extend(index_capacity_warnings(documents))
    result_card_sizes = {
        path: (ROOT / path).stat().st_size
        for path in paths
        if re.fullmatch(r"results/records/[a-z0-9][a-z0-9-]*\.md", path)
        and (ROOT / path).is_file()
        and not (ROOT / path).is_symlink()
    }
    warnings.extend(result_card_capacity_warnings(result_card_sizes))
    detail_shard_sizes = {
        path: (ROOT / path).stat().st_size
        for path in paths
        if PurePosixPath(path).parent == PurePosixPath("results")
        and PurePosixPath(path).name.startswith("catalog-details-")
        and PurePosixPath(path).suffix == ".md"
        and (ROOT / path).is_file()
        and not (ROOT / path).is_symlink()
    }
    warnings.extend(detail_shard_capacity_warnings(detail_shard_sizes))
    if "results/README.md" in documents:
        if any(p.startswith("results/records/") for p in paths):
            warnings.extend(root_scoreboard_warnings(documents["results/README.md"]))
        else:
            warnings.extend(root_navigation_warnings(documents["results/README.md"]))
            warnings.extend(root_historical_warnings(documents["results/README.md"]))
    recovery_errors, recovery_warnings = recovery_inventory_check((ROOT / "recovery/README.md").read_text(encoding="utf-8"), paths)
    errors.extend(recovery_errors)
    warnings.extend(recovery_warnings)
    for warning in warnings:
        print(f"WARNING: {warning}", file=sys.stderr)
    for error in errors:
        print(f"ERROR: {error}", file=sys.stderr)
    if not errors:
        print(f"Research layout OK: {len(paths)} tracked paths checked.")
    return int(bool(errors))


if __name__ == "__main__":
    raise SystemExit(main())
