#!/usr/bin/env python3
"""Local Git integration tests; no GitHub credentials or network needed."""
import os
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest.mock import patch

from publish_ci_transcript import publish

SOURCE = "problems/example/sims/compute.py"
OUTPUT = "problems/example/im-results/log.txt"


def run(cwd, *args):
    p = subprocess.run(["git", *args], cwd=cwd, check=True,
                       stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    return p.stdout.decode().strip()


class PublishTranscriptTest(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.remote = self.root / "remote.git"
        self.writer = self.root / "writer"
        self.runner = self.root / "runner"
        run(self.root, "init", "--bare", "-b", "main", str(self.remote))
        run(self.remote, "config", "uploadpack.allowFilter", "true")
        run(self.root, "clone", self.remote.as_uri(), str(self.writer))
        self.config(self.writer)
        self.write(SOURCE, "print('computed')\n")
        self.write("README.md", "original\n")
        self.advance("initial")
        self.base = run(self.writer, "rev-parse", "HEAD")
        run(self.root, "clone", "--depth=1", "--filter=blob:none", "--no-checkout", self.remote.as_uri(), str(self.runner))
        self.config(self.runner)
        run(self.runner, "sparse-checkout", "init", "--no-cone")
        run(self.runner, "sparse-checkout", "set", "--no-cone", "/" + SOURCE)
        run(self.runner, "checkout", "main")
        self.source = self.root / "transcript.txt"
        self.source.write_bytes(b"first result\r\nSCRIPT_EXIT_CODE=0\n")
        old = Path.cwd()
        os.chdir(self.runner)
        self.addCleanup(os.chdir, old)
        self.sleep = patch("publish_ci_transcript.time.sleep", return_value=None)
        self.sleep.start()
        self.addCleanup(self.sleep.stop)

    def config(self, repo):
        run(repo, "config", "user.name", "CI test")
        run(repo, "config", "user.email", "test@example.invalid")

    def write(self, path, text):
        p = self.writer / path
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(text)

    def advance(self, message):
        run(self.writer, "add", ".")
        run(self.writer, "commit", "-m", message)
        run(self.writer, "push", "origin", "main")

    def publish(self, guards=None, output=OUTPUT):
        return publish(self.base, "main", guards or [SOURCE], output,
                       self.source, "Agent 1: retain CI transcript", attempts=3)

    def remote_head(self):
        return run(self.remote, "rev-parse", "main")

    def check_output(self):
        p = subprocess.run(["git", "show", "main:" + OUTPUT], cwd=self.remote,
                           check=True, stdout=subprocess.PIPE)
        self.assertEqual(p.stdout, self.source.read_bytes())

    def test_unrelated_advance_and_idempotence(self):
        self.write("README.md", "concurrent edit\n")
        self.advance("unrelated")
        previous = self.remote_head()
        runner_head = run(self.runner, "rev-parse", "HEAD")
        runner_index = (self.runner / ".git/index").read_bytes()
        commit = self.publish()
        self.assertEqual(self.remote_head(), commit)
        self.assertEqual(run(self.remote, "rev-parse", commit + "^"), previous)
        self.assertEqual(run(self.remote, "show", "main:README.md"), "concurrent edit")
        self.check_output()
        self.assertEqual(run(self.runner, "rev-parse", "HEAD"), runner_head)
        self.assertEqual((self.runner / ".git/index").read_bytes(), runner_index)
        self.assertFalse((self.runner / OUTPUT).exists())
        self.assertEqual(self.publish(), commit)
        self.assertEqual(self.remote_head(), commit)

    def test_changed_input_refused(self):
        self.write(SOURCE, "print('different computation')\n")
        self.advance("input change")
        previous = self.remote_head()
        with self.assertRaisesRegex(ValueError, "input changed"):
            self.publish()
        self.assertEqual(self.remote_head(), previous)

    def test_changed_output_refused(self):
        self.write(OUTPUT, "different result\n")
        self.advance("concurrent result")
        previous = self.remote_head()
        with self.assertRaisesRegex(ValueError, "output changed"):
            self.publish()
        self.assertEqual(self.remote_head(), previous)
        self.assertEqual(run(self.remote, "show", "main:" + OUTPUT), "different result")

    def install_race(self, path):
        # A real pre-push race: another clone advances the same remote ref once.
        hook = self.runner / ".git/hooks/pre-push"
        (self.writer / path).parent.mkdir(parents=True, exist_ok=True)
        hook.write_text("#!/bin/sh\nset -eu\n"
                        f"if [ ! -f '{self.root}/raced' ]; then\n"
                        f"  touch '{self.root}/raced'\n"
                        f"  printf 'raced\\n' > '{self.writer}/{path}'\n"
                        f"  git -C '{self.writer}' add -- '{path}'\n"
                        f"  git -C '{self.writer}' commit -m race\n"
                        f"  git -C '{self.writer}' push origin main\n"
                        "fi\n")
        hook.chmod(0o755)

    def test_nonfastforward_retry(self):
        self.install_race("README.md")
        commit = self.publish(guards=["problems/example/sims"])
        self.assertEqual(self.remote_head(), commit)
        self.check_output()
        self.assertEqual(run(self.remote, "show", "main:README.md"), "raced")

    def test_nonfastforward_changed_input_refused(self):
        self.install_race(SOURCE)
        with self.assertRaisesRegex(ValueError, "input changed"):
            self.publish()
        self.assertEqual(run(self.remote, "show", "main:" + SOURCE), "raced")
        self.assertEqual(run(self.remote, "ls-tree", "main", "--", OUTPUT), "")

    def test_nonfastforward_changed_output_refused(self):
        self.install_race(OUTPUT)
        with self.assertRaisesRegex(ValueError, "output changed"):
            self.publish()
        self.assertEqual(run(self.remote, "show", "main:" + OUTPUT), "raced")

    def test_scope_and_symlink_refused(self):
        with self.assertRaisesRegex(ValueError, "problem-local"):
            self.publish(output="results/README.md")
        with self.assertRaisesRegex(ValueError, "contains output"):
            self.publish(guards=["problems/example"])
        self.source.unlink()
        self.source.symlink_to(self.writer / SOURCE)
        with self.assertRaisesRegex(ValueError, "regular file"):
            self.publish()


if __name__ == "__main__":
    unittest.main()
