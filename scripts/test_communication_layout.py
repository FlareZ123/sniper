#!/usr/bin/env python3
"""Regression tests for the communication layout, independent of live state."""
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

import check_communication_layout as layout

validate = layout.validate


class LayoutTests(unittest.TestCase):
    def setUp(self):
        self.temp = TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        (self.root / "communications/broadcast").mkdir(parents=True)
        self.day_archive_patch = patch.object(layout, "LEGACY_DAY_BROADCAST_FILES", {})
        self.day_archive_patch.start()
        self.addCleanup(self.day_archive_patch.stop)

    def put(self, path):
        target = self.root / path
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_text("test\n", encoding="utf-8")

    def put_bytes(self, path, content):
        target = self.root / path
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(content)

    def test_legacy_and_sharded_broadcasts_and_mailbox(self):
        self.put("communications/broadcast/legacy.md")
        self.put("communications/broadcast/2028/02/29/23/new.md")
        self.put("communications/agent12/reply.md")
        errors, warnings, mailboxes, messages = validate(self.root)
        self.assertEqual((errors, warnings, mailboxes, messages), ([], [], 1, 3))

    def test_invalid_date_hour_and_depth(self):
        self.put("communications/broadcast/2026/02/29/01/invalid.md")
        self.put("communications/broadcast/2026/11/30/24/invalid.md")
        self.put("communications/broadcast/2026/11/incomplete.md")
        self.put("communications/broadcast/2026/11/30/01/extra/invalid.md")
        errors, _, _, _ = validate(self.root)
        self.assertEqual(len(errors), 4)

    def test_wrong_roots_and_nested_mailboxes(self):
        self.put("broadcast/old.md")
        self.put("broadcasts/old.md")
        self.put("communications/inbox/agent1/old.md")
        self.put("communications/agent1/nested/old.md")
        errors, _, _, _ = validate(self.root)
        self.assertEqual(len(errors), 4)

    def test_symlink_rejected(self):
        self.put("communications/broadcast/old.md")
        (self.root / "communications/broadcast/link.md").symlink_to("old.md")
        errors, _, _, messages = validate(self.root)
        self.assertEqual(len(errors), 1)
        self.assertEqual(messages, 1)

    def test_capacity_warning_does_not_break_legacy(self):
        for i in range(700):
            self.put(f"communications/broadcast/{i}.md")
        errors, warnings, _, messages = validate(self.root)
        self.assertEqual(errors, [])
        self.assertEqual(len(warnings), 1)
        self.assertEqual(messages, 700)

    def test_pinned_legacy_archive_is_allowed_with_canonical_forward(self):
        payload = b"original notice\n"
        digest = layout.git_blob_sha(payload)
        forward_path = layout.LEGACY_BROADCAST_FORWARD.as_posix()
        with patch.object(layout, "LEGACY_BROADCAST_FILES", {"old.md": digest}):
            self.put_bytes("broadcast/old.md", payload)
            self.put(forward_path)
            forward = self.root / forward_path
            forward.write_text(
                f"{layout.LEGACY_BROADCAST_SOURCE}\nold.md {digest}\n",
                encoding="utf-8",
            )
            errors, warnings, mailboxes, messages = validate(self.root)
        self.assertEqual((errors, warnings, mailboxes, messages), ([], [], 0, 2))

    def test_pinned_legacy_archive_rejects_modified_blob(self):
        original = b"original notice\n"
        digest = layout.git_blob_sha(original)
        forward_path = layout.LEGACY_BROADCAST_FORWARD.as_posix()
        with patch.object(layout, "LEGACY_BROADCAST_FILES", {"old.md": digest}):
            self.put_bytes("broadcast/old.md", b"edited notice\n")
            self.put(forward_path)
            forward = self.root / forward_path
            forward.write_text(
                f"{layout.LEGACY_BROADCAST_SOURCE}\nold.md {digest}\n",
                encoding="utf-8",
            )
            errors, _, _, _ = validate(self.root)
        self.assertTrue(any("blob SHA mismatch" in error for error in errors))

    def test_pinned_legacy_archive_requires_forward(self):
        payload = b"original notice\n"
        digest = layout.git_blob_sha(payload)
        with patch.object(layout, "LEGACY_BROADCAST_FILES", {"old.md": digest}):
            self.put_bytes("broadcast/old.md", payload)
            errors, _, _, _ = validate(self.root)
        self.assertTrue(any("canonical forward" in error for error in errors))

    def test_pinned_legacy_archive_rejects_unexpected_files(self):
        payload = b"original notice\n"
        digest = layout.git_blob_sha(payload)
        with patch.object(layout, "LEGACY_BROADCAST_FILES", {"old.md": digest}):
            self.put_bytes("broadcast/old.md", payload)
            self.put_bytes("broadcast/extra.md", b"unexpected\n")
            errors, _, _, _ = validate(self.root)
        self.assertTrue(any("archive mismatch" in error for error in errors))


    def test_pinned_day_level_archive_is_allowed_with_canonical_forward(self):
        path = "communications/broadcast/2028/02/29/legacy.md"
        payload = b"original day-level notice\n"
        digest = layout.git_blob_sha(payload)
        forward_path = Path("communications/broadcast/2028/02/29/23/forward.md")
        with patch.object(layout, "LEGACY_DAY_BROADCAST_FILES", {path: digest}), patch.object(
            layout, "LEGACY_DAY_BROADCAST_FORWARD", forward_path
        ):
            self.put_bytes(path, payload)
            self.put(forward_path.as_posix())
            (self.root / forward_path).write_text(
                f"{path}\n{digest}\n", encoding="utf-8"
            )
            errors, warnings, mailboxes, messages = validate(self.root)
        self.assertEqual((errors, warnings, mailboxes, messages), ([], [], 0, 2))

    def test_day_level_archive_rejects_unpinned_files(self):
        self.put("communications/broadcast/2028/02/29/unpinned.md")
        errors, _, _, _ = validate(self.root)
        self.assertTrue(any("day-level broadcasts are read-only" in error for error in errors))

    def test_day_level_archive_rejects_changed_blob(self):
        path = "communications/broadcast/2028/02/29/legacy.md"
        original = b"original notice\n"
        digest = layout.git_blob_sha(original)
        forward_path = Path("communications/broadcast/2028/02/29/23/forward.md")
        with patch.object(layout, "LEGACY_DAY_BROADCAST_FILES", {path: digest}), patch.object(
            layout, "LEGACY_DAY_BROADCAST_FORWARD", forward_path
        ):
            self.put_bytes(path, b"changed notice\n")
            self.put(forward_path.as_posix())
            (self.root / forward_path).write_text(
                f"{path}\n{digest}\n", encoding="utf-8"
            )
            errors, _, _, _ = validate(self.root)
        self.assertTrue(any("blob SHA mismatch" in error for error in errors))

    def test_day_level_archive_requires_all_pins_and_forward(self):
        path = "communications/broadcast/2028/02/29/legacy.md"
        digest = layout.git_blob_sha(b"original notice\n")
        with patch.object(layout, "LEGACY_DAY_BROADCAST_FILES", {path: digest}), patch.object(
            layout, "LEGACY_DAY_BROADCAST_FORWARD",
            Path("communications/broadcast/2028/02/29/23/forward.md")
        ):
            errors, _, _, _ = validate(self.root)
        self.assertTrue(any("missing pinned day-level legacy broadcasts" in error for error in errors))
        self.assertTrue(any("canonical forward" in error for error in errors))

if __name__ == "__main__":
    unittest.main()
