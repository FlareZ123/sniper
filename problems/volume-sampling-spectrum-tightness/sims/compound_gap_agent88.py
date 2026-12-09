#!/usr/bin/env python3
"""Exact checks of the A88 compound spectral gap and its Pluecker bound."""
from fractions import Fraction as F
from itertools import combinations
from math import comb,prod
from random import Random


def det(A):
    A=[list(map(F,row)) for row in A]
    n=len(A); ans=F(1)
    for i in range(n):
        j=next((j for j in range(i,n) if A[j][i]),None)
        if j is None:return F(0)
        if i!=j:A[i],A[j]=A[j],A[i];ans=-ans
        p=A[i][i];ans*=p
        for j in range(i+1,n):
            c=A[j][i]/p
            for l in range(i+1,n):A[j][l]-=c*A[i][l]
    return ans


def spectrum(lam,k):
    n=len(lam); sets=list(combinations(range(n),k)); N=len(sets)
    prodj=[prod(lam[j] for j in J) for J in sets]
    rem=[sum(lam)-sum(lam[j] for j in J) for J in sets]
    y=sum(a*b for a,b in zip(prodj,rem))/sum(prodj)
    w=[a*(y-b) for a,b in zip(prodj,rem)]
    assert sum(w)==0
    m=max(k,n-k)+2
    eta=max(F(6,5),F(3*(m-1),2*m))/N
    bound=max(F(0),min(w)+(max(w)-min(w))*eta)/prod(sorted(lam,reverse=True)[:k])
    return sets,y,w,eta,bound


def matmul(A,B):return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]


def Qmatrix(n,rng):
    Q=[[F(i==j) for j in range(n)] for i in range(n)]
    for _ in range(2):
        v=[rng.randrange(-3,4) for i in range(n)]
        vnorm=sum(a*a for a in v)
        if not vnorm:continue
        H=[[F(i==j)-F(2*v[i]*v[j],vnorm) for j in range(n)] for i in range(n)]
        Q=matmul(Q,H)
    return Q


def test(lam,k,Q):
    n=len(lam); sets,y,w,eta,bound=spectrum(lam,k)
    K=[[sum(Q[i][j]*lam[j]*Q[l][j] for j in range(n)) for l in range(n)] for i in range(n)]
    minors=[[det([[Q[i][j] for j in J] for i in S])**2 for J in sets] for S in sets]
    for col in zip(*minors):
        assert sum(col)==1
        assert max(col)>=eta
    dets={I:det([[K[i][j] for j in I] for i in I]) for I in sets}
    detp={I:det([[K[i][j] for j in I] for i in I]) for I in combinations(range(n),k+1)}
    delta=F(0)
    for i,S in enumerate(sets):
        Rnum=sum(detp[tuple(sorted(S+(j,)))] for j in range(n) if j not in S)
        assert dets[S]>0
        assert y*dets[S]-Rnum == sum(a*b for a,b in zip(w,minors[i]))
        delta=max(delta,y-Rnum/dets[S])
    assert delta>=bound


def main():
    examples=[([F(551,100),F(11,2),F(549,100),F(101,100),F(1),F(99,100)],3,F(20608580791,842207632500)),([F(a,10000) for a in (85003,85001,84999,84997,10003,10001,9999,9997)],4,F(4340758502445210103263002281,5139835909134330195625360481416))]
    for lam,k,exact in examples:
        assert len(set(lam))==len(lam)
        assert spectrum(lam,k)[-1]==exact>0
        print('distinct-spectrum exact positive gap:',len(lam),k,exact)
    rng=Random(882)
    count=0
    for n in range(4,8):
        for k in range(2,n-1):
            for i in range(3):
                lam=[F(rng.randrange(1,15),rng.randrange(1,6)) for j in range(n)]
                test(lam,k,Qmatrix(n,rng));count+=1
    for lam,k,_ in examples:
        test(lam,k,Qmatrix(len(lam),rng));count+=1
    print('PASS',count,'exact rational orientations with all compound diagonal identities and blade bounds')

if __name__=='__main__':main()
