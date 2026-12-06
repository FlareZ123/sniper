#!/usr/bin/env python3
"""Exact diagnostics for the two-moment finite-collision theorem.
The stochastic dominance and limiting estimates are proved analytically in the manuscript.
"""
from fractions import Fraction as Q
from math import comb, factorial, lcm
from itertools import combinations_with_replacement
from random import Random

rng = Random(20261206)


def H(d,s,t):
    if d == 1: return 0
    return s*t*sum(s**(d-2-i)*t**i for i in range(d-1))


def z(t): return 4*t/(1+t)**2


def identities():
    count=0
    for _ in range(2500):
        a,b=sorted(rng.sample(range(1,41),2))
        s,t=Q(b,41),Q(a,41)
        L=rng.randrange(2,20);d=rng.randrange(2,25)
        assert z(s)-z(t)==4*(s-t)*(1-s*t)/((1+s)**2*(1+t)**2)
        assert s**(L+d)*t**(L+1)-s**(L+1)*t**(L+d)==(s*t)**L*(s-t)*H(d,s,t)
        assert H(d,s,t)<=(d-1)*s**d
        count+=3
    # The conditional density has monotone likelihood ratio in its upper variable.
    mlr=0
    for a,b,c,d in __import__('itertools').combinations(range(1,24),4):
        t,t2,s,s2=(Q(x,24) for x in (a,b,c,d))
        k=lambda u,v:(u-v)**2*(1-u*v)
        assert k(s2,t2)*k(s,t)>=k(s2,t)*k(s,t2)
        mlr+=1
    return count,mlr


def conv(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c


def W_poly(common,epsilon):
    p=[0]*epsilon+[1]
    for l in common:
        f=[comb(l,k)*(1-(-1)**(l+k)) for k in range(l+1)]
        p=conv(p,f)
    return p # common positive denominator cancels in determinant ratios


def moments(N,W,h):
    p=conv(W,conv([comb(N-h,k) for k in range(N-h+1)],
                  [(-1)**k*comb(h,k) for k in range(h+1)]))
    # Scale both moments by the same lcm (and suppress common 2-powers).
    m=lcm(*range(1,len(p)+3))
    a=sum(x*(m//(k+1)) for k,x in enumerate(p))
    b=sum(x*(m//(k+1)-m//(k+3)) for k,x in enumerate(p))
    return Q(a,m),Q(b,m)


def determinant_ratios(N,L,W):
    k=L+1; a,b=moments(N,W,k)
    def determinant(h):
        c,d=moments(N,W,h)
        return d*a-c*b
    D=-determinant(L)
    assert D>0
    return [determinant(h)/D for h in range(L+2,N)]


def dominance():
    count=0
    for _ in range(190):
        N=rng.randrange(7,44);L=rng.randrange(2,N//3+1)
        common=[rng.randrange(2,10) for _ in range(rng.randrange(0,7))]
        e=rng.randrange(2)
        ref=determinant_ratios(N,L,[1]);other=determinant_ratios(N,L,W_poly(common,e))
        for d,(a,b) in enumerate(zip(other,ref),2):
            assert 0<a<=b<=d-1,(N,L,common,e,d,a,b)
            count+=1
    return count


def beta_moments():
    count=0
    for N in range(9,65):
        for L in range(2,N//3+1):
            b=lambda d:Q(factorial(L+d)*factorial(N+2-L-d),factorial(N+3))
            r=lambda j:Q(L+j,N+3-L-j)
            for d in range(1,N//2-L+1):
                left=(b(d+2)*b(0)-2*b(d+1)*b(1)+b(d)*b(2))/(b(0)*b(2)-b(1)**2)
                right=b(d)/b(0)*((r(d+1)-r(1))**2+r(d+1)*(r(d+2)-r(d+1))+r(1)*(r(2)-r(1)))/(r(1)*(r(2)-r(1)))
                assert left==right and left>0
                assert b(d)/b(0)==Q(comb(N+2,L),comb(N+2,L+d))
                count+=2
    return count


def triples():
    # All bounded offsets through 50, distinct supports and equal sum.
    # The analytic proof handles unbounded offsets and the full continuum.
    n=0;worst=Q(0);witness=None
    # Evaluate positive-only estimate and signed value at the extremal point.
    ht={d:(Q(d-1,2**d) if d>=2 else Q(0)) for d in range(1,51)}
    for a,b in combinations_with_replacement(range(1,51),2):
        total=a+b
        for c in range(1,min(50,total//3)+1):
            for d in range(c,min(50,(total-c)//2)+1):
                e=total-c-d
                if e<d or e>50 or {a,b}&{c,d,e}:continue
                coeff=[(x,(-1)**x) for x in (a,b)]+[(x,-(-1)**x) for x in (c,d,e)]
                pos=sum(ht[x] for x,sign in coeff if sign==1)
                val=sum(sign*ht[x] for x,sign in coeff)
                assert pos<=1 and val<1
                if pos==1:
                    assert sorted((a,b))==[2,7] and (c,d,e)==(3,3,3)
                if val>worst:worst=val;witness=(a,b,c,d,e)
                n+=1
    return n,worst,witness


if __name__=='__main__':
    a,b=identities();c=dominance();d=beta_moments();n,w,v=triples()
    print(f'PASS {a} exact divided-difference identities; {b} monotone-likelihood comparisons; '
          f'{c} exact weighted determinant dominance comparisons; {d} beta-prime moment identities; '
          f'{n} equal-sum disjoint-support triple offsets (max signed corner {w}, witness {v})')
