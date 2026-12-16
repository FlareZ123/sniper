import gzip
import json
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
from plan_lean_module_audit import plan, read_request

LEAN = shutil.which('lean')


class PlanTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.git('init', '-q')
        self.git('config', 'user.name', 'test')
        self.git('config', 'user.email', 'test@example.invalid')

    def git(self, *args):
        return subprocess.check_output(['git', *args], cwd=self.root, text=True).strip()

    def put(self, rel, content):
        p = self.root / rel
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(content, encoding='utf-8')

    def commit(self, path='problems/a/Target.lean'):
        self.git('add', '.')
        self.git('commit', '-qm', 'fixture')
        rev = self.git('rev-parse', 'HEAD')
        return dict(revision=rev, target=dict(source=path, blob=self.git('rev-parse', 'HEAD:' + path)),
                    declarations=['Target.answer'], allowed_axioms=['propext'],
                    expected_statements={'Target.answer': {'type': 'True'}})

    def test_bad_request_without_lean(self):
        p = self.root / 'request.json'
        p.write_text('{"target":{},"target":{}}')
        with self.assertRaisesRegex(ValueError, 'duplicate'):
            read_request(p)
        with self.assertRaisesRegex(ValueError, 'target request'):
            plan(self.root, {})
        self.put('problems/a/Target.lean', 'import Lean\n')
        request = self.commit()
        request['target']['blob'] = '0' * 40
        with self.assertRaisesRegex(ValueError, 'target blob'):
            plan(self.root, request)

    @unittest.skipUnless(LEAN, 'Lean unavailable')
    def test_diamond_and_comments_and_historical_revision(self):
        self.put('problems/a/sims/Base.lean', 'import Lean\n')
        self.put('problems/a/Left.lean', 'import Base\n')
        self.put('problems/a/Right.lean', 'module\npublic import Base\n')
        self.put('problems/a/Target.lean', '/- import Ghost /- nested -/ -/\nimport Left\nimport Right\n-- import Ghost\nthis body is not elaborated\n')
        self.put('problems/a/Unused.lean', 'import Missing\n')
        self.put('problems/a/other/Unused.lean', 'import Missing\n')
        self.put('problems/b/Base.lean', 'import Missing\n')
        req = self.commit()
        req['declaration_modules'] = {'Target.answer': 'Target'}
        self.put('problems/a/Target.lean', 'import Missing\n')
        self.commit()
        normalized, graph = plan(self.root, req, lean=LEAN)
        self.assertEqual([Path(m['source']).stem for m in normalized['modules']], ['Base', 'Left', 'Right', 'Target'])
        self.assertEqual(graph['local_dependencies'], {'Target': ['Left', 'Right'], 'Left': ['Base'], 'Right': ['Base'], 'Base': []})
        self.assertEqual(normalized['modules'][-1], req['target'])
        self.assertEqual({k:v for k,v in normalized.items() if k != 'modules'}, {k:v for k,v in req.items() if k != 'target'})
        self.assertEqual(graph['status'], 'planned-not-compiled')
        inventory = dict(revision=req['revision'], target=req['target'],
                         inventory=dict(module='Base', offset=1, limit=2))
        planned, graph2 = plan(self.root, inventory, lean=LEAN)
        self.assertEqual(planned['modules'], normalized['modules'])
        self.assertEqual(planned['inventory'], inventory['inventory'])
        self.assertEqual(graph2['local_dependencies'], graph['local_dependencies'])
        with self.assertRaisesRegex(ValueError, 'inventory cannot'):
            plan(self.root, dict(inventory, allowed_axioms=[]), lean=LEAN)
        self.assertFalse(list(self.root.rglob('*.olean')))

    @unittest.skipUnless(LEAN, 'Lean unavailable')
    def test_ambiguous_missing_cycle_and_standalone(self):
        self.put('problems/a/Target.lean', 'import Base\n')
        self.put('problems/a/Base.lean', 'import Target\n')
        req = self.commit()
        with self.assertRaisesRegex(ValueError, 'cyclic'):
            plan(self.root, req, lean=LEAN)
        self.put('problems/a/other/Base.lean', 'import Lean\n')
        req = self.commit()
        with self.assertRaisesRegex(ValueError, 'ambiguous'):
            plan(self.root, req, lean=LEAN)
        self.put('problems/a/Target.lean', 'import UnknownModule\n')
        req = self.commit()
        with self.assertRaisesRegex(ValueError, 'resolution failed.*UnknownModule'):
            plan(self.root, req, lean=LEAN)
        self.put('problems/a/Target.lean', 'import Lean\n')
        req = self.commit()
        with self.assertRaisesRegex(ValueError, 'standalone'):
            plan(self.root, req, lean=LEAN)

    @unittest.skipUnless(LEAN, 'Lean unavailable')
    def test_gzip_dependency_closure_and_collision(self):
        self.put('problems/a/Base.lean', 'import Lean\n')
        base = self.root / 'problems/a/Base.lean'
        target = self.root / 'problems/a/Target.lean.gz'
        target.write_bytes(gzip.compress(b'import Base\n', mtime=0))
        req = self.commit('problems/a/Target.lean.gz')
        normalized, graph = plan(self.root, req, lean=LEAN)
        self.assertEqual([m['source'] for m in normalized['modules']],
                         ['problems/a/Base.lean', 'problems/a/Target.lean.gz'])
        self.assertEqual(normalized['modules'][-1], req['target'])
        self.assertEqual(graph['local_dependencies'], {'Target': ['Base'], 'Base': []})
        self.assertEqual(graph['source_bytes'], len(b'import Lean\nimport Base\n'))
        self.assertEqual(graph['stored_source_bytes'], base.stat().st_size + target.stat().st_size)
        sibling = self.root / 'problems/a/Base.lean.gz'
        sibling.write_bytes(gzip.compress(base.read_bytes(), mtime=0))
        req = self.commit('problems/a/Target.lean.gz')
        with self.assertRaisesRegex(ValueError, 'ambiguous'):
            plan(self.root, req, lean=LEAN)
        base.unlink()
        req = self.commit('problems/a/Target.lean.gz')
        normalized, _ = plan(self.root, req, lean=LEAN)
        self.assertEqual(normalized['modules'][0]['source'], 'problems/a/Base.lean.gz')
        sibling.write_bytes(b'bad gzip')
        req = self.commit('problems/a/Target.lean.gz')
        with self.assertRaisesRegex(ValueError, 'gzip source archive'):
            plan(self.root, req, lean=LEAN)

    @unittest.skipUnless(LEAN, 'Lean unavailable')
    def test_bound_and_symlink(self):
        self.put('problems/a/Target.lean', 'import M0\n')
        for i in range(8):
            self.put(f'problems/a/M{i}.lean', f'import M{i+1}\n' if i < 7 else 'import Lean\n')
        req = self.commit()
        with self.assertRaisesRegex(ValueError, 'eight modules'):
            plan(self.root, req, lean=LEAN)
        self.put('problems/a/Target.lean', 'import Link\n')
        (self.root / 'problems/a/Link.lean').symlink_to('M0.lean')
        req = self.commit()
        with self.assertRaisesRegex(ValueError, 'unsupported'):
            plan(self.root, req, lean=LEAN)


if __name__ == '__main__':
    unittest.main()
