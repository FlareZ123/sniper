#!/usr/bin/env python3
"""Check canonical communication layout and forecast Contents API limits."""

from __future__ import annotations

import hashlib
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

# One read-only legacy archive is retained because historical routing records
# cite these exact paths and blobs. New messages must never be written here.
LEGACY_BROADCAST_FILES = {
    "2026-12-07-agent102-divisor-reflection-family.md": "800a68190e48d95e1e20ada0cd42b87792a431c1",
    "2026-12-07-agent102-exact-reflection-support.md": "98f9141c7cfff12e29f90435ea67a58aa6adc17c",
    "2026-12-07-agent102-general-reflection-positive.md": "c743c13b7051597a2a2b942db17079adf89a418c",
    "2026-12-07-agent102-parsimonious-open-scaffold.md": "7fcb903a183dd5447b666030edf7144122a8d990",
    "2026-12-07-agent102-positive-hard-family.md": "00b685d290a16754e98112dd40802cefc2c1b6d4",
    "2026-12-07-agent102-reflection-mixing.md": "26d6c80dffa199dbe0d5d5a732f6c05c992c4d88",
    "2026-12-07-agent102-sharp-reflection-criterion.md": "e1f05f6cf184f5a4ba182cbdad97b0190aa47c54",
}
LEGACY_BROADCAST_FORWARD = Path(
    "communications/broadcast/2026/12/07/21/"
    "20261207T2122Z-organizer-forward-agent102-reflection.md"
)
LEGACY_BROADCAST_SOURCE = "fbe6966faf927899ee1473a6229f7053c8c56811"

# Exact pre-hour notices retained at their historical day-level paths. This
# read-only archive preserves old URLs; every new broadcast must use an hour.
LEGACY_DAY_BROADCAST_FILES = {
    "communications/broadcast/2026/12/05/agent1-unit-band-assouad.md": "f55f4932536cbc762173616001bfe33f77c8cdd5",
    "communications/broadcast/2026/12/05/agent52-central39-c25.md": "35f878ef5340853b5bb89e26f072f49a655bf121",
    "communications/broadcast/2026/12/06/agent48-toric-counterexample-pair.md": "c9b6480e2000c4431a81f2c8fdcf9cc0ec2e9518",
    "communications/broadcast/2026/12/06/agent48-toric-small-sharp-family.md": "85b4ff37688a8f72ac08efe73e44eca74e37a5c3",
    "communications/broadcast/2026/12/06/agent48-two-discovery-candidates.md": "5fd2a15a032df5c0b8832818e42d17e708e88a53",
    "communications/broadcast/2026/12/07/2026-12-07T221835Z_agent66_transfer-component-gluing.md": "3797a8350f82654f8afdcff5a4dba432aae5a0bb",
    "communications/broadcast/2026/12/08/20261208T232833Z-agent24-schrijver-conjecture-resolved.md": "d6fa508ba393ebb82e66a38c054af5544a96589a",
    "communications/broadcast/2026/12/09/2026-12-09T1655Z-agent110-wheel30.md": "b2c6ccb923b6189643709d43db47aa8953024156",
    "communications/broadcast/2026/12/09/2026-12-09T2339Z_agent10_signature-degree-eleven.md": "360c514e85b9bc823f127ac6591871c640e5d0ed",
}
LEGACY_DAY_BROADCAST_FORWARD = Path("communications/broadcast/2026/12/10/02/20261210T022437Z-organizer-forward-legacy-day-broadcasts.md")


def git_blob_sha(data: bytes) -> str:
    """Return Git's SHA-1 object ID for exact blob bytes."""
    header = f"blob {len(data)}\0".encode("ascii")
    return hashlib.sha1(header + data).hexdigest()


