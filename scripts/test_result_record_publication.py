"""Replay a real prepared promotion over an unrelated concurrent result locally."""
import datetime as dt
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

from scripts import publish_research_checkpoint as publisher, result_records


def card(slug, status):
    return (f"# {slug}\n\n**Status:** {status}\n"
            f"**Dossier:** [Problem dossier](../../problems/{slug}/README.md)\n"
            "**Result:** Exact answer\n**Proof:** pinned\n**Checks:** recorded\n")


def scoreboard(v, c):
    return (f"# Sniper results\n\n**{v} internally verified complete original-problem solutions**\n\n"
            f"| Complete candidates awaiting verification | {c} |\n"
            f"| Internally verified solutions | {v} |\n\nKeep this prose.\n")


class RecordPublication(unittest.TestCase):
    def test_promotion_replays_counters_over_another_candidate(self):
        self.publish("success")

    def test_promotion_replays_with_changed_display_labels(self):
        self.publish("labels")

    def test_dossier_identity_is_exact_path_not_display_label(self):
        before = card("x", "Candidate").replace("[Problem dossier]", "[Jet graph cover chains]")
        after = card("x", "Verified").replace("[Problem dossier]", "[Problem dossier and scoped source/priority decision]")
        self.assertEqual(result_records.transition(before.encode(), after.encode(), "results/records/x.md"),
                         ("problems/x", 1, -1))
        unicode_label = before.replace("Jet graph cover chains", "Galetto–Helmick–Walsh")
        self.assertEqual(result_records.record(unicode_label.replace("\n", "\r\n").encode(), "record"),
                         ("problems/x", "Candidate"))
        for bad in ("[]", "[ ]", "[nested [x]]", "[bad\\]", "[x\tbad]"):
            with self.subTest(bad=bad), self.assertRaisesRegex(ValueError, "Malformed result record"):
                result_records.record(card("x", "Candidate").replace("[Problem dossier]", bad).encode(), "record")
        for bad in (before + "**Dossier:** malformed duplicate\n",
                    before + "**Dossier:** [second](../../problems/x/README.md)\n",
                    before.replace("../../problems/x/", "https://example.com/problems/x/"),
                    before.replace("../../problems/x/", "../../problems/x/../x/")):
            with self.subTest(bad=bad), self.assertRaisesRegex(ValueError, "Malformed result record"):
                result_records.record(bad.encode(), "record")
        with self.assertRaisesRegex(ValueError, "Record cannot change dossier"):
            result_records.transition(before.encode(), after.replace("problems/x/", "problems/y/").encode(), "record")

    def test_malformed_record_diagnostic_names_side_and_fields(self):
        valid = card("x", "Candidate").encode()
        invalid = valid.replace(b"**Status:** Candidate", b"**Status:** Candidate; review pending")
        invalid = invalid.replace(b"**Checks:** recorded", b"**Review:** recorded")
        for before, after, side in ((invalid, valid, "parent"), (valid, invalid, "prepared")):
            with self.subTest(side=side), self.assertRaises(ValueError) as err:
                result_records.transition(before, after, "results/records/x.md")
            diagnostic = str(err.exception)
            self.assertIn("Malformed result record: results/records/x.md (" + side + ")", diagnostic)
            self.assertIn("Status: expected exactly one bare Candidate or Verified, found 0", diagnostic)
            self.assertIn("Checks: expected exactly one nonempty field, found 0", diagnostic)
        self.assertEqual(result_records.transition(valid, valid, "results/records/x.md"),
                         ("problems/x", 0, 0))

    def test_rejects_mismatched_counters(self):
        self.publish("counts")

    def test_rejects_retired_catalog_recreation(self):
        self.publish("legacy")

    def test_rejects_legacy_promotion_mode(self):
        self.publish("payload")

    def publish(self, scenario):
        origin = Path(__file__).resolve().parents[1]
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            remote, author, runner = [root / name for name in ("local.git", "author", "runner")]
            def git(cwd, *args):
                return subprocess.check_output(["git", *args], cwd=cwd, stderr=subprocess.PIPE).decode().strip()
            def put(path, content):
                target = author / path
                target.parent.mkdir(parents=True, exist_ok=True)
                target.write_text(content)
            def commit(message):
                git(author, "add", ".")
                git(author, "commit", "-qm", message)
                return git(author, "rev-parse", "HEAD")
            git(root, "init", "--bare", "-b", "main", str(remote))
            git(root, "clone", remote.as_uri(), str(author))
            git(author, "config", "user.name", "Local Test")
            git(author, "config", "user.email", "test@example.invalid")
            for path in (*publisher.SELF, "scripts/result_records.py"):
                put(path, (origin / path).read_text())
            lease = {"run_id": "result-test", "claimed_at": dt.datetime.now(dt.timezone.utc).isoformat()}
            put("agents/agent8/.lease.json", json.dumps(lease))
            put("results/README.md", scoreboard(0, 1))
            initial = card("x", "Candidate")
            promoted = card("x", "Verified")
            if scenario == "labels":
                initial = initial.replace("[Problem dossier]", "[Jet graph cover chains]")
                promoted = promoted.replace("[Problem dossier]", "[Problem dossier and scoped source/priority decision]")
            put("results/records/x.md", initial)
            put("problems/x/README.md", "# x\n")
            commit("base")
            git(author, "push", "origin", "main")
            git(author, "switch", "-c", "prepared")
            put("problems/x/review.md", "review accepted\n")
            put("results/records/x.md", promoted)
            put("results/README.md", scoreboard(7 if scenario == "counts" else 1, 0))
            if scenario == "legacy":
                put("results/complete-solutions.md", "Old layout must stay retired.\n")
            prepared = commit("Agent 8: promote x")
            git(author, "push", "origin", "prepared")
            git(author, "switch", "main")
            put("problems/y/README.md", "# y\n")
            put("results/records/y.md", card("y", "Candidate"))
            put("results/README.md", scoreboard(0, 2))
            concurrent = commit("Another agent: add y")
            git(author, "push", "origin", "main")
            git(root, "clone", "--depth=1", "--no-checkout", remote.as_uri(), str(runner))
            git(runner, "sparse-checkout", "init", "--no-cone")
            (runner / ".git/info/sparse-checkout").write_text(
                "/scripts/publish_research_checkpoint.py\n/scripts/result_records.py\n")
            git(runner, "checkout", "main")
            env = dict(os.environ, PREPARED=prepared, AGENT="agent8", RUN_ID=lease["run_id"],
                       CLAIMED_AT=lease["claimed_at"], REPLAY_INDEXES="[]", READ_DEPENDENCIES="{}",
                       PROMOTION_REPLAY='{"count_delta":1,"ledger_anchors":["entry-retired"]}'
                           if scenario == "payload" else "null")
            run = subprocess.run(["python3", publisher.SELF[0]], cwd=runner, env=env,
                                 capture_output=True, text=True)
            head = git(remote, "rev-parse", "main")
            if scenario in ("success", "labels"):
                self.assertEqual(run.returncode, 0, run.stderr)
                self.assertIn("PUBLISHED", run.stdout)
                self.assertEqual(git(remote, "show", "main^"), git(remote, "show", concurrent))
                self.assertEqual(git(remote, "show", "main:results/README.md"), scoreboard(1, 1).strip())
                self.assertEqual(git(remote, "show", "main:results/records/x.md"), promoted.strip())
                self.assertEqual(git(remote, "show", "main:results/records/y.md"), card("y", "Candidate").strip())
            else:
                self.assertNotEqual(run.returncode, 0)
                self.assertIn({"counts": "must change only the counters", "legacy": "Retired or unsupported results path",
                               "payload": "Legacy promotion_replay is retired"}[scenario], run.stderr)
                self.assertEqual(head, concurrent)


if __name__ == "__main__":
    unittest.main()
