"""Exact Agent79 scope and its CI trigger regression; no certificate is executed."""
import hashlib
from pathlib import Path
import subprocess
import yaml

ROOT = Path(__file__).resolve().parents[1]
PATH = '.github/workflows/agent79-path-weak-bound.yml'
CI_PATH = '.github/workflows/organizer-agent79-scope-regression.yml'
OLD = b'    branches:\n      - ci/agent50\n'
NEW = b"""    branches:
      - ci/agent79
    paths:
      - '.github/workflows/agent79-path-weak-bound.yml'
      - 'problems/directed-coloring-linear-comparison/sims/PathWeakBound.lean'
      - 'problems/directed-coloring-linear-comparison/sims/check_path_weak_bound.py'
"""

def blob(data):
    return hashlib.sha1(f'blob {len(data)}\\0'.encode() + data).hexdigest()

raw = (ROOT / PATH).read_bytes()
assert blob(raw) == '8788705fdd9800497a8470facf87ffe955d85fdc'
assert raw.count(NEW) == 1
prior = raw.replace(NEW, OLD)
assert blob(prior) == '3b0988de7e3943007ca28c9a003f728b499dd0e6'
# BaseLoader retains the Actions key "on" rather than YAML 1.1 coercing it.
after = yaml.load(raw, Loader=yaml.BaseLoader)
before = yaml.load(prior, Loader=yaml.BaseLoader)
assert set(after['on']) == {'push'}
assert after['on']['push'] == {'branches': ['ci/agent79'], 'paths': [
    PATH,
    'problems/directed-coloring-linear-comparison/sims/PathWeakBound.lean',
    'problems/directed-coloring-linear-comparison/sims/check_path_weak_bound.py',
]}
assert before['on']['push'] == {'branches': ['ci/agent50']}
assert {k: v for k, v in before.items() if k != 'on'} == {
    k: v for k, v in after.items() if k != 'on'
}
for step in after['jobs']['verify']['steps']:
    if 'run' in step:
        subprocess.run(['bash', '--noprofile', '--norc', '-n'],
                       input=step['run'], text=True, check=True)

# Also prove that this regression is registered on its intended reusable branch,
# that the workflow and test are in its path filter, and that sparse checkout
# actually includes every file needed by the test.
ci_raw = (ROOT / CI_PATH).read_bytes()
ci = yaml.load(ci_raw, Loader=yaml.BaseLoader)
assert set(ci['on']) == {'push'}
assert ci['on']['push'] == {
    'branches': ['ci/organizer'],
    'paths': [CI_PATH, 'scripts/test_organizer_agent79_scope.py', PATH],
}
assert ci['permissions'] == {'contents': 'read'}
assert set(ci['jobs']) == {'scope-regression'}
job = ci['jobs']['scope-regression']
assert job['runs-on'] == 'ubuntu-latest'
assert job['timeout-minutes'] == '5'
checkout = next(step for step in job['steps']
                if step.get('uses', '').startswith('actions/checkout@'))
assert checkout['with']['persist-credentials'] == 'false'
assert set(checkout['with']['sparse-checkout'].splitlines()) == {
    '/scripts/test_organizer_agent79_scope.py',
    '/' + PATH,
    '/' + CI_PATH,
}
run_commands = [step['run'] for step in job['steps'] if 'run' in step]
assert run_commands[-1] == 'python3 scripts/test_organizer_agent79_scope.py'
print('PASS: exact old/new blobs, Agent79 dependency filters, unchanged jobs, Bash syntax, and self-scoped CI registration')
