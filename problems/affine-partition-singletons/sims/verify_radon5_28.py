#!/usr/bin/env python3
"""Read k5full.out and all q5 output files, exhaust exact Radon profiles."""
from pathlib import Path
from itertools import combinations_with_replacement, product
from collections import defaultdict, Counter
from math import prod
import sys
Q=17; K=5; M=17+K
def es(r):
    e=[1]+[0]*K
    for a in r:
        for j in range(K,0,-1):e[j]=(e[j]+a*e[j-1])%Q
    return tuple(e[2:])
def encode(e):
    z=0
    for v in e:z=z*Q+v
    return z
def decode(z):
    e=[]
    for i in range(K-1):e.append(z%Q);z//=Q
    return tuple(e[::-1])
opts=defaultdict(set)
for r in combinations_with_replacement(range(Q),K):
    if sum(r)%Q:continue
    p=[1]*Q
    for x in r:p[x]+=1
    opts[encode(es(r))].add(tuple(p))
for l in Path('k5full.out').read_text().splitlines():
    if not l.startswith('R '):continue
    z,*p=map(int,l.split()[1:]);e=decode(z)
    assert sum(p)==M and sum(i*v for i,v in enumerate(p))%Q==0
    for a in range(1,Q):
        ep=tuple(v*pow(a,j+2,Q)%Q for j,v in enumerate(e))
        p2=tuple(p[i*pow(a,-1,Q)%Q] for i in range(Q))
        opts[encode(ep)].add(p2)
assert len(opts)==12133
print('codes',len(opts),'profile multiplicities',Counter(map(len,opts.values())))
D=[tuple((x+m*y)%Q for m in range(Q))+(y,) for x in range(Q) for y in range(Q)]
leaves=bad=N=0
for file in sys.argv[1:]:
    for l in Path(file).read_text().splitlines():
        if not l.startswith('NONSPLIT '):continue
        a=list(map(int,l.split()[5:]));assert len(a)==18
        domains=[sorted(opts[z]) for z in a];N+=1
        count=prod(map(len,domains));leaves+=count;valid=0
        for ps in product(*domains):
            if sum(sum(x*x for x in p) for p in ps)!=M*M+Q*M:continue
            if any(sum(p[t] for p,t in zip(ps,d)) not in (M,M+Q) for d in D):continue
            valid+=1
        print('tensor',N,'profile tuples',count,'valid',valid)
        bad+=valid
assert (N,leaves,bad)==(16,64,0),(N,leaves,bad)
print('PASS: tensors',N,'profile tuples',leaves,'actual sets',bad)
