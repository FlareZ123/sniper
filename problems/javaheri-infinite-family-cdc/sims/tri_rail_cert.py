#!/usr/bin/env python3
"""Exact cone certificate for two hub-sharing triangles (ac and bd)."""
from wheel_exact import det,bits,dot,MASKS
from itertools import combinations
from collections import Counter
from functools import lru_cache,reduce
from math import gcd

# p_a,p_b,p_c,p_d,q_ab,q_ac,q_bd,q_cd,death
V=tuple(tuple(b+[b[0]*b[1],b[0]*b[2],b[1]*b[3],b[2]*b[3],(b[0]^b[1])*(1-(b[2]^b[3]))]) for m in MASKS for b in [bits(m)])

@lru_cache(None)
def best(w):
    if not any(w):return (0,())
    j=min((j for j in range(len(w)) if w[j]),key=lambda j:sum(row[j] and all(x<=y for x,y in zip(row[:-1],w)) for row in V))
    opt=None
    for m,row in zip(MASKS,V):
        if row[j] and all(x<=y for x,y in zip(row[:-1],w)):
            r=best(tuple(y-x for x,y in zip(row[:-1],w)))
            if r is not None:
                c=(r[0]+row[-1],(m,)+r[1])
                if opt is None or c[0]>opt[0]:opt=c
    return opt

def certificate():
    # all 9-column bases, and their only possible fractional residuals
    bases=Counter();holes={}
    for supp in combinations(MASKS,9):
        d=abs(det([V[m-1] for m in supp]));bases[d]+=1
        assert d in (0,1,2)
        if d==2:
            enc={m:sum((v%2)<<j for j,v in enumerate(V[m-1])) for m in supp}
            bad=[]
            for k in range(1,10):
                for b in combinations(supp,k):
                    parity=0
                    for m in b:parity ^= enc[m]
                    if not parity:bad.append(b)
            assert len(bad)==1
            w=tuple(sum(V[m-1][j] for m in bad[0])//2 for j in range(9))
            r=best(w[:-1]);assert r is not None and r[0]>=w[-1]
            holes[w]=r
    assert bases=={0:2475,1:2520,2:10} and len(holes)==10
    print('bases',dict(bases),'residuals',len(holes))
    for w,r in sorted(holes.items()):print(w,r)

    # Enumerate cone facets exactly. Each nonzero normal of a facet has 8
    # linearly independent zero rays, and their signed cofactors give it.
    F=set()
    for supp in combinations(MASKS,8):
        M=[V[m-1] for m in supp]
        f=[(-1)**j*det([list(r[:j])+list(r[j+1:]) for r in M]) for j in range(9)]
        if not any(f):continue
        vals=[dot(f,v) for v in V]
        if max(vals)<=0:f=[-x for x in f];vals=[-x for x in vals]
        if min(vals)<0:continue
        g=reduce(gcd,f);F.add(tuple(x//g for x in f))
    assert len(F)==18 and Counter(f[-1] for f in F)=={0:12,1:4,-1:2}
    U={f for f in F if f[-1]==-1};L={f for f in F if f[-1]==1}
    assert U=={(1,1,0,0,-2,0,0,0,-1),(1,1,0,0,-1,-1,-1,1,-1)}
    assert L=={(-1,-1,1,1,2,0,0,-2,1),(-1,0,0,1,1,1,-1,-1,1),(0,-1,1,0,1,-1,1,-1,1),(0,0,0,0,0,0,0,0,1)}
    assert all(f[4]*f[7]==0 for f in F if f[-1]==0)
    print('facets',len(F))
    for f in sorted(F,key=lambda r:(r[-1],r)):print(*f)
    return F

if __name__=='__main__':certificate()
