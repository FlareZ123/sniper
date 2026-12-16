"""Exact certificate checker and explicit all-dimensions constructor.
Run: python3 verify-universal-dominating33.py [max-base-dimension].
The adjacent JSON file is the complete finite witness.
"""
from itertools import product
from pathlib import Path
import json
import sys

D = json.loads(Path(__file__).with_name('universal-dominating-data33.json').read_text())
R, T = tuple(D['roots']), tuple(D['tips'])
assert R == (2,4) and T == (264,291,294,303,312)
pre = {(f,r): w for f,r,w in D['prefixes']}
post = {(f,t): w for f,t,w in D['suffixes']}
small = {n:(a,w) for n,a,w in D['small']}
assert set(pre) == set(product(range(2), R))
assert set(post) == set(product(range(2), T))
assert set(small) == set(range(2, 11))


def decode(n, start, word):
    p = [start]
    for c in word:
        j = int(c)
        assert 0 <= j < n
        p.append(p[-1] ^ (1 << j))
    return p


def verify(n, p, cyclic):
    S = set(p)
    assert len(S) == len(p) >= (4 if cyclic else 2)
    assert all(0 <= v < (1 << n) for v in S)
    pairs = zip(p, p[1:] + (p[:1] if cyclic else []))
    assert all((u ^ v).bit_count() == 1 for u,v in pairs)
    for i, v in enumerate(p):
        deg = sum((v ^ (1 << j)) in S for j in range(n))
        assert deg == (2 if cyclic or i not in (0, len(p)-1) else 1)
    assert all(v in S or any((v ^ (1 << j)) in S for j in range(n))
               for v in range(1 << n))


P = {}
for f,r,t in product(range(2), R,T):
    p = decode(9,r,pre[f,r] + '8' + post[f,t])
    assert len(p) == 128 and (p[0],p[-1]) == (r,t)
    verify(9,p,False)
    assert set(p).intersection(R+T) == {r,t}
    P[f,r,t] = p
for r,t,s,u in product(R,T,R,T):
    assert set(P[0,r,t]) & set(P[1,s,u]) == ({r,t} & {s,u})
print('PASS: 20 induced dominating 128-vertex Q9 paths; all 100 opposite-family intersections.')
for n in range(2,11):
    p = decode(n,*small[n]); verify(n,p,True)
    print(f'PASS: Q{n} dominating induced cycle of length {len(p)}.')

# Wojciechowski's K_{2,5} labels, with edge (root,tip), zero-based root and one-based tip.
S1 = [0,1,2,5,4,3]
S2 = [0,3,4,1,5,2]
S3 = [0,2,1,3,5,4]
I = [(1,1),(1,3),(1,4),(2,3),(2,4)]


def labels(d,k=1,l=1):
    assert (k,l) in I and d >= 2
    if d == 2:
        return [(0,k),(0,5),(1,5),(1,l)]
    left = [(b,S1[a]) for b,a in labels(d-1,k,3)]
    if (k,l) == (1,1):
        right = [(1-b,S3[a]) for b,a in reversed(labels(d-1,2,4))]
    else:
        right = [(1-b,S2[a]) for b,a in reversed(labels(d-1,S2.index(l),4))]
    return left + right


def lift(d):
    es = labels(d)
    out = []
    for i,(b,a) in enumerate(es):
        g = i ^ (i >> 1)
        p = P[i%2,R[b],T[a-1]]
        # Join at a root after even i (0-based), at a tip after odd i.
        if i%2 == 0:
            p = p[::-1]
        out.extend((g << 9) | v for v in p)
    return out

for d in range(2, int(sys.argv[1]) + 1 if len(sys.argv)>1 else 2):
    out = lift(d); verify(d+9,out,True)
    assert len(out) == 1 << (d+7)
    print(f'PASS: explicit Q{d+9} lift, {len(out)} vertices.')
