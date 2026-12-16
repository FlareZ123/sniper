#!/usr/bin/env python3
"""Independent two-/three-double proof. GNU C++17; exact, assertions enabled."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import hashlib, os, re, subprocess, tempfile

src = Path(__file__).resolve().parent
out = Path(os.environ.get('SNIPER_REPLAY_OUT', tempfile.mkdtemp(prefix='double-radical77-'))).resolve()
out.mkdir(parents=True, exist_ok=True)
Path('/tmp/a77').mkdir(exist_ok=True)  # auxiliary pair77 diagnostic only

def run(args, name):
    p = out / (name + '.txt')
    with p.open('wb') as stdout, (out / (name + '.log')).open('wb') as stderr:
        subprocess.run([str(x) for x in args], stdout=stdout, stderr=stderr, check=True)
    return p

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def check(p, n, digest):
    assert len(p.read_text().splitlines()) == n, p
    assert sha(p) == digest, p

for name in ('radical77', 'two77', 'pair77', 'quartic77', 'blocked77'):
    subprocess.run(['g++', '-O3', '-std=c++17', str(src / (name + '.cpp')), '-o', str(out / name)], check=True)
three = run([out/'radical77'], 'three-labels77')
r3 = run([out/'two77', 3], 'two-r3-labels77')
r4 = run([out/'two77', 4], 'two-r4-labels77')
check(three, 31, '5b62d0ade820c9724e135e4b345007521b245defd79297d7d641c02597086b57')
check(r3, 134, '9c89e90c6f9673cd87bfe2987b404830cc93e6afe44bc962ad307d10cb2e4947')
check(r4, 357, '8eec2734883e8ca73215d202a1ec1b84de710e426d9ff398af20e57ffa7b2233')
print('independent labels: 31 + 134 + 357', flush=True)
direct = run([out/'pair77', three, r3, r4], 'direct-domains77')
check(direct, 522, '197f9d4c1759ead7d4d38911db457237c6264312a2979c0e9f94b7adb8d1ff95')
combined = out/'combined77.txt'
run([out/'quartic77', direct, combined], 'quartic')
check(combined, 522, '9862e66051158da8639f1267cfbcc87b12f59d382ae110a07c1923eea8eae157')
assert 'old 783,1590;3678,7269;10148,20296; new 770,3675,10148,' in (out/'quartic.log').read_text()
print('independent deletion and combined domains: exact hashes match', flush=True)
intervals = [(0,31),(31,129),(129,227),(227,325),(325,423),(423,522)]
def solve(bounds):
    lo, hi = bounds
    p = run([out/'blocked77', combined, lo, hi], f'blocked-{lo}-{hi}')
    lines = p.read_text().splitlines()
    assert len(lines) == hi-lo
    for i, line in enumerate(lines, lo):
        assert line.startswith(f'case {i} depth12 0 '), line
    match = re.search(r'prunes (\d+) visits ([\d ]+)', p.with_suffix('.log').read_text())
    assert match
    return int(match[1]), list(map(int, match[2].split()))
with ThreadPoolExecutor(max_workers=min(5, os.cpu_count() or 1)) as ex:
    rows = list(ex.map(solve, intervals))
visits = [sum(row[1][i] for row in rows) for i in range(14)]
prunes = sum(row[0] for row in rows)
assert visits == [522,13047,181872,1762245,12317750,59642263,176824051,275880231,251243372,172004037,86239556,30547793,0,0]
assert prunes == 698952581
print('PASS: 522 cases, zero safe 12-pair prefixes; visits', visits, 'line-capacity prunes', prunes)
print('outputs:', out)
