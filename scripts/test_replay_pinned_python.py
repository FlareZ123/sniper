from contextlib import redirect_stdout
import hashlib
from io import StringIO
import json
import os
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest.mock import patch
from replay_pinned_python import (FAILURE_TAIL_BYTES, failure_log_tail, replay, show_failure_log,
                                  validate_spec, validate_checkout)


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
        self.put('fail.py', 'print("deliberate failure")\nraise SystemExit(7)\n')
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
        output = StringIO()
        with redirect_stdout(output):
            rc, cases = self.run_cases(good, self.case('fail.py'), self.case('slow.py', timeout=1))
        self.assertIn("case 2 fail (exit=7,", output.getvalue())
        self.assertIn("deliberate failure", output.getvalue())
        self.assertIn("case 3 timeout (exit=None,", output.getvalue())
        self.assertNotIn("case 1 pass (exit=", output.getvalue())
        self.assertEqual(cases[1]['log_sha256'], hashlib.sha256(b'deliberate failure\n').hexdigest())
        self.assertEqual(rc, 1)
        self.assertEqual([c['status'] for c in cases], ['pass', 'fail', 'timeout'])
        self.assertEqual(cases[1]['exit_code'], 7)
        self.assertEqual((self.out / 'case-01/certificate.txt').read_text(), '42')
        self.assertEqual(cases[0]['log_sha256'], hashlib.sha256(b'ok\n').hexdigest())

    def test_failure_tail_is_bounded_and_escaped(self):
        log = self.base / 'output.log'
        raw = b'prefix-discarded\n' + b'a' * 10000 + b'\n::error::not a command\r\x1b[31m\xff\n'
        log.write_bytes(raw)
        self.assertEqual(failure_log_tail(log), (len(raw), raw[-FAILURE_TAIL_BYTES:]))
        output = StringIO()
        with redirect_stdout(output):
            show_failure_log(2, dict(status='fail', exit_code=7, seconds=0.1), log)
        line = output.getvalue()
        self.assertEqual(len(line.splitlines()), 1)
        self.assertIn('case 2 fail (exit=7, 0.1s)', line)
        self.assertIn('::error::not a command', line)
        self.assertNotIn('\x1b', line)
        self.assertNotIn('prefix-discarded', line)
        self.assertEqual(log.read_bytes(), raw)

    def test_empty_and_missing_failure_log(self):
        log = self.base / 'output.log'
        log.touch()
        self.assertEqual(failure_log_tail(log), (0, b''))
        log.unlink()
        output = StringIO()
        with redirect_stdout(output):
            show_failure_log(1, dict(status='timeout', exit_code=None, seconds=1), log)
        self.assertIn('failure log unavailable', output.getvalue())

    def test_inherited_optimization_cannot_disable_assertions(self):
        with patch.dict(os.environ, {"PYTHONOPTIMIZE": "2"}):
            rc, cases = self.run_cases(self.case('assertion.py'))
        self.assertEqual(rc, 1)
        self.assertEqual(cases[0]['status'], 'fail')
        self.assertIn("AssertionError", (self.out / "case-01/output.log").read_text())

    def fake_toolchain(self, *, lean_version=None, cadical_version='2.1.2', split=False):
        bindir = self.base / 'tools'
        bindir.mkdir()
        other = self.base / 'other'
        other.mkdir()
        versions = {
            'lean': lean_version or 'Lean (version 4.36.0-rc2, test, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Release)',
            'cadical': cadical_version,
        }
        for name, version in versions.items():
            tool = (other if split and name == 'cadical' else bindir) / name
            tool.write_text('#!/bin/sh\nprintf "%s\\n" ' + repr(version) + '\n')
            tool.chmod(0o755)
        return str(bindir) + os.pathsep + str(other) + os.pathsep + os.environ.get('PATH', '')

    def test_optional_lean_toolchain_manifest(self):
        with patch.dict(os.environ, {'PATH': self.fake_toolchain()}):
            rc = replay(self.repo, self.rev, [self.case('fail.py')], self.out, with_lean=True)
        self.assertEqual(rc, 1)
        report = json.loads((self.out / 'manifest.json').read_text())
        info = report['available_lean_toolchain']
        self.assertEqual(info['cadical']['version'], '2.1.2')
        self.assertIn('4.36.0-rc2', info['lean']['version'])
        for name in ('lean', 'cadical'):
            self.assertEqual(info[name]['sha256'], hashlib.sha256(Path(info[name]['path']).read_bytes()).hexdigest())
        self.assertEqual(report['cases'][0]['exit_code'], 7)

    def test_wrong_lean_release_rejected_before_execution(self):
        with patch.dict(os.environ, {'PATH': self.fake_toolchain(lean_version='Lean (version 4.35.0, wrong)')}):
            with self.assertRaisesRegex(ValueError, 'Wrong Lean'):
                replay(self.repo, self.rev, [self.case('fail.py')], self.out, with_lean=True)
        self.assertFalse(self.out.exists())

    def test_wrong_cadical_release_rejected_before_execution(self):
        with patch.dict(os.environ, {'PATH': self.fake_toolchain(cadical_version='2.0.0')}):
            with self.assertRaisesRegex(ValueError, 'Wrong bundled CaDiCaL'):
                replay(self.repo, self.rev, [self.case('fail.py')], self.out, with_lean=True)
        self.assertFalse(self.out.exists())

    def test_split_toolchain_rejected_before_execution(self):
        with patch.dict(os.environ, {'PATH': self.fake_toolchain(split=True)}):
            with self.assertRaisesRegex(ValueError, 'same distribution'):
                replay(self.repo, self.rev, [self.case('fail.py')], self.out, with_lean=True)
        self.assertFalse(self.out.exists())

    def test_spec_preflight_reports_exact_case_and_field(self):
        good = self.case('good.py')
        for bad, diagnostic in [
            (self.case('fail.py', dependencies=[]), r'case 2: dependencies must be a JSON object'),
            (self.case('fail.py', timeout=901), r'case 2: timeout must be an integer'),
            (self.case('fail.py', timeout=True), r'case 2: timeout must be an integer'),
            (self.case('fail.py', dependencies={'sims/data.txt': 'TODO'}), r'case 2: Full blob SHA required: sims/data.txt'),
            (self.case('fail.py', args='--flag'), r'case 2: args must be an array'),
            (self.case('fail.py', typo=1), r'case 2: unknown case keys: typo'),
            (dict(good, source='../good.py'), r'case 2: Noncanonical path'),
            (dict(good, source='scripts/controller.py'), r'case 2: Not a supported research'),
        ]:
            with self.subTest(bad=bad), self.assertRaisesRegex(ValueError, diagnostic):
                validate_spec(self.rev, [good, bad])
        with self.assertRaisesRegex(ValueError, 'Total timeout'):
            validate_spec(self.rev, [dict(good, timeout=900)] * 4)
        self.assertEqual(validate_spec(self.rev, [good])[0]['dependencies'], {})
        self.assertFalse(self.out.exists())

    def test_pin_preflight_checks_exact_checkout_without_execution(self):
        # The source would deliberately fail if executed.
        good = self.case('fail.py', dependencies={'sims/data.txt': self.git('rev-parse', 'HEAD:sims/data.txt')})
        cases = validate_spec(self.rev, [good])
        self.assertEqual(validate_checkout(self.repo, self.rev, cases), self.repo)
        self.assertEqual(cases[0]['status'], 'not-run')
        self.assertFalse(self.out.exists())
        wrong = self.case('fail.py', dependencies={'sims/data.txt': '0'*40})
        with self.assertRaisesRegex(ValueError, 'case 2: Wrong or nonregular tracked blob: sims/data.txt'):
            validate_checkout(self.repo, self.rev, validate_spec(self.rev, [good, wrong]))

    def test_cli_preflight_without_checkout(self):
        spec = self.base / 'cases.json'
        spec.write_text(json.dumps([self.case('fail.py')]))
        script = Path(__file__).with_name('replay_pinned_python.py')
        cmd = [os.sys.executable, '-B', str(script), '--revision', self.rev, '--spec', str(spec)]
        spec_check = subprocess.run(cmd + ['--spec-only'], capture_output=True, text=True)
        self.assertEqual(spec_check.returncode, 0, spec_check.stderr)
        self.assertIn('no execution', spec_check.stdout)
        pin_check = subprocess.run(cmd + ['--pins-only', '--repo', str(self.repo)], capture_output=True, text=True)
        self.assertEqual(pin_check.returncode, 0, pin_check.stderr)
        spec.write_text(json.dumps([self.case('fail.py', dependencies=[])]))
        bad = subprocess.run(cmd + ['--spec-only'], capture_output=True, text=True)
        self.assertEqual(bad.returncode, 2)
        self.assertIn('case 1: dependencies must be a JSON object', bad.stderr)
        self.assertFalse(self.out.exists())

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
