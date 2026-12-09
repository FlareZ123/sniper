"""Run the recovery workflow's exact script with a local bare remote."""
import json
import os
from pathlib import Path
import subprocess
import tempfile
import textwrap
import unittest

from scripts.test_result_record_publication import card, scoreboard


class Recovery(unittest.TestCase):
    def test_exact_record_recovery_and_derived_scoreboard(self):
        self.recover(False)

    def test_reject_legacy_index_manifest(self):
        self.recover(True)

    def recover(self, legacy):
        source = Path(__file__).resolve().parents[1]
        workflow_path = ".github/workflows/reconcile-recovery.yml"
        workflow = (source / workflow_path).read_text()
        body = textwrap.dedent(workflow.split("python3 - <<'PY'\n", 1)[1].rsplit("\n          PY", 1)[0])
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            remote, author, runner = [root / name for name in ("local.git", "author", "runner")]
            def git(cwd, *args):
                return subprocess.check_output(["git", *args], cwd=cwd, stderr=subprocess.PIPE).decode().strip()
            def put(path, content):
                target = author / path
                target.parent.mkdir(parents=True, exist_ok=True)
                target.write_text(content)
            def obj(path):
                return git(author, "rev-parse", "HEAD:"+path)
            git(root, "init", "--bare", "-b", "main", str(remote))
            git(root, "clone", remote.as_uri(), str(author))
            git(author, "config", "user.name", "Local Test")
            git(author, "config", "user.email", "test@example.invalid")
            lease = {"run_id": "organizer-test", "claimed_at": "2026-12-09T05:00:00Z"}
            packet = "recovery/agent8/123-1"
            put("agents/organizer/.lease.json", json.dumps(lease))
            put("results/README.md", scoreboard(0, 1))
            put("results/records/x.md", card("x", "Candidate"))
            put("problems/x/README.md", "# x\n")
            put("recovery/README.md", "# Recovery\n\n| Packet | Canonical evidence | Current disposition |\n|---|---|---|\n\n## Reconciliation convention\n")
            put(packet+"/result.md", card("x", "Verified"))
            put(packet+"/review.md", "recovered accepting review\n")
            if legacy:
                put(packet+"/index-literal-replacements.json", json.dumps(
                    [{"path":"results/candidate-solutions.md","old":"previous","new":"revised"}]))
            put(workflow_path, workflow)
            put("scripts/result_records.py", (source / "scripts/result_records.py").read_text())
            git(author, "add", ".")
            git(author, "commit", "-qm", "base")
            git(author, "push", "origin", "main")
            head = git(author, "rev-parse", "HEAD")
            record = "results/records/x.md"
            plan = {"slug":"x", "problem_tree":obj("problems/x"), "packet_tree":obj(packet),
                    "lease":lease, "recovery_row":"| agent8/123-1 | exact proof | recovered |",
                    "files":[{"path":"problems/x/review.md","old_blob":None,
                              "new_blob":obj(packet+"/review.md"),"source":"review.md"}],
                    "records":[{"path":record,"old_blob":obj(record),
                                "new_blob":obj(packet+"/result.md"),"source":"result.md"}]}
            git(root, "clone", "--depth=1", remote.as_uri(), str(runner))
            args = dict(os.environ, PACKET=packet, PLAN=json.dumps(plan))
            run = subprocess.run(["python3", "-c", body], cwd=runner, env=args, capture_output=True, text=True)
            if legacy:
                self.assertNotEqual(run.returncode, 0)
                self.assertIn("Only the problem portfolio accepts literal index edits",run.stderr)
                self.assertEqual(git(remote, "rev-parse", "main"),head)
            else:
                self.assertEqual(run.returncode,0,run.stderr)
                self.assertIn("Published",run.stdout)
                self.assertEqual(git(remote,"show","main:results/README.md"),scoreboard(1,0).strip())
                self.assertEqual(git(remote,"show","main:"+record),card("x","Verified").strip())
                self.assertEqual(git(remote,"show","main:problems/x/review.md"),"recovered accepting review")
                self.assertIn("agent8/123-1",git(remote,"show","main:recovery/README.md"))


if __name__ == "__main__":
    unittest.main()
