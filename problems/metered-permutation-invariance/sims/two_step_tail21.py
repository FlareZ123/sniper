#!/usr/bin/env python3
"""Exact two-arrival common-completion row, one hidden tail (>=2 holes)."""
from itertools import combinations
from random import Random
import argparse


def qmin(A,B,C,lo,hi):
    assert lo<=hi
    cand={lo,hi}
    if A>0:
        v=(-B)//(2*A)
        cand.update(max(lo,min(hi,x)) for x in (v,v+1))
    return min((A*x+B)*x+C for x in cand)


def row_min(L,G,u,V,x,F):
    """x=None means oldest hidden, otherwise occupied visible site.
    F(i,j) is any signed score, H=L labels the hidden tail.
    V is sorted visible vacancies BEFORE first arrival, u hidden occupied.
    """
    assert 0<=u<=G-2 and (x is not None or u>=1)
    H=L
    V=tuple(V)
    def second(i):
        W=sorted((set(V)-{i})|({x} if x is not None else set()))
        C=G*F(i,H); D=-F(i,H)
        if W:
            C+=sum((b-a)*F(i,a) for a,b in zip(W,W[1:]))+(L-W[-1])*F(i,W[-1])
            D+=F(i,W[-1])
        return C,D
    C,D=second(H)
    U0=G*C;U1=-C;V0=G*D;V1=-D
    for k,i in enumerate(V):
        c,d=second(i)
        g=(V[k+1] if k+1<len(V) else L)-i
        U0+=g*c;V0+=g*d
        if k+1==len(V):U1+=c;V1+=d
    # Phi(a,z)=U0+U1*a+(V0+V1*a)*z.
    A,B,C0=V1,U1+V0,U0
    if x is not None:
        if D>=0:return qmin(A,B,C0+D,0,u)
        v=u+1
        return qmin(A+D,B-2*D*v,C0+D*v*v,0,u)
    # Oldest is in the hidden tail, either before first hole or after it.
    out=[qmin(0,U1,U0,1,u),qmin(V1,U1+V0-V1,U0-V0,1,u)]
    if D>=0:out.append(qmin(A,B,C0+D,0,u-1))
    else:out.append(qmin(A+D,B-D*(2*u+1),C0+D*u*(u+1),0,u-1))
    return min(out)


def literal(n,L,V,occ,x,F):
    H=tuple(sorted(set(V)| (set(range(L,n))-set(occ))))
    def weights(S):return [(a,b-a) for a,b in zip(S,(*S[1:],n))]
    return sum(g*h*F(min(y,L),min(z,L)) for y,g in weights(H)
               for z,h in weights(tuple(sorted((set(H)-{y})|{x}))))


def brute(L,G,u,V,x,F):
    return min(literal(L+G,L,V,occ,a,F)
               for occ in combinations(range(L,L+G),u)
               for a in ((x,) if x is not None else occ))


def selftest():
    rng=Random(210512);checks=0
    for L in range(1,6):
        for G in range(2,9):
            for u in range(G-1):
                for mask in range(1<<L):
                    V=tuple(i for i in range(L) if mask>>i&1)
                    for x in [i for i in range(L) if i not in V]+([None] if u else []):
                        for sign in (-1,0,1):
                            M=[[sign*rng.randint(1,100) if sign else rng.randint(-100,100) for j in range(L+1)] for i in range(L+1)]
                            f=lambda i,j:M[i][j]
                            a=row_min(L,G,u,V,x,f);b=brute(L,G,u,V,x,f)
                            assert a==b,(L,G,u,V,x,M,a,b)
                            checks+=1
    print('EXACT TWO-STEP ROW PASS',checks)
    for _ in range(10000):
        A,B,C=[rng.randint(-10000,10000) for _ in range(3)];lo=rng.randint(-30,20);hi=rng.randint(lo,40)
        assert qmin(A,B,C,lo,hi)==min((A*x+B)*x+C for x in range(lo,hi+1))
    print('INTEGER QUADRATIC MIN PASS 10000')

if __name__=='__main__':selftest()
