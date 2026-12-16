#!/usr/bin/env python3
"""Exact nine-element certificate for Morales Q5.1; standard library only."""
from itertools import combinations, permutations, product
P=[(1,1,0,1),(1,0,0,0),(0,1,0,0),(0,0,1,0),(0,1,1,1),
   (1,3,6,0),(1,0,3,2),(1,3,0,2),(0,0,0,1)]
S='++++000+-+++-++-++++0+-+---0--+----0-+--+------++++--0--+0+------+----0-+--+---0--0-++-++--+-+0-++0-++++--+--+++++--+--0+++-0+'
NONBASES=set('ABCH ABCI ABDE ABHI ACEG ACHI AFGI BCDF BCHI BDGI BEFH CDEI CDGH DFHI EGHI'.split())

def mul(a,b):
    z=0
    while b:
        if b&1: z ^= a
        b >>= 1
        a <<= 1
        if a&8: a ^= 11
    return z

def det(*cols):
    z=0
    for p in permutations(range(4)):
        a=1
        for i,j in enumerate(p): a=mul(a,cols[i][j])
        z ^= a
    return z

assert len(set(P))==9 and all(next(x for x in p if x)==1 for p in P)
T=list(combinations(range(9),4)); assert len(S)==len(T)==126
C0={t:{'+':1,'-':-1,'0':0}[v] for t,v in zip(T,S)}
assert set(''.join(chr(65+i) for i in t) for t in T if det(*(P[i] for i in t))==0)==NONBASES
assert all((C0[t]==0)==(det(*(P[i] for i in t))==0) for t in T)
assert C0[(1,2,3,8)]!=0

def chi(t):
    if len(set(t))<4:return 0
    return C0[tuple(sorted(t))]*(-1)**sum(a>b for a,b in combinations(t,2))

C={t:chi(t) for t in product(range(9),repeat=4)}
for t,v in C.items():
    for i in range(3):
        s=list(t);s[i],s[i+1]=s[i+1],s[i]
        assert C[tuple(s)]==-v
    assert (v==0)==(det(*(P[i] for i in t))==0)
checks=0
for x,y,a,b,c,d in product(range(9),repeat=6):
    q={C[x,y,a,b]*C[x,y,c,d],-C[x,y,a,c]*C[x,y,b,d],C[x,y,a,d]*C[x,y,b,c]}-{0}
    assert q in (set(),{-1,1}), (x,y,a,b,c,d,q)
    checks+=1
B=[t for t in T if C0[t]]
rankline=''.join(str(max(sum(bool(m>>i&1) for i in t) for t in B)) for m in range(512))
assert rankline=='01121223122323341223233423333444122323342334343423343444344444441223233423343444233433443444444423343444344444443444444444444444122323332334344423343444344444442334344434444444343444444444444423343444344434443444444444444444344444444444444444444444444444441223233323343444233434443444344423343444344444443444444444444444233434443434444434444444444444443344444444444444444444444444444423333333344444443444444444444444344444443444444444444444444444443444444444444444344444444444444444444444444444444444444444444444'
print(f'PASS: {len(B)} bases, {len(NONBASES)} nonbases, {len(C)} ordered support checks, {checks} GP relations, catalogue M51611')
