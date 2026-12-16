#!/usr/bin/env python3
"""Independent exact sanity tests of A73 all-K parity-cube geometry.
All numerical tests use integer/rational arithmetic. The general proof is in
independent-review-allk-agent16.md; this is not an exhaustive theorem checker.
"""
from fractions import Fraction as Q
from itertools import product
from math import lcm
from collections import Counter


def nearest_congruent(x, q, b=0):
    z=(x-b)/q
    return b+q*((2*z.numerator+z.denominator)//(2*z.denominator))


def cube_constants(K,H):
    B=2*H+3
    S=sum(B**i for i in range(H))
    D=H*S+1
    ce=Q(1,10000*H*H*(D+H*S))
    return B,S,D,ce,ce/4


def check_rows(n,q,b,rows):
    moduli=[];pts=[]
    for a,d,k in rows:
        assert 1<=a<=d and d>1 and d%q==b%q
        assert a+(k-1)*d<=n<a+k*d
        row=[a+j*d for j in range(k)]
        assert all(1<=x<=n for x in row)
        moduli.append(d);pts.extend(row)
    assert len(moduli)==len(set(moduli))
    assert len(pts)==len(set(pts))
    return set(pts),set(moduli)


def switch(n,q,b,K,H,x,h,hs,t,j0,endpoint):
    B,S,D,ce,eta=cube_constants(K,H)
    d0=nearest_congruent(t*n,q,b)+D*(h-hs)
    a0=x-j0*d0
    k=K if endpoint else (n-a0)//d0+1
    assert K<=k<=K+1
    I=list(range(k)) if endpoint else [i for i in range(k) if i!=j0]
    hcoef={i:(1 if endpoint or i>j0 else -1)*B**i for i in I}
    even=[];odd=[];allpoints=set();unpaired={};slopes=[]
    for bits in product((0,1),repeat=len(I)):
        J=[i for i,v in zip(I,bits) if v]
        a=a0-h*sum(i*hcoef[i] for i in J)
        d=d0+h*sum(hcoef[i] for i in J)
        length=k+int(endpoint and not J)
        assert D+sum(hcoef[i] for i in J)>0
        for j in range(length):
            v=(j-j0)*D+sum((j-i)*hcoef[i] for i in J)
            if j==j0 and not J:
                assert v==0 and a+j*d==x
            else:
                assert v!=0
        (odd if len(J)%2 else even).append((a,d,length))
        if not endpoint:unpaired[tuple(J)]=a+j0*d
    O,modsO=check_rows(n,q,b,odd);E,modsE=check_rows(n,q,b,even)
    assert modsO.isdisjoint(modsE)
    if endpoint:
        assert E==O|{x} and x not in O
        # Reflection is literal full congruence, not a truncated progression.
        refl=lambda rows:[(n+1-a-(k-1)*d,d,k) for a,d,k in rows]
        Or,_=check_rows(n,q,b,refl(odd));Er,_=check_rows(n,q,b,refl(even))
        assert Er==Or|{n+1-x}
    else:
        assert len(set(unpaired.values()))==len(unpaired)
        assert unpaired[()]==x
        assert all(x-eta*n/4<=z<=x-h for J,z in unpaired.items() if J)
        odd_only={v for J,v in unpaired.items() if len(J)%2}
        even_only={v for J,v in unpaired.items() if len(J)%2==0}
        assert O-E==odd_only and E-O==even_only
    return len(even)+len(odd)


def interior_template(K,xi):
    left,right=Q(1,K+1),Q(1,K)
    for j in range(1,4*K+10):
        t=left+(right-left)*Q(j,4*K+10)
        j0=xi//t;u=xi-j0*t
        if u==0 or (1-u)%t==0:continue
        k=(1-u)//t+1
        if K<=k<=K+1:
            margins=[u,t-u,1-u-(k-1)*t,u+k*t-1]
            assert min(margins)>0
            return t,j0,k,min(margins)
    raise AssertionError('no strict phase template')


def main():
    cases=rows=0
    # Noncoprime residues and q=1 included. H values satisfy H>K exp(q).
    for K,q,b,H in [(3,1,0,9),(3,2,0,23),(4,2,1,30),(5,3,0,101),(6,3,1,122),(7,3,2,141),(8,2,0,60)]:
        B,S,D,ce,eta=cube_constants(K,H)
        for xi in [1-eta,Q(1)]:
            t=xi/Q(2*K+1,2)
            n=10**6*q*lcm(xi.denominator,t.denominator,ce.denominator,eta.denominator)
            x=int(n*xi);hs=int(n*ce)
            for h in [hs,hs*3//2,2*hs]:
                assert h%q==0
                rows+=switch(n,q,b,K,H,x,h,hs,t,K,True);cases+=1
        for xi in [eta,2*eta,Q(1,100),Q(1,3),Q(1,2),Q(7,9),1-2*eta,1-eta]:
            t,j0,k,m=interior_template(K,xi)
            ci=min(m/Q(100*(H+1)*(D+H*S)),eta/Q(100*H*S))
            n=10**6*q*lcm(xi.denominator,t.denominator,ci.denominator,eta.denominator)
            x=int(n*xi);hs=int(n*ci)
            for h in [hs,hs*3//2,2*hs]:
                assert h%q==0
                rows+=switch(n,q,b,K,H,x,h,hs,t,j0,False);cases+=1
        # Exact reciprocal finite-difference identity for multiple base steps.
        from math import comb,factorial,prod
        for d,h in [(K+2,q),(2*K+1,3*q),(31*K+7,17*q)]:
            left=sum((-1)**j*comb(K,j)*Q(1,d+j*h) for j in range(K+1))
            assert left==Q(factorial(K)*h**K,prod(d+j*h for j in range(K+1)))>0
    print('PASS:',cases,'exact endpoint/interior cases;',rows,'literal full rows; reciprocal identities PASS')

if __name__=='__main__':main()
