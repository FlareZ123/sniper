#!/usr/bin/env python3
"""Regression tests for the communication layout, independent of live state."""
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

from check_communication_layout import validate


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
        self.put("communications/inbox/agent1/old.md")
        self.put("communications/agent1/nested/old.md")
        errors, _, _, _ = validate(self.root)
        self.assertEqual(len(errors), 3)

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


if __name__ == "__main__":
    unittest.main()
