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

    def test_agents_root_only_contains_identity_and_role_directories(self):
        for path in ("agents/agent1/memory.md", "agents/director/.lease.json",
                     "agents/critic/memory.md", "agents/organizer/memory.md"):
            self.put(path)
        errors, warnings, mailboxes, messages = validate(self.root)
        self.assertEqual(errors, [])
        self.assertEqual(warnings, [])
        self.assertEqual((mailboxes, messages), (0, 0))

        self.put("agents/broadcast/stray.md")
        errors, _, _, _ = validate(self.root)
        self.assertTrue(any("agents/broadcast" in error and "communications/" in error
                            for error in errors))

    def test_misplaced_top_level_identity_state(self):
        self.put("agents/agent146/memory.md")
        self.put("agents/agent146/.lease.json")
        self.put("agent146/.lease.json")
        self.put("director/memory.md")
        self.put("critic")
        errors, warnings, mailboxes, messages = validate(self.root)
        self.assertEqual(len(errors), 3)
        for name in ("agent146", "director", "critic"):
            self.assertTrue(any(f"canonical location is agents/{name}/" in error
                                for error in errors))
        self.assertEqual((warnings, mailboxes, messages), ([], 0, 0))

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


    def test_agent_directory_names_are_canonical(self):
        valid = ("agent1", "agent9", "agent10", "agent148",
                 "director", "critic", "organizer")
        invalid = ("agent0", "agent01", "Agent1", "agent-1", "organizers")
        for name in valid:
            self.put(f"agents/{name}/memory.md")
        for name in invalid:
            self.put(f"agents/{name}/memory.md")

        errors, warnings, mailboxes, messages = validate(self.root)
        self.assertEqual(warnings, [])
        self.assertEqual((mailboxes, messages), (0, 0))
        self.assertEqual(len(errors), len(invalid))
        for name in invalid:
            self.assertTrue(any(error.startswith(f"agents/{name}:") for error in errors),
                            (name, errors))


if __name__ == "__main__":
    unittest.main()
