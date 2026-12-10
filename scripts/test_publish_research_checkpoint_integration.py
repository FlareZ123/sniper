"""Local bare-remote integration test of the actual publication entry point."""
import contextlib
import datetime as dt
import io
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
from unittest import mock

from scripts import publish_research_checkpoint as p


class PublishIntegrationTest(unittest.TestCase):
    def test_checked_tree_rejects_missing_or_nonblob_replacement(self):
        with tempfile.TemporaryDirectory() as tmp:
            cwd = os.getcwd()
            try:
                os.chdir(tmp)
                p.git("init", "-q")
                tree = p.git("mktree", data=b"").stdout.decode().strip()
                for bad in ("0" * 40, tree):
                    with self.subTest(bad=bad), self.assertRaisesRegex(
                            ValueError, "Missing or non-blob staged replacement"):
                        p.write_checked_tree([bad])
            finally:
                os.chdir(cwd)

    def test_publishes_prepared_data_over_concurrent_unrelated_main(self):
        self.publish_scenario()

    def test_literal_patch_transport_large_index(self):
        self.publish_scenario(patch_transport=True)

    def test_ref_lock_race_rebuilds_on_fresh_head(self):
        self.publish_scenario('unrelated')

    def test_ref_lock_race_changed_problem_fails_closed(self):
        self.publish_scenario('dependency')

    def test_ref_lock_race_lost_lease_fails_closed(self):
        self.publish_scenario('lease')

    def test_complete_record_replay_over_adjacent_changes(self):
        self.publish_scenario(record_mode=True)

    def test_complete_record_replay_after_repairing_unrelated_legacy_row(self):
        self.publish_scenario(record_mode=True, legacy_portfolio=True)

    def test_explicit_promotion_replay_over_independent_promotion(self):
        self.publish_scenario(record_mode=True, promotion=True)

    def test_sparse_partial_clone_promotion_and_out_of_cone_files(self):
        self.publish_scenario(record_mode=True, promotion=True, overlap_guards=True, sparse=True)

    def test_sparse_partial_clone_ref_lock_race(self):
        self.publish_scenario('unrelated', sparse=True)

    def test_sparse_partial_clone_dependency_race(self):
        self.publish_scenario('dependency', sparse=True)

    def test_sparse_partial_clone_large_index_patch_transport(self):
        self.publish_scenario(sparse=True, patch_transport=True)

    def test_sparse_partial_clone_lease_loss(self):
        self.publish_scenario('lease', sparse=True)

    def test_explicit_write_path_read_pins_publish(self):
        self.publish_scenario(overlap_guards=True)

    def test_explicit_write_path_read_pins_reject_same_problem_race(self):
        self.publish_scenario('dependency', overlap_guards=True)

    def publish_scenario(self, race=None, record_mode=False, legacy_portfolio=False, promotion=False, overlap_guards=False, sparse=False, patch_transport=False):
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
            if sparse:
                put('problems/x/obsolete.md', 'obsolete\n')
                put('resources/untouched.txt', 'untouched\n')
            put('results/README.md', '# Results\n\nA\nB\nC\nD\nE\nF\nG\nH\nI\nJ\nK\nL\nM\n')
            if record_mode:
                put('results/README.md', '# Results\n\n## Current\n' +
                    ''.join(f'- **{c}:** {c}\n' for c in 'ABCDEFGHIJKLM'))
                put('problems/README.md', '# Portfolio\n\n| Problem | Status | Current result / next obligation |\n|---|---|---|\n'
                    '| [Y](y/README.md) | open | proof |\n| [X](x/README.md) | open | proof |\n| [Z](z/README.md) | open | proof |\n')
            if promotion:
                idx = author / 'results/README.md'
                idx.write_text(idx.read_text().replace('# Results\n\n', '# Results\n\n**10 internally verified complete original-problem solutions**\n\n'))
                put('results/complete-solutions.md', p.LEDGER_HEADER.decode() + '<a name="entry-old"></a>\n### Old\n\nOld evidence.\n\n')
            portfolio = author / 'problems/README.md'
            if legacy_portfolio:
                portfolio.write_text(portfolio.read_text().replace('[Y](y/README.md) | open | proof',
                                                                   '[Y](y/README.md) | open | slack |C|+2s'))
            if patch_transport:
                idx = author / 'results/README.md'
                idx.write_text(idx.read_text() + 'large UTF-8 line ' + 'α' * (2 * 1024 * 1024 + 128) + '\n')
            for f in (*p.SELF, "scripts/result_records.py"):
                (author / f).parent.mkdir(parents=True, exist_ok=True)
                shutil.copyfile(source / f, author / f)
            base = commit('base')
            git(author, 'push', 'origin', 'main')
            git(author, 'switch', '-c', 'prepared')
            put('problems/x/review.md', 'review\n')
            if sparse:
                (author / 'problems/x/obsolete.md').unlink()
            if overlap_guards:
                put('problems/x/proof.md', 'revised proof\n')
            idx = author / 'results/README.md'
            idx.write_text(idx.read_text().replace('G\n', 'G reviewed\n'))
            if record_mode:
                portfolio.write_text(portfolio.read_text().replace('[X](x/README.md) | open', '[X](x/README.md) | candidate'))
            if promotion:
                idx.write_text(idx.read_text().replace('**10 ', '**11 '))
                ledger = author / 'results/complete-solutions.md'
                ledger.write_text(ledger.read_text().replace(p.LEDGER_HEADER.decode(),
                    p.LEDGER_HEADER.decode() + '<a name="entry-new"></a>\n### New\n\nNew evidence.\n\n'))
            if patch_transport:
                # The transport never carries a replacement of the >4 MiB index.
                idx.write_bytes(subprocess.check_output(['git', 'show', base + ':results/README.md'], cwd=author))
                put('agents/agent1/' + p.PATCH_MANIFEST, json.dumps({
                    'version': 1, 'indexes': [{'path': 'results/README.md',
                    'base_blob': git(author, 'rev-parse', base + ':results/README.md'),
                    'edits': [{'old': 'G\n', 'new': 'G reviewed\n'}]}]}))
            prepared = commit('Agent 1: candidate review')
            if patch_transport:
                self.assertEqual(git(author, 'rev-parse', base + ':results/README.md'),
                                 git(author, 'rev-parse', prepared + ':results/README.md'))
            pin = git(author, 'rev-parse', prepared + ':problems/x/review.md')
            git(author, 'push', 'origin', 'prepared')
            git(author, 'switch', 'main')
            idx.write_text(idx.read_text().replace('M\n', 'M concurrent\n'))
            if record_mode:
                idx.write_text(idx.read_text().replace('F\n', 'F neighbor\n'))
                portfolio.write_text(portfolio.read_text().replace('[Y](y/README.md) | open', '[Y](y/README.md) | partial'))
            if legacy_portfolio:
                portfolio.write_text(portfolio.read_text().replace('|C|', r'\|C\|'))
            if promotion:
                idx.write_text(idx.read_text().replace('**10 ', '**12 '))
                ledger = author / 'results/complete-solutions.md'
                ledger.write_text(ledger.read_text().replace(p.LEDGER_HEADER.decode(),
                    p.LEDGER_HEADER.decode() + '<a id="entry-other"></a>\n### Other\n\nOther evidence.\n\n'))
            concurrent = commit('unrelated concurrent index edit')
            git(author, 'push', 'origin', 'main')
            def assert_untouched_blob_is_lazy():
                # Do not let the assertion itself hydrate the promisor blob.
                untouched_pin = git(author, 'rev-parse', base + ':resources/untouched.txt')
                probe = subprocess.run(['git', 'cat-file', '-e', untouched_pin], cwd=runner,
                    env=dict(os.environ, GIT_NO_LAZY_FETCH='1'), capture_output=True)
                self.assertNotEqual(probe.returncode, 0,
                                    'publication hydrated an unrelated sparse-clone blob')

            if sparse:
                # Match actions/checkout's blob:none sparse-checkout transport.
                # All proof/index/lease paths remain outside the working tree;
                # the publisher must use the exact Git objects, not local files.
                git(remote, 'config', 'uploadpack.allowFilter', 'true')
                git(remote, 'config', 'uploadpack.allowAnySHA1InWant', 'true')
                git(root, 'clone', '--depth=1', '--filter=blob:none', '--no-checkout',
                    remote.as_uri(), str(runner))
                git(runner, 'sparse-checkout', 'init', '--no-cone')
                (runner / '.git/info/sparse-checkout').write_text('/' + p.SELF[0] + '\n/scripts/result_records.py\n')
                git(runner, 'checkout', 'main')
                self.assertEqual(git(runner, 'config', 'remote.origin.partialclonefilter'), 'blob:none')
                self.assertTrue((runner / p.SELF[0]).is_file())
                self.assertFalse((runner / 'problems').exists())
                self.assertFalse((runner / 'results').exists())
                self.assertFalse((runner / 'agents').exists())
                assert_untouched_blob_is_lazy()
            else:
                git(root, 'clone', '--depth=1', remote.as_uri(), str(runner))
            env = dict(os.environ, PREPARED=prepared, AGENT='agent1', RUN_ID=lease['run_id'],
                       CLAIMED_AT=lease['claimed_at'], REPLAY_INDEXES='["results/README.md"]',
                       READ_DEPENDENCIES='{}', RECORD_REPLAY_INDEXES='[]')
            env['EXPAND_INDEX_PATCHES'] = 'true' if patch_transport else 'false'
            if overlap_guards:
                env['READ_DEPENDENCIES'] = json.dumps({
                    'problems/x/proof.md': git(author, 'rev-parse', base + ':problems/x/proof.md'),
                    'problems/x/review.md': None,
                })
            if record_mode:
                env['REPLAY_INDEXES'] = env['RECORD_REPLAY_INDEXES'] = '["results/README.md","problems/README.md"]'
            if promotion:
                env['REPLAY_INDEXES'] = '["results/README.md","problems/README.md","results/complete-solutions.md"]'
                env['PROMOTION_REPLAY'] = '{"count_delta":1,"ledger_anchors":["entry-new"]}'
            if race is None:
                result = subprocess.run(['python3', p.SELF[0]], cwd=runner, env=env, capture_output=True, text=True)
                self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
                output = result.stdout
            else:
                original_git = p.git
                raced = []
                pushes = []

                def racing_git(*args, **kwargs):
                    if args[0] != 'push':
                        return original_git(*args, **kwargs)
                    pushes.append(args)
                    if len(pushes) != 1:
                        return original_git(*args, **kwargs)
                    # Advance the actual bare remote after the publisher has
                    # built its commit but before the first non-force push.
                    if race == 'unrelated':
                        put('problems/z/new.md', 'concurrent unrelated bytes\n')
                    elif race == 'dependency':
                        put('problems/x/proof.md', 'changed proof\n')
                    else:
                        put('agents/agent1/.lease.json', json.dumps({**lease, 'run_id': 'other'}))
                    raced.append(commit('ref-lock race'))
                    git(author, 'push', 'origin', 'main')
                    rejected = original_git(*args, **kwargs)
                    self.assertNotEqual(rejected.returncode, 0)
                    self.assertEqual(git(remote, 'rev-parse', 'main'), raced[0])
                    # The local remote normally rejects at advertisement time.
                    # Substitute GitHub's observed ref-lock porcelain status
                    # for this real rejected push; all fetches, guard checks,
                    # index writes and subsequent pushes remain real Git.
                    status = (f"To {remote.as_uri()}\n!\t{args[-1]}\t"
                              f"[remote rejected] (cannot lock ref 'refs/heads/main': "
                              f"is at {raced[0]} but expected {concurrent})\nDone\n")
                    return subprocess.CompletedProcess(rejected.args, rejected.returncode,
                                                       status.encode(), rejected.stderr)

                output_buffer = io.StringIO()
                old_cwd = os.getcwd()
                try:
                    os.chdir(runner)
                    with mock.patch.dict(os.environ, env), mock.patch.object(p, 'git', side_effect=racing_git), \
                            mock.patch.object(p.time, 'sleep'), contextlib.redirect_stdout(output_buffer):
                        if race == 'dependency':
                            with self.assertRaisesRegex(ValueError, 'Read dependency changed'):
                                p.main()
                        elif race == 'lease':
                            with self.assertRaisesRegex(ValueError, 'lease lost or changed'):
                                p.main()
                        else:
                            p.main()
                finally:
                    os.chdir(old_cwd)
                output = output_buffer.getvalue()
                if race != 'unrelated':
                    self.assertEqual(len(pushes), 1)
                    self.assertEqual(git(remote, 'rev-parse', 'main'), raced[0])
                    self.assertNotIn('PUBLISHED', output)
                    if race == 'dependency':
                        report = [json.loads(line.split(' ', 1)[1]) for line in output.splitlines()
                                  if line.startswith('CHECKPOINT_CONFLICT ')]
                        entries = [json.loads(line.split(' ', 1)[1]) for line in output.splitlines()
                                   if line.startswith('CHECKPOINT_CONFLICT_ENTRY ')]
                        self.assertEqual(len(report), 1)
                        self.assertEqual(report[0]['parent'], base)
                        self.assertEqual(report[0]['prepared'], prepared)
                        self.assertEqual(report[0]['live'], raced[0])
                        self.assertTrue(report[0]['guard_still_fails'])
                        self.assertEqual(report[0]['leaf_changes'], 1)
                        self.assertEqual(len(entries), 1)
                        item = entries[0]
                        path = 'problems/x/proof.md'
                        self.assertEqual(item['path'], path)
                        self.assertEqual(item['parent']['sha'], git(author, 'rev-parse', base + ':' + path))
                        self.assertEqual(item['live']['sha'], git(author, 'rev-parse', raced[0] + ':' + path))
                        self.assertEqual(item['prepared']['sha'], git(author, 'rev-parse', prepared + ':' + path))
                        self.assertEqual(item['relation'], 'different-at-path' if overlap_guards else 'unchanged-at-path')
                    return
                self.assertEqual(len(pushes), 2)
                concurrent = raced[0]
                self.assertEqual(git(remote, 'show', 'main:problems/z/new.md'), 'concurrent unrelated bytes')
            self.assertIn('PUBLISHED', output)
            head = git(remote, 'rev-parse', 'main')
            if patch_transport:
                self.assertIn('PATCH_TRANSPORT ' + prepared, output)
                self.assertNotIn('agents/agent1/' + p.PATCH_MANIFEST,
                                 git(remote, 'ls-tree', '-r', '--name-only', head).splitlines())
                self.assertGreater(int(git(remote, 'cat-file', '-s', head + ':results/README.md')), 4 * 1024 * 1024)
            self.assertEqual(git(remote, 'show', '-s', '--format=%P', head), concurrent)
            self.assertEqual(git(remote, 'rev-parse', head + ':problems/x/review.md'), pin)
            if sparse:
                self.assertNotIn('problems/x/obsolete.md', git(remote, 'ls-tree', '-r', '--name-only', head).splitlines())
                self.assertEqual(git(remote, 'show', head + ':resources/untouched.txt'), 'untouched')
                self.assertFalse((runner / 'problems').exists())
                assert_untouched_blob_is_lazy()
            if overlap_guards:
                self.assertEqual(git(remote, 'rev-parse', head + ':problems/x/proof.md'),
                                 git(author, 'rev-parse', prepared + ':problems/x/proof.md'))
            text = git(remote, 'show', head + ':results/README.md')
            self.assertIn('G reviewed', text)
            self.assertIn('M concurrent', text)
            if record_mode:
                self.assertIn('F neighbor', text)
                table = git(remote, 'show', head + ':problems/README.md')
                self.assertIn('[Y](y/README.md) | partial', table)
                self.assertIn('[X](x/README.md) | candidate', table)
                if legacy_portfolio:
                    self.assertIn(r'slack \|C\|+2s', table)
                    self.assertNotIn('slack |C|+2s', table)
            if promotion:
                self.assertIn('**13 internally verified complete original-problem solutions**', text)
                ledger = git(remote, 'show', head + ':results/complete-solutions.md')
                self.assertLess(ledger.index('entry-new'), ledger.index('entry-other'))
                self.assertLess(ledger.index('entry-other'), ledger.index('entry-old'))
                self.assertEqual(ledger.count('entry-new'), 1)
            self.assertEqual(git(remote, 'show', head + ':agents/agent1/.lease.json'), json.dumps(lease))
            self.assertNotEqual(base, head)


