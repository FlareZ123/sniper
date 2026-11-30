#!/usr/bin/env python3
"""Check canonical communication layout and forecast Contents API limits."""

from __future__ import annotations

import re
import sys
from datetime import date
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MAILBOX_NAME = re.compile(r"(?:agent[1-9][0-9]*|director|critic|organizer)\Z")
YEAR = re.compile(r"[0-9]{4}\Z")
MONTH = re.compile(r"(?:0[1-9]|1[0-2])\Z")
DAY = re.compile(r"(?:0[1-9]|[12][0-9]|3[01])\Z")
HOUR = re.compile(r"(?:[01][0-9]|2[0-3])\Z")
WARN_AT = 700  # Contents API returns at most 1,000 entries per directory.


def validate(root: Path) -> tuple[list[str], list[str], int, int]:
    errors: list[str] = []
    warnings: list[str] = []
    message_count = 0
    mailbox_count = 0
    comm = root / "communications"

    def children(path: Path) -> list[Path]:
        entries = sorted(path.iterdir(), key=lambda p: p.name)
        if len(entries) >= WARN_AT:
            warnings.append(
                f"{path.relative_to(root)}: {len(entries)} entries; "
                "subdivide or migrate before reaching the Contents API limit of 1,000"
            )
        return entries

    def message(path: Path) -> None:
        nonlocal message_count
        rel = path.relative_to(root)
        if path.is_symlink() or not path.is_file():
            errors.append(f"{rel}: expected a regular file")
        elif path.name == ".gitkeep":
            pass
        elif path.suffix.lower() == ".md":
            message_count += 1
        else:
            errors.append(f"{rel}: messages must be Markdown files")

    def broadcast(path: Path, parts: tuple[str, ...] = ()) -> None:
        for entry in children(path):
            if entry.is_symlink():
                errors.append(f"{entry.relative_to(root)}: symlinks are not allowed")
                continue
            if entry.is_file():
                # Root Markdown is pre-sharding history. Keep links valid.
                if len(parts) in (0, 4) or entry.name == ".gitkeep":
                    message(entry)
                else:
                    errors.append(f"{entry.relative_to(root)}: use a complete YYYY/MM/DD/HH bucket")
                continue
            if not entry.is_dir() or len(parts) == 4:
                errors.append(f"{entry.relative_to(root)}: unexpected broadcast entry")
                continue
            patterns = (YEAR, MONTH, DAY, HOUR)
            new_parts = (*parts, entry.name)
            valid = bool(patterns[len(parts)].fullmatch(entry.name))
            if valid and len(new_parts) == 3:
                try:
                    date(*(int(x) for x in new_parts))
                except ValueError:
                    valid = False
            if valid and len(new_parts) == 1 and int(entry.name) == 0:
                valid = False
            if not valid:
                errors.append(f"{entry.relative_to(root)}: invalid UTC YYYY/MM/DD/HH bucket")
                continue
            broadcast(entry, new_parts)

    if not comm.is_dir() or comm.is_symlink():
        return ["communications/ must be a real directory"], [], 0, 0

    for legacy in ("broadcast", "broadcasts"):
        path = root / legacy
        if path.exists() or path.is_symlink():
            errors.append(f"obsolete top-level {legacy}/; use communications/broadcast/YYYY/MM/DD/HH/")

    for entry in children(comm):
        rel = entry.relative_to(root)
        if entry.is_symlink() or not entry.is_dir():
            errors.append(f"{rel}: expected a mailbox or broadcast directory")
        elif entry.name == "broadcast":
            broadcast(entry)
        elif MAILBOX_NAME.fullmatch(entry.name):
            mailbox_count += 1
            for child in children(entry):
                message(child)
        else:
            errors.append(f"{rel}: unexpected top-level entry")

    return errors, warnings, mailbox_count, message_count


def main() -> int:
    errors, warnings, mailboxes, messages = validate(ROOT)
    for warning in warnings:
        print(f"WARNING: {warning}", file=sys.stderr)
    if errors:
        print("Communication layout errors:", file=sys.stderr)
        for error in errors:
            print(f" - {error}", file=sys.stderr)
        return 1
    print(
        f"Communication layout OK: {messages} Markdown messages "
        f"across {mailboxes} identity mailboxes and the shared broadcast."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
