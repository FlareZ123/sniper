"""Exact scope-only regression; no mathematical certificate is executed."""
import hashlib
from pathlib import Path
import subprocess
import yaml

ROOT = Path(__file__).resolve().parents[1]
PATH = '.github/workflows/agent79-path-weak-bound.yml'
OLD = b'    branches:\n      - ci/agent50\n'
NEW = b"""    branches:
      - ci/agent79
    paths:
      - '.github/workflows/agent79-path-weak-bound.yml'
      - 'problems/directed-coloring-linear-comparison/sims/PathWeakBound.lean'
      - 'problems/directed-coloring-linear-comparison/sims/check_path_weak_bound.py'
"""

def blob(data):
    return hashlib.sha1(f'blob {len(data)}\0'.encode() + data).hexdigest()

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
assert {k:v for k,v in before.items() if k != 'on'} == {
    k:v for k,v in after.items() if k != 'on'}
for step in after['jobs']['verify']['steps']:
    if 'run' in step:
        subprocess.run(['bash', '--noprofile', '--norc', '-n'],
                       input=step['run'], text=True, check=True)
print('PASS: exact old/new blobs, literal branch and dependency filters, unchanged jobs, Bash syntax')
