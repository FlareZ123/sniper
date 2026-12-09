#!/usr/bin/env python3
"""Exact local and arithmetic certificates for tetrahedral NCI freezing.

The global greedy existence argument is analytic. We do NOT enumerate its
308001400000002 lattice vertices or claim to have generated the gadgets.
"""
from itertools import product, combinations, permutations
from fractions import Fraction as F
from math import factorial

E=tuple(combinations(range(4),2))
triangles=tuple(tuple(j for j in range(4) if j!=i) for i in range(4))
TE=tuple(tuple(E.index(e) for e in combinations(t,2)) for t in triangles)

def valid(m,s,p,q):
    """All local block-color bits are Boolean and sum to one."""
    for i,T in enumerate(triangles):
        b=[sum(p[e]==c for e in TE[i])-sum(m[v]==c for v in T)+(s[i]==c)
           for c in range(q)]
        if any(x not in (0,1) for x in b) or sum(b)!=1:return False
    return True


def main():
    # Every binary point assignment is feasible; sources arbitrary.
    two=list(product(range(2),repeat=6));n2=0
    for m in product(range(2),repeat=4):
        for s in product(range(2),repeat=4):
            assert any(valid(m,s,p,2) for p in two)
            n2+=1
    # Complete local ternary relation, independently classify both forbidden
    # types.  The global proof uses only the first type with all sources C.
    three=list(product(range(3),repeat=6));n3=0;bad=0;type1=type2=0
    for m in product(range(3),repeat=4):
        counts=[m.count(c) for c in range(3)]
        for s in product(range(3),repeat=4):
            ok=any(valid(m,s,p,3) for p in three)
            f1=f2=False
            if sorted(counts)==[0,1,3]:
                A,B,C=[counts.index(k) for k in (3,1,0)]
                j=m.index(B)
                f1=all(s[i]==C for i in range(4) if i!=j) and s[j]!=A
            if sorted(counts)==[1,1,2]:f2=s==m
            assert ok==(not(f1 or f2)),(m,s,ok)
            n3+=1;bad+=not ok;type1+=f1;type2+=f2
    assert (n2,n3,bad,type1,type2)==(256,6561,84,48,36)
    # Rational probability and conditional conflict arithmetic.
    n=1_400_000_000;M=22000;g=n*M
    assert n%28==0
    alpha=F(1,14)
    vertices=((alpha,alpha,1-2*alpha),(alpha,(1-alpha)/2,(1-alpha)/2),(F(1,3),)*3)
    v=min(a*b*c*c for a,b,c in vertices)
    assert v==F(9,2401)
    finite=1-F(784,n)
    assert finite>=F(99,100)
    p_balanced=F(99,100)*8*v*v
    p_freeze=F(99,100)*4*alpha*F(1,4)**3*F(11,28)**4
    assert min(p_balanced,p_freeze)>F(1,10000)
    collision=F(18*1176*M,n-14)
    assert collision<F(1,3)
    assert M*F(1,15000)==F(22,15)
    assert F(17,16)**12>2 and n>=12
    assert sum(F(22,15)**i/factorial(i) for i in range(6))>F(17,4)
    assert n+10*g+2==308001400000002
    assert n-6*g-1<0
    # Small-scale cardinality inequalities, including exact first-prefix bound.
    for k in range(1,20):
        N=13*k;a=2*k;beta=9*k
        for x in range(N):
            for y in range(N):
                if x+y>=N and min(x,y)<a:
                    assert max(x,y)>=11*k
                assert 28*k-x-y>=a
        for prev in range(a):
            for step in range(a):
                if prev+step>=a:assert prev+step<=2*a
        for t in range(11*k,N):
            for x in range(a,2*a+1):
                assert t-x>=7*k and 28*k-t-x>=11*k
    print('PASS:',n2,'binary point patterns;',n3,'ternary patterns;',bad,
          'forbidden (',type1,',',type2,'); rational bounds; order',n+10*g+2)

if __name__=='__main__':main()
