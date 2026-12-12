#!/usr/bin/env python3
"""Cubic-only terminal proof for the 522 A77 double-row orbits.
No quartic77.cpp, Joint32.cpp, or global subset-sum search. No timed-out run is used.
All exclusions have completed exact computations. Residual choices are fixed for replay.
"""
from pathlib import Path
import hashlib, os, subprocess, tempfile

src = Path(__file__).resolve().parent
old = src.parent / 'double-radical77'
out = Path(os.environ.get('SNIPER_REPLAY_OUT', tempfile.mkdtemp(prefix='factor-raw32-'))).resolve()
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
                      (src, ('Factor32', 'ClosureIter32', 'Swap32'))):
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
first = run([out/'Factor32',direct,raw,0,522,8], 'raw-first')
lines = first.read_text().splitlines(); assert len(lines)==522
R1 = {int(l.split()[0]) for l in lines if 'SKIP' in l}
assert len(R1)==90 and all(l.split()[-1]=='0' for l in lines if 'SKIP' not in l)
assert 'CASES 432 SURVIVORS 0 TOTAL 30408 1248006 9220 16504 314919 104 10 0' in first.with_suffix('.log').read_text()
R2 = {1,8,9,15,31,34,77,80,81,82,83,84,85,86,122,131,133,137,141,165,169,185,198,210,310,312}
R3 = {9,15,31,77,81,82,83,84,85,86,131,133}
R4 = {31,77,81,82,83,84,85,86,131}
R5 = {31,77,81,131}
assert R5 < R4 < R3 < R2 < R1


def narrow(direct,domain,R,name,digest,ddigest=None):
    ids=out/(name+'-ids.txt'); ids.write_text(''.join(f'{i}\n' for i in sorted(R)))
    p=out/(name+'.txt'); d=out/(name+'-direct.txt')
    run([out/'ClosureIter32',direct,domain,p,ids,d],name+'-closure')
    check(p,522,digest)
    if ddigest: check(d,522,ddigest)
    return p,d,ids


def exclude(domain,ids,name):
    count=0
    for i in sorted(ids):
        p=run([out/'Factor32',direct,domain,i,i+1],f'{name}-{i}')
        a=p.read_text().split()
        assert int(a[0])==i and 'SKIP' not in a and a[-1]=='0' and a[-2]=='0', (i,a)
        count+=1
    print(name, 'excluded',count,flush=True)


p,_,_=narrow(direct,raw,R1,'raw-closed1','030129b601dc0078f51c8a29dabb6f4435d816ef917699a4bc2163e77a9b09ec')
exclude(p,R1-R2,'second')
p,_,_=narrow(direct,p,R2,'raw-closed2','c64d7fdf5f52c99be2641c814b84068385b0cfb20d7c77d936accdb05fe4b49f')
exclude(p,R2-R3,'third')
p,_,_=narrow(direct,p,R3,'raw-closed3','eb4b0f98b7e116f586c8303daec924235e551155f8365bfe147462114682470e')
exclude(p,R3-R4,'fourth')
p,d,ids=narrow(direct,p,R4,'raw-closed4','7434944d90bc463070ee2f3fb40463a819bef538c9f50f9900cbac553c65476d','a3d407d42f9605920e40289384d03124e54c05606005b2a410bbb1a16cc006b1')
swap=out/'swap1.txt'; sd=out/'swap1-direct.txt'
run([out/'Swap32',d,p,swap,ids,sd],'swap')
check(swap,522,'66f73ffcc21852d423860925dd4949fccad36aa231f795abc22df7f3b274d200')
check(sd,522,'a5441d29866331b92ea73780b21db6a9fe8bc351ab477fbaf17ddbb8c3ccb7b3')
exclude(swap,R4-R5,'fifth')
p,_,_=narrow(sd,swap,R5,'swap-closed','6fed61bcafc9025fa84c96eb3530368963495af854afcd4a554fd3cf466b4270','ace6cfd64fe334509a647501cea9b69baf6a11a554ea490f75640428b44c9017')
exclude(p,R5,'sixth')
print('PASS: 432+64+14+3+5+4=522; no quartic interpolation or global subset-sum search.',flush=True)
print('Outputs:',out)
