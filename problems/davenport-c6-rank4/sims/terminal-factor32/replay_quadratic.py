#!/usr/bin/env python3
"""Uniform quadratic-relaxation terminal certificate for all 522 double-row orbits.
One shared-factor pass, one formal-factor pass, one replacement closure, one final pass.
No root realizability, target enumeration, forbidden-subsum pruning or global subset-sum search.
"""
from pathlib import Path
import hashlib, os, subprocess, tempfile

src = Path(__file__).resolve().parent
old = src.parent / 'double-radical77'
out = Path(os.environ.get('SNIPER_REPLAY_OUT', tempfile.mkdtemp(prefix='quadratic32-'))).resolve()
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


for folder, names in ((old, ('radical77', 'two77', 'pair77')),
                      (src, ('Quadratic32', 'ClosureIter32', 'Swap32'))):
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

# Generate raw D_g+D_g with zero removed, NOT pair77's pruned alphabet.
V = [tuple(i//5**j % 5 for j in range(4)) for i in range(625)]
enc = lambda v: sum((t % 5)*5**j for j,t in enumerate(v))
add = [[enc(tuple(a+b for a,b in zip(u,v))) for v in V] for u in V]
neg = [enc(tuple(-a for a in v)) for v in V]
raw = out/'raw.txt'
with raw.open('w') as f:
    for i,line in enumerate(direct.read_text().splitlines()):
        x = line.split(); assert x[0] == 'Y'; x = list(map(int,x[1:]))
        y = x[:12]; pos = 12; D = {}
        for g in range(12):
            n = x[pos]; d = x[pos+1:pos+n+1]; pos += n+1
            for u in d:
                for v in d:
                    w = add[u][v]
                    if w: D[w] = D.get(w,0) | 1<<g
        assert pos == len(x)
        sums = [0]*4096; xor = [0]*4096
        for m in range(1,4096):
            b = m & -m; j = b.bit_length()-1
            sums[m] = add[sums[m^b]][y[j]]; xor[m] = xor[m^b] ^ (j+4)
        S = neg[sums[-1]]
        # F is unused metadata, retained solely for matching the common format.
        F = sorted({neg[sums[m]] for m in range(1,4095) if not xor[m]})
        print(i,S,len(F),*F,len(D),*(w for a,b in sorted(D.items()) for w in (a,b)),file=f)
check(raw,522,'947801545c440afc8547faffad2e432afdb12f8dd6fbfdc87158f3d4fb00cb1f')

allids=out/'all-ids.txt'
allids.write_text(''.join(f'{i}\n' for i in range(522)))
swap=out/'swap-all.txt'; sd=out/'swap-all-direct.txt'
run([out/'Swap32',direct,raw,swap,allids,sd],'swap-all-log')
check(swap,522,'6b4bc12a0b0db9180ff3b8e302d79e983ec0de05a1a0d87d996d8989dd7e8600')
check(sd,522,'1279c223125b1c612afc226982440fe97186633d044d7d60b117e56eb2a1a784')
import re
cases=re.findall(r'CASE (\d+) (\d+) -> (\d+) splits (\d+) pass (\d+) basefail (\d+)',(out/'swap-all-log.log').read_text())
assert len(cases)==522 and [int(c[0]) for c in cases]==list(range(522))
assert max(int(c[2]) for c in cases)==50
assert [sum(int(c[k]) for c in cases) for k in (3,4,5)]==[594346,86053,0]
print('PASS: all 522 common-factor filters; maximum alphabet 50.',flush=True)

# Arbitrary symmetric coefficients, except e_r=0 when r exceeds count.
from concurrent.futures import ThreadPoolExecutor
ranges=[(0,25),(25,75),(75,125),(125,175),(175,225),(225,275),
        (275,325),(325,375),(375,425),(425,475),(475,522)]
def batch(ab):
    a,b=ab
    return run([out/'Quadratic32',sd,swap,a,b,6],f'quad-all-{a}')
with ThreadPoolExecutor(max_workers=max(1,min(4,int(os.environ.get('SNIPER_JOBS','3'))))) as pool:
    pieces=list(pool.map(batch,ranges))
first=out/'quad-all.txt'
first.write_bytes(b''.join(p.read_bytes() for p in pieces))
check(first,522,'544cb56e58b6c3d718f1fd80b90a7da1cbbc68416b2ca383c189f0beff4e1c05')
lines=[l.split() for l in first.read_text().splitlines()]
assert [int(a[0]) for a in lines]==list(range(522))
R={int(a[0]) for a in lines if a[1]=='SKIP'}
assert R=={1,9,15,31,77,81,131}
solved=[a for a in lines if a[1]!='SKIP']
assert len(solved)==515 and all(len(a)==14 and a[-3:]==['0','0','0'] for a in solved)
assert [sum(int(a[j]) for a in solved) for j in range(5,13)]==[30710,1087649,8981,5091625,2876325,331016,0,0]
print('PASS: 515 terminal exclusions by the linear relaxation; 7 retained solely by the group cutoff.',flush=True)

ids=out/'quad-final-ids.txt'
ids.write_text(''.join(f'{i}\n' for i in sorted(R)))
domain=out/'quad-final.txt'; endpoints=out/'quad-final-direct.txt'
run([out/'ClosureIter32',sd,swap,domain,ids,endpoints],'quad-final-closure')
check(domain,522,'0503d0c25fa225381741f0cce225d51dc6ef2efc2a1617ef2ff6f4888e582bb5')
check(endpoints,522,'d518010f82f36fb160c31e701e6cf5409c8a9275e152f8fa9ea1a1349349f692')
os.environ['SNIPER_WITNESSES']='1'
last=run([out/'Quadratic32',endpoints,domain,0,522,6,ids],'quad-final-results')
check(last,7,'e5eaed55130bfc3f9efe0b9b210ef3a4f3216dcc961cf71f75718ed28d9c095a')
lines=[l.split() for l in last.read_text().splitlines()]
assert [int(a[0]) for a in lines]==sorted(R)
assert all(len(a)==14 and a[-2:]==['0','0'] for a in lines)
assert [int(a[1]) for a in lines]==[8,10,10,26,26,26,26]
assert [sum(int(a[j]) for a in lines) for j in range(5,13)]==[323,9186,69,43125,97125,368895,65,0]
witnesses=out/'quadratic-witnesses.txt'
witnesses.write_text(''.join(l+'\n' for l in (out/'quad-final-results.log').read_text().splitlines() if l.startswith('WITNESS ')))
check(witnesses,65,'f22edf9089dab3039aed4b60b266e09cbc0370e401b0b8c219d40b5a61105b60')
assert witnesses.read_bytes()==(src/'quadratic-witnesses.txt').read_bytes()
print('PASS: 515+7=522; all 65 linear-compatible second-coefficient assignments excluded.',flush=True)
if os.environ.get('SNIPER_SKIP_LEAN')!='1':
    subprocess.run(['python3',str(src/'replay_witness_lean.py'),str(witnesses),str(out/'lean')],check=True)
else:
    print('Lean replay explicitly skipped (SNIPER_SKIP_LEAN=1); only compiled enumeration checked.')
print('Outputs:',out)
