"""Exact h=6 counterexample certificate. Python 3 standard library only.
Run next to nearhalf-h6-support-agent48.b64; no floating-point or LP solver.
Support consists of labels (t0,...,t5) and stars (center,n1,n2,n3).
Recover a positive integer incidence balance by sparse rational nullspace.
"""
from base64 import b64decode
from collections import Counter, defaultdict
from fractions import Fraction
from heapq import heappop, heappush, heapify
from math import gcd, lcm
from pathlib import Path
import json, zlib, hashlib

raw = b64decode(Path(__file__).with_name('nearhalf-h6-support-agent48.b64').read_bytes())
D = json.loads(zlib.decompress(raw))
L, S = D['labels'], D['stars']
assert len(L) == 336 and len(S) == 1051
assert len(set(map(tuple,L))) == len(L) and len(set(map(tuple,S))) == len(S)
for a in L:
    assert len(a) == 6 and all(type(x) is int and x >= 0 for x in a)
    assert a[0] in (0,1)

def t6(a):
    return 8 - 2*a[0] + 3*a[2] + 2*a[3] - 2*a[5]

def target(a):
    return (a[1], a[2]+3*a[0], a[3]+2*a[1], a[4]+2*a[2], a[5]+2*a[3], t6(a)+2*a[4])

R0 = defaultdict(dict)
for k,row in enumerate(S):
    assert len(row) == 4 and all(type(i) is int and 0 <= i < len(L) for i in row)
    i,*js = row
    assert tuple(map(sum,zip(*(L[j] for j in js)))) == target(L[i])
    for j in js:
        if i != j:
            r = R0[min(i,j),max(i,j)]
            r[k] = r.get(k,0) + (1 if i < j else -1)

# Sparse fraction-free Gaussian elimination, exact integer row operations.
R = [{i:x for i,x in r.items() if x} for r in R0.values()]
R = [r for r in R if r]
C = [set() for _ in S]
for j,r in enumerate(R):
    for i in r: C[i].add(j)
H = [(len(r),j) for j,r in enumerate(R)]
heapify(H)
piv = []
while H:
    z,j = heappop(H)
    r = R[j]
    if not r or len(r) != z: continue
    i = min(r,key=lambda i:(len(C[i]),abs(r[i])!=1,abs(r[i]),i))
    a = r[i]
    piv.append((i,r.copy()))
    for k in r: C[k].discard(j)
    R[j] = {}
    for k in sorted(C[i]):
        q = R[k]
        b = q[i]
        g = gcd(a,b)
        N = {t:(a//g)*x for t,x in q.items() if t!=i}
        for t,x in r.items():
            if t!=i: N[t] = N.get(t,0)-(b//g)*x
        N = {t:x for t,x in N.items() if x}
        g = gcd(*N.values()) if N else 1
        if g != 1: N = {t:x//g for t,x in N.items()}
        for t in q.keys()-N.keys(): C[t].discard(k)
        for t in N.keys()-q.keys(): C[t].add(k)
        R[k] = N
        if N: heappush(H,(len(N),k))
free = set(range(len(S))) - {i for i,r in piv}
assert len(free)==1 and len(piv)==1050
x = [None]*len(S)
x[free.pop()] = Fraction(1)
for i,r in reversed(piv):
    x[i] = -sum(a*x[j] for j,a in r.items() if j!=i)/r[i]
assert all(v > 0 for v in x)
den = lcm(*(v.denominator for v in x))
w = [int(v*den) for v in x]
g = gcd(*w)
w = [v//g for v in w]

# Verify original integer incidence balances independently of elimination.
bal = Counter()
N = sum(w)
roots = bad = 0
for (i,*js),k in zip(S,w):
    roots += k*L[i][0]
    bad += k*(L[i][0]==1 and L[i][1]>0)
    for j in js: bal[i,j] += k
assert all(bal[j,i] == v for (i,j),v in bal.items())
assert N == 19*roots and bad > 0
assert N == 45031842997191289432604361079499714
assert bad == 1591651007694146980882481817208680
print('PASS: 336 labels, 1051 stars, exact rank 1050, positive integer balance')
print('one-side vertices:',N,'roots:',roots,'adjacent-root centers:',bad)
print('simple cubic bipartite 3-lift order <=',6*N)
print('support SHA256:',hashlib.sha256(zlib.decompress(raw)).hexdigest())
