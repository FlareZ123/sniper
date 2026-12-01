#!/usr/bin/env python3
"""Replace one exact portfolio row or insert a new row, then validate the entire table."""
from __future__ import annotations

import argparse
from pathlib import Path
import subprocess

from check_research_layout import ROOT, HEADER, FIRST_LINK, check


def one_row(text: str) -> str:
    lines = text.splitlines()
    if len(lines) != 1 or not lines[0].startswith("|") or not lines[0].endswith("|"):
        raise ValueError("each row file must contain exactly one complete Markdown table row")
    if not FIRST_LINK.match(lines[0]):
        raise ValueError("row must begin with a linked problem name")
    return lines[0]


def replace_row(portfolio: str, old: str, new: str, paths: list[str]) -> str:
    old, new = one_row(old), one_row(new)
    if FIRST_LINK.match(old).group(0) != FIRST_LINK.match(new).group(0):
        raise ValueError("this helper updates status/evidence only; the first problem link must be unchanged")
    lines = portfolio.splitlines(keepends=True)
    headers = [i for i, line in enumerate(lines) if line.rstrip("\r\n") == HEADER]
    if len(headers) != 1:
        raise ValueError("expected exactly one canonical portfolio header")
    start = headers[0] + 2
    end = start
    while end < len(lines) and lines[end].startswith("|"):
        end += 1
    matches = [i for i in range(start, end) if lines[i].rstrip("\r\n") == old]
    if len(matches) != 1:
        raise ValueError(f"expected one exact current row in the canonical table; found {len(matches)}; refresh before retrying")
    i = matches[0]
    ending = lines[i][len(lines[i].rstrip("\r\n")):]
    lines[i] = new + ending
    candidate = "".join(lines)
    errors, _ = check(candidate, paths)
    if errors:
        raise ValueError("replacement rejected by portfolio check:\n" + "\n".join(errors))
    return candidate


def insert_row(portfolio: str, new: str, paths: list[str]) -> str:
    """Insert a new linked question at the end of the canonical table, before its footer."""
    new = one_row(new)
    lines = portfolio.splitlines(keepends=True)
    headers = [i for i, line in enumerate(lines) if line.rstrip("\r\n") == HEADER]
    if len(headers) != 1:
        raise ValueError("expected exactly one canonical portfolio header")
    start = headers[0] + 2
    if start > len(lines):
        raise ValueError("missing portfolio table separator")
    end = start
    while end < len(lines) and lines[end].startswith("|"):
        end += 1
    if any(line.rstrip("\r\n") == new for line in lines[start:end]):
        raise ValueError("exact row already present; use replacement for an existing question")
    # Use the existing table's line ending. A final unterminated row needs a
    # separator before insertion; retain the absence of a terminal newline.
    divider = lines[start - 1]
    ending = "\r\n" if divider.endswith("\r\n") else "\n"
    if end > 0 and not lines[end - 1].endswith(("\r", "\n")):
        lines[end - 1] += ending
        lines.insert(end, new if end == len(lines) else new + ending)
    else:
        lines.insert(end, new + ending)
    candidate = "".join(lines)
    errors, _ = check(candidate, paths)
    if errors:
        raise ValueError("insertion rejected by portfolio check:\n" + "\n".join(errors))
    return candidate


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("old_row", type=Path, help="exact current row, or new row with --insert")
    parser.add_argument("new_row", type=Path, nargs="?", help="desired replacement row")
    parser.add_argument("--insert", action="store_true", help="insert a new row before the table footer")
    parser.add_argument("--write", action="store_true", help="apply locally; otherwise only validate")
    args = parser.parse_args()
    if args.insert == (args.new_row is not None):
        parser.error("use OLD NEW for replacement or --insert NEW for insertion")
    portfolio = ROOT / "problems/README.md"
    paths = subprocess.check_output(["git", "ls-files", "-z"], cwd=ROOT).decode("utf-8", "surrogateescape").split("\0")
    original = portfolio.read_bytes()
    try:
        current = original.decode("utf-8")
        row = args.old_row.read_text(encoding="utf-8")
        tracked = [p for p in paths if p]
        if args.insert:
            candidate = insert_row(current, row, tracked)
        else:
            candidate = replace_row(current, row, args.new_row.read_text(encoding="utf-8"), tracked)
        if args.write:
            if portfolio.read_bytes() != original:
                raise ValueError("portfolio changed during validation; refresh before retrying")
            portfolio.write_bytes(candidate.encode("utf-8"))
    except (ValueError, OSError) as exc:
        parser.error(str(exc))
    print("Portfolio row validated and updated locally." if args.write else "Portfolio row validated; no changes written.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
