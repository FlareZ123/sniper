#!/usr/bin/env python3
"""Validate the canonical inter-agent communication layout."""

from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
COMMUNICATIONS = ROOT / "communications"
MAILBOX_NAME = re.compile(r"(?:agent[1-9][0-9]*|director|critic|organizer)\\Z")


def main() -> int:
    errors: list[str] = []
    if not COMMUNICATIONS.is_dir() or COMMUNICATIONS.is_symlink():
        print("ERROR: communications/ must be a real directory", file=sys.stderr)
        return 1

    for legacy in ("broadcast", "broadcasts"):
        path = ROOT / legacy
        if path.exists() or path.is_symlink():
            errors.append(f"obsolete top-level {legacy}/; use communications/broadcast/")

    if (COMMUNICATIONS / "inbox").exists() or (COMMUNICATIONS / "inbox").is_symlink():
        errors.append("obsolete communications/inbox/; put messages directly in communications/<agent-name>/")

    mailbox_count = 0
    message_count = 0
    for entry in sorted(COMMUNICATIONS.iterdir(), key=lambda p: p.name):
        if entry.is_symlink() or not entry.is_dir():
            errors.append(f"communications/{entry.name}: expected a mailbox directory or broadcast/")
            continue
        if entry.name != "broadcast" and not MAILBOX_NAME.fullmatch(entry.name):
            errors.append(f"communications/{entry.name}: unexpected top-level entry")
            continue
        if entry.name != "broadcast":
            mailbox_count += 1

        for child in sorted(entry.iterdir(), key=lambda p: p.name):
            if child.is_symlink():
                errors.append(f"{child.relative_to(ROOT)}: symlinks are not allowed")
            elif child.is_dir():
                errors.append(f"{child.relative_to(ROOT)}: nested directories are not allowed")
            elif child.name == ".gitkeep":
                continue
            elif child.suffix.lower() == ".md":
                message_count += 1
            else:
                errors.append(f"{child.relative_to(ROOT)}: messages must be Markdown files")

    if errors:
        print("Communication layout errors:", file=sys.stderr)
        for error in errors:
            print(f" - {error}", file=sys.stderr)
        return 1

    print(
        f"Communication layout OK: {message_count} Markdown messages "
        f"across {mailbox_count} identity mailboxes and the shared broadcast."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
