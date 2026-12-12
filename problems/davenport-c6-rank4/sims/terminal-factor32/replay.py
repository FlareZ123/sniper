#!/usr/bin/env python3
"""A32 alternative terminal proof; reuse A77's frozen census and domain generators.
No blocked77.cpp or global subset-sum search is run. Python 3 and GNU C++17.
"""
from pathlib import Path
import hashlib, os, subprocess, tempfile

src = Path(__file__).resolve().parent
old = src.parent / 'double-radical77'
out = Path(os.environ.get('SNIPER_REPLAY_OUT', tempfile.mkdtemp(prefix='factor32-'))).resolve()
out.mkdir(parents=True, exist_ok=True)
Path('/tmp/a77').mkdir(exist_ok=True)


def run(args, name):
    p = out / (name + '.txt')
    with p.open('wb') as stdout, (out / (name + '.log')).open('wb') as stderr:
        subprocess.run([str(x) for x in args], stdout=stdout, stderr=stderr, check=True)
    return p


def check(p, n, digest):
    assert len(p.read_text().splitlines()) == n, p
    assert hashlib.sha256(p.read_bytes()).hexdigest() == digest, p


for folder, names in ((old, ('radical77', 'two77', 'pair77', 'quartic77')),
                      (src, ('Factor32', 'Joint32', 'Closure32'))):
    for name in names:
        subprocess.run(['g++', '-O3', '-std=c++17', str(folder / (name + '.cpp')),
                        '-o', str(out / name)], check=True)
three = run([out/'radical77'], 'three')
r3 = run([out/'two77', 3], 'two3')
r4 = run([out/'two77', 4], 'two4')
check(three, 31, '5b62d0ade820c9724e135e4b345007521b245defd79297d7d641c02597086b57')
check(r3, 134, '9c89e90c6f9673cd87bfe2987b404830cc93e6afe44bc962ad307d10cb2e4947')
check(r4, 357, '8eec2734883e8ca73215d202a1ec1b84de710e426d9ff398af20e57ffa7b2233')
direct = run([out/'pair77', three, r3, r4], 'direct')
check(direct, 522, '197f9d4c1759ead7d4d38911db457237c6264312a2979c0e9f94b7adb8d1ff95')
combined = out/'combined.txt'
run([out/'quartic77', direct, combined], 'quartic')
check(combined, 522, '9862e66051158da8639f1267cfbcc87b12f59d382ae110a07c1923eea8eae157')
residual = [1, 9, 15, 31, 77, 81, 131]
first = run([out/'Factor32', direct, combined], 'first')
lines = first.read_text().splitlines()
assert len(lines) == 522
assert [int(l.split()[0]) for l in lines if 'SKIP' in l] == residual
assert all(l.split()[-1] == '0' for l in lines if 'SKIP' not in l)
assert 'CASES 515 SURVIVORS 0 TOTAL 30748 1093012 8967 40983 5781755 31191 2 0' in first.with_suffix('.log').read_text()
joint = out/'joint.txt'
run([out/'Joint32', direct, combined, joint], 'joint')
check(joint, 522, '6c8c6b7bab4f670616f52cdb90a98c32d62a7b5fd4b0529143bb79c6f7c03a0a')
closed = out/'closed.txt'
run([out/'Closure32', direct, joint, closed], 'closed')
check(closed, 522, '973abedc602fefc3fe99323b4263d580100adf4980817327fa9b843f64709853')
expected = {
    1: '1 8 1 6 625 28 342 0 0 0 0 0 0 0',
    9: '9 10 101 6 625 41 219 0 0 0 0 0 0 0',
    15: '15 10 105 6 625 38 327 1 625 375 0 0 0 0',
    31: '31 26 530 6 15625 54 2075 17 265625 17238176 33862 28 0 0',
    77: '77 26 530 6 15625 56 2099 18 281250 18876081 34767 59 0 0',
    81: '81 26 226 6 15625 53 2047 15 234375 13650028 19699 231 0 0',
    131: '131 26 230 6 15625 53 2077 18 281250 20748000 46140 42 0 0',
}
for i in residual:
    p = run([out/'Factor32', direct, closed, i, i+1], f'residual-{i}')
    assert p.read_text().strip() == expected[i], i
print('PASS: 515 initial and 7 residual full-span double-row cases; no global subset-sum search.', flush=True)
print('Outputs:', out)
