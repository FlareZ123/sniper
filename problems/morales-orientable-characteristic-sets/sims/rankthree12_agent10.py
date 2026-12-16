#!/usr/bin/env python3
"""Independent exact certificate; no search, symbolic solver, or external dependencies."""
from itertools import combinations, product

P = [(0,0,1),(0,1,0),(0,1,5),(1,0,0),(1,0,1),(1,0,4),
     (1,0,5),(1,1,0),(1,1,1),(1,2,2),(1,2,4),(1,4,3)]
S = '0++++++++++++++++++000++---00++---0++---++---0------0+++++++++++---0-+----+0+--++++0++++---+--+----+-----+------+-0++0+++0-+0+-+0++++--+00++---0++---++----+--0--++00++---++----+--+--++---+++-+++++++0--+0++-0++----++-++-+'
NONBASES = set('ABC ADE ADF ADG AEF AEG AFG AHI AJK BDH BEI BFK CEL CFI CGH CGK CHK DEF DEG DFG DIJ DKL EFG FJL GHK GIL'.split())

def mul(a,b):
    z=0
    while b:
        if b&1: z ^= a
        b >>= 1
        a <<= 1
        if a&8: a ^= 11  # X^3+X+1
    return z

def det(a,b,c):
    return (mul(a[0],mul(b[1],c[2])^mul(b[2],c[1]))
            ^mul(a[1],mul(b[0],c[2])^mul(b[2],c[0]))
            ^mul(a[2],mul(b[0],c[1])^mul(b[1],c[0])))

assert len(set(P))==12 and all(next(x for x in p if x)==1 for p in P)
T=list(combinations(range(12),3)); assert len(S)==len(T)==220
chi0={t:{'+':1,'-':-1,'0':0}[v] for t,v in zip(T,S)}
assert set(''.join(chr(65+i) for i in t) for t in T if det(*(P[i] for i in t))==0)==NONBASES
assert all((chi0[t]==0)==(det(*(P[i] for i in t))==0) for t in T)
assert chi0[(0,1,3)]!=0

def chi(a,b,c):
    t=(a,b,c)
    if len(set(t))<3: return 0
    return chi0[tuple(sorted(t))]*(-1)**sum(x>y for x,y in combinations(t,2))

C={t:chi(*t) for t in product(range(12),repeat=3)}
for a,b,c in C:
    assert C[a,b,c]==-C[b,a,c]==-C[a,c,b]
    assert (C[a,b,c]==0)==(det(P[a],P[b],P[c])==0)
checks=0
for a,b,c,d,e in product(range(12),repeat=5):
    q={C[a,b,c]*C[a,d,e],-C[a,b,d]*C[a,c,e],C[a,b,e]*C[a,c,d]}-{0}
    assert q in (set(),{-1,1}), (a,b,c,d,e,q)
    checks+=1
print(f'PASS: {len(T)-len(NONBASES)} bases, {len(NONBASES)} nonbases, {len(C)} ordered support checks, {checks} GP relations')
