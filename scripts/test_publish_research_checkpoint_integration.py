"""Local bare-remote integration test of the actual publication entry point."""
import datetime as dt
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

from scripts import publish_research_checkpoint as p


class PublishIntegrationTest(unittest.TestCase):
    def test_publishes_prepared_data_over_concurrent_unrelated_main(self):
        source = Path(__file__).resolve().parents[1]
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            remote, author, runner = root / 'remote.git', root / 'author', root / 'runner'
            def git(cwd, *args):
                return subprocess.check_output(['git', *args], cwd=cwd, stderr=subprocess.PIPE).decode().strip()
            git(root, 'init', '--bare', '-b', 'main', str(remote))
            git(root, 'clone', remote.as_uri(), str(author))
            git(author, 'config', 'user.name', 'Test')
            git(author, 'config', 'user.email', 'test@example.invalid')
            def put(path, content):
                f = author / path
                f.parent.mkdir(parents=True, exist_ok=True)
                f.write_text(content)
            def commit(message):
                git(author, 'add', '.')
                git(author, 'commit', '-qm', message)
                return git(author, 'rev-parse', 'HEAD')
            lease = {'run_id': 'integration', 'claimed_at': dt.datetime.now(dt.timezone.utc).isoformat()}
            put('agents/agent1/.lease.json', json.dumps(lease))
            put('problems/x/proof.md', 'proof\n')
            put('results/README.md', '# Results\n\nA\nB\nC\nD\nE\nF\nG\nH\nI\nJ\nK\nL\nM\n')
            for f in p.SELF:
                (author / f).parent.mkdir(parents=True, exist_ok=True)
                shutil.copyfile(source / f, author / f)
            base = commit('base')
            git(author, 'push', 'origin', 'main')
            git(author, 'switch', '-c', 'prepared')
            put('problems/x/review.md', 'review\n')
            idx = author / 'results/README.md'
            idx.write_text(idx.read_text().replace('G\n', 'G reviewed\n'))
            prepared = commit('Agent 1: candidate review')
            pin = git(author, 'rev-parse', prepared + ':problems/x/review.md')
            git(author, 'push', 'origin', 'prepared')
            git(author, 'switch', 'main')
            idx.write_text(idx.read_text().replace('M\n', 'M concurrent\n'))
            concurrent = commit('unrelated concurrent index edit')
            git(author, 'push', 'origin', 'main')
            git(root, 'clone', '--depth=1', remote.as_uri(), str(runner))
            env = dict(os.environ, PREPARED=prepared, AGENT='agent1', RUN_ID=lease['run_id'],
                       CLAIMED_AT=lease['claimed_at'], REPLAY_INDEXES='["results/README.md"]',
                       READ_DEPENDENCIES='{}')
            result = subprocess.run(['python3', p.SELF[0]], cwd=runner, env=env, capture_output=True, text=True)
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
            self.assertIn('PUBLISHED', result.stdout)
            head = git(remote, 'rev-parse', 'main')
            self.assertEqual(git(remote, 'show', '-s', '--format=%P', head), concurrent)
            self.assertEqual(git(remote, 'rev-parse', head + ':problems/x/review.md'), pin)
            text = git(remote, 'show', head + ':results/README.md')
            self.assertIn('G reviewed', text)
            self.assertIn('M concurrent', text)
            self.assertEqual(git(remote, 'show', head + ':agents/agent1/.lease.json'), json.dumps(lease))
            self.assertNotEqual(base, head)


if __name__ == '__main__':
    unittest.main()
