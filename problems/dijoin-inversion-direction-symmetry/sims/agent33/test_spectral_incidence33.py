#!/usr/bin/env python3
"""Literal map pullbacks over F2 and exact correction multiplicity."""
from collections import Counter
from spectral_incidence33 import representations,types,order,pullback_upper_from_combined
from test_spectral_rankone33 import rank

def test_maps():
    maps=classes=0
    for n in range(1,5):
        for j in range(5):
            for t in types(j):
                C=tuple(1<<i for i in range(j)) if t else tuple(1<<(i^1) for i in range(j))
                counts=Counter()
                for z in range(1<<(n*j)):
                    Q=tuple((z>>(i*j))&((1<<j)-1) for i in range(n))
                    CQ=tuple(sum(((r&q).bit_count()%2)<<i for i,r in enumerate(C)) for q in Q)
                    B=tuple(sum(((q&v).bit_count()%2)<<k for k,v in enumerate(CQ)) for q in Q)
                    counts[B]+=1;maps+=1
                for bits in range(1<<(n*(n+1)//2)):
                    B=[0]*n
                    for i in range(n):
                        for k in range(i,n):
                            v=bits&1;bits>>=1;B[i]|=v<<k;B[k]|=v<<i
                    r=rank(B);s=int(any((v>>i)&1 for i,v in enumerate(B)))
                    assert counts[tuple(B)]==representations(n,r,s,j,t),(n,j,t,B)
                    classes+=1
    print('literal pullback maps/forms:',maps,classes,flush=True)

def test_inverse():
    for j in range(1,10):
        for B in range(1000):
            U=pullback_upper_from_combined(j,B)
            def f(u):return sum(u//order(j,t) for t in types(j))
            assert f(U)<=B<f(U+1)
    print('inverse floor bounds: 9000',flush=True)

if __name__=='__main__':test_maps();test_inverse()
