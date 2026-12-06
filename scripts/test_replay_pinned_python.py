import hashlib
import json
import os
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest.mock import patch
from replay_pinned_python import replay


class ReplayTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.base = Path(self.temp.name).resolve()
        self.repo = self.base / 'repo'
        self.repo.mkdir()
        self.git('init', '-q')
        self.git('config', 'user.name', 'test')
        self.git('config', 'user.email', 'test@example.invalid')
        (self.repo / 'sims').mkdir()
        self.put('good.py', 'import os, sys\nfrom pathlib import Path\nassert sys.argv[1:] == ["a b", "$(false)"]\nassert Path.cwd().name == "sims"\nPath(os.environ["SNIPER_REPLAY_OUT"], "certificate.txt").write_text("42")\nprint("ok")\n')
        self.put('fail.py', 'raise SystemExit(7)\n')
        self.put('assertion.py', 'assert False, \"must execute even with inherited optimization\"\n')
        self.put('slow.py', 'import time\ntime.sleep(10)\n')
        self.put('dirty.py', 'from pathlib import Path\nPath("untracked").write_text("oops")\n')
        self.put('data.txt', '42\n')
        (self.repo / 'sims/link.py').symlink_to('good.py')
        self.git('add', '.')
        self.git('commit', '-qm', 'fixture')
        self.rev = self.git('rev-parse', 'HEAD')
        self.out = self.base / 'out'

    def git(self, *args):
        return subprocess.check_output(['git', '-C', str(self.repo), *args], text=True).strip()

    def put(self, name, content):
        (self.repo / 'sims' / name).write_text(content)

    def case(self, name, **kwargs):
        path = 'sims/' + name
        return dict(source=path, blob=self.git('rev-parse', 'HEAD:' + path), **kwargs)

    def run_cases(self, *cases):
        rc = replay(self.repo, self.rev, list(cases), self.out)
        return rc, json.loads((self.out / 'manifest.json').read_text())['cases']

    def test_pass_fail_timeout_and_literal_argv(self):
        good = self.case('good.py', args=['a b', '$(false)'], cwd='source', dependencies={'sims/data.txt': self.git('rev-parse', 'HEAD:sims/data.txt')})
        rc, cases = self.run_cases(good, self.case('fail.py'), self.case('slow.py', timeout=1))
        self.assertEqual(rc, 1)
        self.assertEqual([c['status'] for c in cases], ['pass', 'fail', 'timeout'])
        self.assertEqual(cases[1]['exit_code'], 7)
        self.assertEqual((self.out / 'case-01/certificate.txt').read_text(), '42')
        self.assertEqual(cases[0]['log_sha256'], hashlib.sha256(b'ok\n').hexdigest())

    def test_inherited_optimization_cannot_disable_assertions(self):
        with patch.dict(os.environ, {"PYTHONOPTIMIZE": "2"}):
            rc, cases = self.run_cases(self.case('assertion.py'))
        self.assertEqual(rc, 1)
        self.assertEqual(cases[0]['status'], 'fail')
        self.assertIn("AssertionError", (self.out / "case-01/output.log").read_text())

    def test_preflight_bad_pin_and_symlink(self):
        for bad in [dict(self.case('fail.py'), blob='0'*40), self.case('link.py'), self.case('fail.py', dependencies={'sims/data.txt': '0'*40})]:
            with self.assertRaises(ValueError):
                self.run_cases(self.case('good.py'), bad)
            self.assertFalse(self.out.exists())

    def test_dirty_case_stops_following_cases(self):
        rc, cases = self.run_cases(self.case('dirty.py'), self.case('fail.py'))
        self.assertEqual(rc, 1)
        self.assertEqual([c['status'] for c in cases], ['dirty-checkout', 'not-run'])

    def test_dirty_checkout_rejected(self):
        self.put('extra.txt', 'untracked')
        with self.assertRaises(ValueError):
            self.run_cases(self.case('fail.py'))

    def test_wrong_revision_and_output_in_checkout_rejected(self):
        with self.assertRaises(ValueError):
            replay(self.repo, '0'*40, [self.case('fail.py')], self.out)
        with self.assertRaises(ValueError):
            replay(self.repo, self.rev, [self.case('fail.py')], self.repo / 'out')


if __name__ == '__main__':
    unittest.main()
