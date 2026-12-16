#!/usr/bin/env python3
"""Exact replay of sparse-sign orbit reserves; no external dependencies."""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from math import prod

# (block sizes, input representative, reserve r, [(output representative, orbit mass)])
CASES = [
 ((3,5),(1,1,-1,1,1,-1,-1,-1),F(3,5),[
  ((1,0,0,-1,0,0,0,0),F(32,15)), ((0,0,0,1,-1,0,0,0),F(16,15)),
  ((1,1,-1,-1,0,0,0,0),F(8,3)), ((1,-1,0,1,-1,0,0,0),F(128,15)),
  ((1,0,0,1,-1,-1,0,0),F(128,15)), ((0,0,0,1,1,-1,-1,0),F(8,3)),
  ((1,1,-1,1,-1,-1,0,0),F(16,15)), ((1,-1,0,1,1,-1,-1,0),F(32,15))]),
 ((4,4),(1,1,-1,-1,1,1,-1,-1),F(5,3),[
  ((1,1,-1,-1,0,0,0,0),F(16,3)), ((1,-1,0,0,1,-1,0,0),F(64,3))]),
 ((2,2,2,2),(1,1,1,1,-1,-1,-1,-1),F(13,3),[
  ((1,1,-1,-1,0,0,0,0),F(64,3))]),
 ((2,2,2,2),(1,1,1,-1,1,-1,-1,-1),F(1,3),[
  ((1,-1,0,0,0,0,0,0),F(4,3)), ((1,0,-1,0,0,0,0,0),F(8,3)),
  ((1,1,-1,0,-1,0,0,0),F(8)), ((1,-1,1,0,-1,0,0,0),F(8)),
  ((1,0,1,0,-1,0,-1,0),F(16,3)), ((1,1,1,-1,-1,-1,0,0),F(4,3)),
  ((1,1,1,-1,-1,0,-1,0),F(8,3))]),
 ((2,2,2,2),(1,-1,1,-1,1,-1,1,-1),F(3),[
  ((1,-1,1,-1,0,0,0,0),F(24))]),
 ((2,6),(1,-1,1,1,1,-1,-1,-1),F(3,5),[
  ((0,0,1,-1,0,0,0,0),F(24,5)), ((1,-1,1,-1,0,0,0,0),F(48,5)),
  ((0,0,1,1,-1,-1,0,0),F(48,5)), ((1,-1,1,1,-1,-1,0,0),F(24,5))]),
]

def groupkey(z,blocks,projective=True):
    def key(x):
        out=[]; k=0
        for b in blocks:
            out.append(tuple(sorted(x[k:k+b])));k+=b
        return tuple(sorted(out,key=lambda a:(len(a),a)))
    a=key(z)
    return min(a,key(tuple(-x for x in z))) if projective else a

def directions():
    for k in (2,4,6,8):
        for supp in combinations(range(8),k):
            for T in combinations(supp[1:],k//2-1):
                pos=(supp[0],)+T
                yield tuple(1 if i in pos else -1 if i in supp else 0 for i in range(8))

def monomial(z,a):
    return prod(t**k for t,k in zip(z,a))

def run():
    D=list(directions());V=[z for z in D if all(z)]
    assert len(D)==553 and len(V)==35 and len(set(D))==553
    assert all(sum(z)==0 and sum(x**3 for x in z)==0 for z in D)
    E=[]
    for T in combinations_with_replacement(range(8),6):
        E.append(tuple(T.count(i) for i in range(8)))
    assert len(E)==1716
    pairs=list(combinations(range(8),2)); counts=[]
    for blocks,v,r,cert in CASES:
        G=[z for z in V if groupkey(z,blocks)==groupkey(v,blocks)]
        O=[([z for z in D if groupkey(z,blocks)==groupkey(u,blocks)],b) for u,b in cert]
        assert G and all(o and b>0 for o,b in O)
        n=len(G);N={ij:sum(z[ij[0]]*z[ij[1]] for z in G) for ij in pairs}
        # One representative of every ambient monomial orbit suffices by invariance.
        rows={}
        for a in E:rows.setdefault(groupkey(a,blocks,False),a)
        for a in rows.values():
            m=[monomial(z,a) for z in G];M=sum(m)
            d=sum(k*(k-1) for k in a)
            cross=sum(2*a[i]*a[j]*N[i,j]*sum(t*z[i]*z[j] for t,z in zip(m,G)) for i,j in pairs if a[i] and a[j])
            target=F(n*d*M+cross,2*n*n)-r*F(M,n)
            actual=sum(b*F(sum(monomial(z,a) for z in o),len(o)) for o,b in O)
            assert actual==target,(blocks,n,a,actual,target)
        counts.append(len(rows));print(blocks,n,'reserve',r,'cost',16/(1+r),'rows',len(rows))
    assert counts==[56,31,32,32,32,47]
    assert 5+10+1==16 and 3+12<=16 and 3+4<=16 and 12+4==16
    print('PASS:',sum(counts),'exact invariant monomial equations covering 1716 ambient monomials per case.')

if __name__=='__main__':run()