class ConflictReportTest(unittest.TestCase):
    def test_literal_bounded_conflict(self):
        with tempfile.TemporaryDirectory() as tmp:
            cwd = os.getcwd()
            try:
                os.chdir(tmp)
                def git(*args):
                    return subprocess.check_output(['git', *args], stderr=subprocess.PIPE).decode().strip()
                def put(name, data):
                    path = Path(name)
                    path.parent.mkdir(parents=True, exist_ok=True)
                    path.write_text(data)
                def commit(msg):
                    git('add', '-A')
                    git('commit', '-qm', msg)
                    return git('rev-parse', 'HEAD')
                git('init', '-b', 'main')
                git('config', 'user.name', 'Test')
                git('config', 'user.email', 'test@example.invalid')
                for name in ('change', 'delete', 'equal', 'literal[1]', 'mode'):
                    put('problems/x/' + name + '.md', 'original')
                parent = commit('base')
                git('switch', '-c', 'prepared')
                put('problems/x/change.md', 'prepared')
                put('problems/x/equal.md', 'same')
                prepared = commit('prepared')
                git('switch', 'main')
                put('problems/x/change.md', 'live')
                Path('problems/x/delete.md').unlink()
                put('problems/x/equal.md', 'same')
                put('problems/x/literal[1].md', 'live')
                put('problems/x/added\n::error::not-a-command.md', 'added')
                Path('problems/x/mode.md').chmod(0o755)
                for i in range(20):
                    put(f'problems/x/z{i:02}.md', 'new')
                put('problems/y/outside.md', 'outside')
                live = commit('live')
                buffer = io.StringIO()
                with contextlib.redirect_stdout(buffer), self.assertRaisesRegex(ValueError, 'guard remains'):
                    p.checked_conflict(False, 'guard remains', 'problems/x', live, (parent, prepared))
                lines = buffer.getvalue().splitlines()
                header = json.loads(lines[0].split(' ', 1)[1])
                self.assertEqual(header['leaf_changes'], 26)
                self.assertEqual(header['shown'], 12)
                self.assertTrue(header['guard_still_fails'])
                rows = {r['path']: r for r in (json.loads(line.split(' ', 1)[1]) for line in lines[1:])}
                self.assertEqual(len(rows), 12)
                self.assertEqual(rows['problems/x/change.md']['relation'], 'different-at-path')
                self.assertEqual(rows['problems/x/equal.md']['relation'], 'same-as-prepared-at-path')
                self.assertIsNone(rows['problems/x/delete.md']['live'])
                self.assertEqual(rows['problems/x/literal[1].md']['prepared']['sha'],
                                 git('rev-parse', prepared + ':problems/x/literal[1].md'))
                self.assertEqual(rows['problems/x/mode.md']['live']['mode'], '100755')
                self.assertIsNone(rows['problems/x/added\n::error::not-a-command.md']['parent'])
                self.assertTrue(all(line.startswith('CHECKPOINT_CONFLICT') for line in lines))
                self.assertEqual(git('rev-parse', 'HEAD'), live)
                self.assertEqual(git('status', '--porcelain'), '')
            finally:
                os.chdir(cwd)

    def test_diagnostic_failure_does_not_change_guard(self):
        with mock.patch.object(p, 'report_dependency_conflict', side_effect=RuntimeError('test')), contextlib.redirect_stdout(io.StringIO()) as buffer:
            with self.assertRaisesRegex(ValueError, '^original guard$'):
                p.checked_conflict(False, 'original guard', 'problems/x', 'live', ('parent', 'prepared'))
            self.assertIn('CHECKPOINT_CONFLICT_UNAVAILABLE RuntimeError', buffer.getvalue())


if __name__ == '__main__':
    unittest.main()
