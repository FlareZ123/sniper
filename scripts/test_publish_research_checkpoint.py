import datetime as dt
import json
import os
from pathlib import Path
import subprocess
import tempfile
import unittest
from scripts import publish_research_checkpoint as p


class ExactReplayTest(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.cwd = os.getcwd()
        os.chdir(self.tmp.name)
        self.addCleanup(self.tmp.cleanup)
        self.addCleanup(os.chdir, self.cwd)
        self.git('init', '-q', '-b', 'main')
        self.git('config', 'user.name', 'Test')
        self.git('config', 'user.email', 'test@example.invalid')
        self.lease = {'run_id': 'test-run', 'claimed_at': dt.datetime.now(dt.timezone.utc).isoformat()}
        self.put('agents/agent1/.lease.json', json.dumps(self.lease))
        self.put('problems/x/proof.md', 'original proof\n')
        self.put('problems/y/proof.md', 'other dependency\n')
        self.put('results/README.md', '# Results\n\n**10 internally verified complete original-problem solutions**\n\nA\nB\nC\nD\nE\nF\nG\nH\nI\nJ\nK\nL\nM\n')
        self.put('results/complete-solutions.md', '# Ledger\n\n<a name="entry-old"></a>\nold\n\nmore\n')
        self.parent = self.commit('base')
        self.index = 'results/README.md'
        self.ledger = 'results/complete-solutions.md'
        self.guards = {'problems/y/proof.md': p.obj(self.parent, 'problems/y/proof.md')}

    def git(self, *args):
        return subprocess.check_output(['git', *args], stderr=subprocess.DEVNULL).decode().strip()

    def put(self, path, text):
        f = Path(path)
        f.parent.mkdir(parents=True, exist_ok=True)
        f.write_text(text)

    def commit(self, msg):
        self.git('add', '.')
        self.git('commit', '-qm', msg)
        return self.git('rev-parse', 'HEAD')

    def prepare(self):
        self.put('problems/x/review.md', 'independent review bytes\n')
        self.put(self.index, Path(self.index).read_text().replace('G\n', 'G reviewed\n'))
        self.put(self.ledger, Path(self.ledger).read_text().replace('# Ledger\n\n', '# Ledger\n\n<a name="entry-new"></a>\nnew\n\n'))
        prepared = self.commit('Agent 1: prepared test')
        specs, guards = p.prepare(self.parent, prepared, 'agent1', [self.index, self.ledger], self.guards)
        self.git('reset', '--hard', self.parent)
        return prepared, specs, guards

    def test_exact_replay_preserves_disjoint_changes_and_proof_bytes(self):
        prepared, specs, guards = self.prepare()
        self.put(self.index, Path(self.index).read_text().replace('M\n', 'M concurrent\n'))
        self.put('problems/z/new.md', 'unrelated proof\n')
        head = self.commit('concurrent')
        tree = p.build_tree(head, specs, guards)
        self.assertIn(b'G reviewed\n', p.read(tree, self.index))
        self.assertIn(b'M concurrent\n', p.read(tree, self.index))
        self.assertEqual(p.obj(tree, 'problems/x/review.md'), p.obj(prepared, 'problems/x/review.md'))
        self.assertEqual(p.obj(tree, 'problems/z/new.md'), p.obj(head, 'problems/z/new.md'))
        self.assertEqual(p.read(tree, self.ledger), p.read(prepared, self.ledger))

    def test_problem_and_cross_problem_dependencies_fail_closed(self):
        _, specs, guards = self.prepare()
        self.put('problems/x/other.md', 'same problem concurrency\n')
        head = self.commit('changed local tree')
        with self.assertRaisesRegex(ValueError, 'Read dependency changed'):
            p.build_tree(head, specs, guards)
        self.git('reset', '--hard', self.parent)
        self.put('problems/y/proof.md', 'changed external dependency\n')
        head = self.commit('changed dependency')
        with self.assertRaisesRegex(ValueError, 'Read dependency changed'):
            p.build_tree(head, specs, guards)

    def test_overlapping_index_change_and_duplicate_anchor_fail(self):
        _, specs, guards = self.prepare()
        self.put(self.index, Path(self.index).read_text().replace('G\n', 'G concurrent\n'))
        head = self.commit('same record')
        with self.assertRaisesRegex(ValueError, 'index context'):
            p.build_tree(head, specs, guards)
        self.git('reset', '--hard', self.parent)
        self.put(self.ledger, Path(self.ledger).read_text() + '\n<a name="entry-new"></a>\n')
        head = self.commit('same anchor elsewhere')
        with self.assertRaisesRegex(ValueError, 'Duplicate explicit catalog anchor'):
            p.build_tree(head, specs, guards)

    def test_exact_index_default_and_lease(self):
        prepared, _, _ = self.prepare()
        specs, guards = p.prepare(self.parent, prepared, 'agent1', [], self.guards)
        self.put(self.index, Path(self.index).read_text().replace('M\n', 'M concurrent\n'))
        head = self.commit('disjoint, no opt-in')
        with self.assertRaisesRegex(ValueError, 'Related file changed'):
            p.build_tree(head, specs, guards)
        p.check_lease(head, 'agent1', self.lease)
        self.put('agents/agent1/.lease.json', json.dumps({**self.lease, 'run_id': 'other'}))
        head = self.commit('lease lost')
        with self.assertRaisesRegex(ValueError, 'lease lost'):
            p.check_lease(head, 'agent1', self.lease)

    def test_reject_workflow_other_agent_and_symlink(self):
        for path in ('.github/workflows/evil.yml', 'agents/agent2/memory.md', 'agents/agent1/.lease.json'):
            self.put(path, 'not permitted\n')
            prepared = self.commit('Agent 1: prohibited')
            with self.assertRaisesRegex(ValueError, 'Unsupported prepared change'):
                p.prepare(self.parent, prepared, 'agent1', [], {})
            self.git('reset', '--hard', self.parent)
        Path('problems/x/link').symlink_to('proof.md')
        prepared = self.commit('Agent 1: symlink')
        with self.assertRaisesRegex(ValueError, 'ordinary files'):
            p.prepare(self.parent, prepared, 'agent1', [], {})

    def test_count_is_not_automatically_rebased(self):
        old = p.read(self.parent, self.index)
        new = old.replace(b'**10 ', b'**11 ')
        hunks = p.make_hunks(old, new, self.index)
        with self.assertRaisesRegex(ValueError, 'index context'):
            p.replay_hunks(old.replace(b'**10 ', b'**12 '), hunks, self.index)

    def test_ambiguous_context_rejected(self):
        old = b'a\nb\nc\nd\ne\nx\na\nb\nc\nd\ne\n'
        new = old.replace(b'c\n', b'changed\n', 1)
        with self.assertRaisesRegex(ValueError, 'ambiguous index context'):
            p.make_hunks(old, new, self.index)



class PushRejectionTest(unittest.TestCase):
    def test_exact_ref_lock_and_non_fast_forward_rejections(self):
        commit = '4b02c495173a7109afbb9313d51e2b29c0e67384'
        head = '7e3252d726cfc2bc890bc24c406e2ed5d743ea7f'
        observed = 'd7dfb0581766bb4166d5dcf07c36b2ae6ee6af96'
        later = 'f' * 40
        race = (f"[remote rejected] (cannot lock ref 'refs/heads/main': "
                f"is at {observed} but expected {head})")

        def push(reason, rc=1, source=commit, destination='refs/heads/main'):
            stdout = f'To https://github.com/example/repo\n!\t{source}:{destination}\t{reason}\nDone\n'
            return subprocess.CompletedProcess([], rc, stdout.encode(), b'error: failed to push some refs\n')

        for reason in (race, '[rejected] (fetch first)', '[rejected] (non-fast-forward)'):
            with self.subTest(reason=reason):
                self.assertTrue(p.retryable_push_rejection(push(reason), commit, head, observed))
                # More concurrent updates may land before the observation.
                self.assertTrue(p.retryable_push_rejection(push(reason), commit, head, later))
                self.assertFalse(p.retryable_push_rejection(push(reason), commit, head, head))
        for bad in (
                push(race, rc=0),
                push(race, source=later),
                push(race, destination='refs/heads/other'),
                push(race.replace(head, later)),
                push(race.replace(observed, head)),
                push(race + ' unexpected suffix'),
                push('[remote rejected] (hook declined)'),
                push('[remote rejected] (cannot lock ref)'),
                subprocess.CompletedProcess([], 1, b'', push(race).stdout),
                subprocess.CompletedProcess([], 1, b'', b'connection reset'),
                subprocess.CompletedProcess([], 1, push(race).stdout * 2, b'')):
            with self.subTest(report=bad.stdout, stderr=bad.stderr):
                self.assertFalse(p.retryable_push_rejection(bad, commit, head, observed))

if __name__ == '__main__':
    unittest.main()