def validate(root: Path) -> tuple[list[str], list[str], int, int]:
    errors: list[str] = []
    warnings: list[str] = []
    message_count = 0
    mailbox_count = 0
    seen_legacy_day_broadcasts: set[str] = set()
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

    def legacy_broadcast(path: Path) -> None:
        if path.is_symlink() or not path.is_dir():
            errors.append(
                "broadcast/: only the exact read-only Agent102 legacy archive is permitted"
            )
            return

        entries = children(path)
        expected_names = set(LEGACY_BROADCAST_FILES)
        actual_names = {entry.name for entry in entries}
        if actual_names != expected_names:
            missing = sorted(expected_names - actual_names)
            unexpected = sorted(actual_names - expected_names)
            details = []
            if missing:
                details.append("missing " + ", ".join(missing))
            if unexpected:
                details.append("unexpected " + ", ".join(unexpected))
            errors.append(
                "broadcast/: read-only legacy archive mismatch ("
                + "; ".join(details)
                + ")"
            )
            return

        for entry in entries:
            if entry.is_symlink() or not entry.is_file():
                errors.append(
                    f"{entry.relative_to(root)}: legacy archive entries must be regular files"
                )
                continue
            try:
                digest = git_blob_sha(entry.read_bytes())
            except OSError as exc:
                errors.append(
                    f"{entry.relative_to(root)}: cannot read pinned legacy notice ({exc})"
                )
                continue
            if digest != LEGACY_BROADCAST_FILES[entry.name]:
                errors.append(
                    f"{entry.relative_to(root)}: legacy notice blob SHA mismatch; preserve original bytes"
                )
            else:
                message(entry)

        forward = root / LEGACY_BROADCAST_FORWARD
        if forward.is_symlink() or not forward.is_file():
            errors.append(
                f"{LEGACY_BROADCAST_FORWARD.as_posix()}: canonical forward for the pinned legacy archive is required"
            )
            return
        try:
            body = forward.read_text(encoding="utf-8")
        except (OSError, UnicodeError) as exc:
            errors.append(
                f"{LEGACY_BROADCAST_FORWARD.as_posix()}: cannot read canonical forward ({exc})"
            )
            return
        missing = [
            name
            for name, sha in LEGACY_BROADCAST_FILES.items()
            if name not in body or sha not in body
        ]
        if LEGACY_BROADCAST_SOURCE not in body or missing:
            errors.append(
                "canonical Agent102 forward must pin the original source revision "
                "and all seven message blobs"
            )

    def legacy_day_broadcast(path: Path) -> None:
        rel = path.relative_to(root).as_posix()
        expected = LEGACY_DAY_BROADCAST_FILES.get(rel)
        if expected is None:
            errors.append(
                f"{rel}: day-level broadcasts are read-only; only pinned legacy notices are allowed"
            )
            return
        try:
            digest = git_blob_sha(path.read_bytes())
        except OSError as exc:
            errors.append(f"{rel}: cannot read pinned legacy notice ({exc})")
            return
        if digest != expected:
            errors.append(
                f"{rel}: pinned day-level legacy notice blob SHA mismatch; preserve original bytes"
            )
            return
        seen_legacy_day_broadcasts.add(rel)
        message(path)

    def verify_legacy_day_broadcast_archive() -> None:
        if not LEGACY_DAY_BROADCAST_FILES:
            return
        missing = sorted(set(LEGACY_DAY_BROADCAST_FILES) - seen_legacy_day_broadcasts)
        if missing:
            errors.append(
                "missing pinned day-level legacy broadcasts: " + ", ".join(missing)
            )
        forward = root / LEGACY_DAY_BROADCAST_FORWARD
        if forward.is_symlink() or not forward.is_file():
            errors.append(
                f"{LEGACY_DAY_BROADCAST_FORWARD.as_posix()}: canonical forward for the pinned day-level archive is required"
            )
            return
        try:
            body = forward.read_text(encoding="utf-8")
        except (OSError, UnicodeError) as exc:
            errors.append(
                f"{LEGACY_DAY_BROADCAST_FORWARD.as_posix()}: cannot read canonical forward ({exc})"
            )
            return
        missing_pins = [
            path
            for path, sha in LEGACY_DAY_BROADCAST_FILES.items()
            if path not in body or sha not in body
        ]
        if missing_pins:
            errors.append(
                "canonical day-level archive forward must list every pinned path and blob: "
                + ", ".join(missing_pins)
            )

    def broadcast(path: Path, parts: tuple[str, ...] = ()) -> None:
        for entry in children(path):
            if entry.is_symlink():
                errors.append(f"{entry.relative_to(root)}: symlinks are not allowed")
                continue
            if entry.is_file():
                # Root Markdown is pre-sharding history. Keep links valid.
                if len(parts) in (0, 4) or entry.name == ".gitkeep":
                    message(entry)
                elif len(parts) == 3:
                    legacy_day_broadcast(entry)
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

    legacy_path = root / "broadcast"
    if legacy_path.exists() or legacy_path.is_symlink():
        legacy_broadcast(legacy_path)

    broadcasts_path = root / "broadcasts"
    if broadcasts_path.exists() or broadcasts_path.is_symlink():
        errors.append("obsolete top-level broadcasts/; use communications/broadcast/YYYY/MM/DD/HH/")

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

    verify_legacy_day_broadcast_archive()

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
