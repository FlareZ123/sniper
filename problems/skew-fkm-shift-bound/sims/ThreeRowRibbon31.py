#!/usr/bin/env python3
"""Exact all-length three-row ribbon integer shift-word construction.
Run alongside SingletonOuterRow31.py: python3 ThreeRowRibbon31.py [max_cells].
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations_with_replacement, permutations
from math import comb, factorial
import sys
from SingletonOuterRow31 import (affine, certificate as singleton, ceildiv,
    mono, word_product, wpoly, wsum, padd, pscale)


def H(k):
    return tuple(range(1,k))


def balanced_difference(L,s):
    """Certificate of C(L,s) W_s - W_0, W_j=H(j+1)H(L-j+1)."""
    assert 0<=2*s<=L
    out=Counter()
    for j in range(s):
        d,dp=comb(L,j),comb(L,j+1)
        assert (j+1)*dp==(L-j)*d and dp>=d
        out+=mono((0,)+H(j+1)+H(L-j),dp-d)
    return out


def certificate(p,q,r):
    assert min(p,q,r)>=1
    N=p+q+r; a=N-2
    if p==1 or r==1:
        A,G,R=singleton(a,1,q)
        return A,word_product(mono(G),R)
    A=N-3
    if N==5:
        assert (p,q,r)==(2,1,2)
        return A,word_product(mono((0,1,2)),Counter({(1,2):1,(0,2):2,(0,0):8}))
    assert A>=3
    V0=H(p)+H(q)+H(r); V3=H(N-2)
    D=comb(N,r)*comb(p+q,p)
    R=word_product(mono(V3),Counter({(1,2):1,(0,0):2}))
    spent=0
    for x,y,z in [(p,q,r),(q,r,p)]:
        P=x+y; s=min(P-1,z)-1; d=comb(A,s); B=comb(N,z)
        V=H(P-1)+H(z)
        R+=word_product(mono((0,3)),balanced_difference(A,s))
        assert B>=3*d
        Hc=B+d+ceildiv(B-3*d,A)
        R+=word_product(mono((0,)+V),affine(A,Hc-B-d,B-3*d))
        k=min(x,y)-1; g=comb(P-2,k)
        R+=word_product(mono((0,0)+H(z),Hc),balanced_difference(P-2,k))
        spent+=Hc*g
    assert spent<=D
    R+=mono((0,0)+V0,D-spent)
    out=word_product(mono((0,)),R)
    assert all(c>0 and len(w)==N and all(0<=i<=A for i in w) for w,c in out.items())
    return A,out


def literal_det(p,q,r):
    N=p+q+r; a=N-2
    la=(a,q+r-1,r);mu=(q+r-2,r-1,0)
    ans=(0,)*(N+1)
    for perm in permutations(range(3)):
        fac=factorial(N)*(-1)**sum(perm[i]>perm[j] for i in range(3) for j in range(i+1,3))
        word=[]
        for i,j in enumerate(perm):
            k=la[i]-mu[j]-i+j
            if k<0:break
            fac=Fraction(fac,factorial(k));word.extend(range(i-j,la[i]-mu[j]))
        else:
            assert len(word)==N and fac.denominator==1
            ans=padd(ans,pscale(wpoly(word),int(fac)))
    return ans


def literal_count(p,q,r,t):
    top=list(combinations_with_replacement(range(1,t+1),p))
    bot=list(combinations_with_replacement(range(1,t+1),r))
    return sum(sum(u[0]<=v[-1] for u in top)*sum(v[0]<=w[-1] for w in bot)
               for v in combinations_with_replacement(range(1,t+1),q))


def main(max_cells):
    cases=direct=terms=0
    for N in range(3,max_cells+1):
        for p in range(1,N-1):
            for q in range(1,N-p):
                r=N-p-q
                A,R=certificate(p,q,r)
                cert=wsum(R)
                assert cert==literal_det(p,q,r),(p,q,r,cert,literal_det(p,q,r))
                if N<=10:
                    for t in (1,2,3):
                        assert sum(c*t**i for i,c in enumerate(cert))==factorial(N)*literal_count(p,q,r,t)
                        direct+=1
                cases+=1; terms+=len(R)
    print(f'PASS {cases} exact determinant/word identities, {direct} direct filling counts, {terms} compressed terms; cells 3..{max_cells}.')

if __name__=='__main__':
    main(int(sys.argv[1]) if len(sys.argv)>1 else 28)
