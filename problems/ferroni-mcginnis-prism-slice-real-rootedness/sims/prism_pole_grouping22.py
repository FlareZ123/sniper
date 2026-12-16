#!/usr/bin/env python3
"""Exact rational sanity checks for sparse-capacity-pole-grouping-agent22.md.
Not a numerical proof of the analytic theorem; checks the finite identities
and grouped derivative bounds, including subsets that cross the cutoff.
Run with Python 3 (standard library only).
"""
from fractions import Fraction as F
from itertools import product
from math import comb, factorial
from random import Random


def mul(a,b,limit=None):
    n=len(a)+len(b)-1 if limit is None else min(limit,len(a)+len(b)-1)
    c=[F(0)]*n
    for i,x in enumerate(a):
        for j,y in enumerate(b[:max(0,n-i)]):
            c[i+j]+=x*y
    return c


def inv(a,n):
    b=[1/a[0]]
    for i in range(1,n):
        b.append(-sum(a[j]*b[i-j] for j in range(1,min(i+1,len(a))))/a[0])
    return b


def cs(n,x,J):
    D=n-1
    p=[F(1)]
    for ell in range(1,n):
        p=mul(p,[F(1),x*ell-J])
    return [p[q]*F(factorial(D-q),factorial(D)) for q in range(n)]


def check_principal_parts():
    checks=0
    for n in range(2,13):
        # z^n f_j(z) = exp(-jz) g(z)^(-n)
        g=[F((-1)**r,factorial(r+1)) for r in range(n)]
        ig=inv(g,n)
        ign=[F(1)]
        for _ in range(n):
            ign=mul(ign,ig,n)
        # Include nonintegral/negative j to check interpolation continuation.
        for j in [F(i,2) for i in range(-4,2*n+3)]:
            e=[(-j)**r/factorial(r) for r in range(n)]
            assert mul(e,ign,n)==cs(n,F(1),j),(n,j)
            checks+=1
    return checks


def subgroups(v):
    for bits in product((0,1),repeat=len(v)):
        yield sum(z*b for z,b in zip(v,bits)),sum(bits)


def term(n,x,B,Z,J,q):
    return cs(n,x,J)[q]*B**q*max(F(0),1-Z/n)**(n-1-q)


def check_group_bound(n,k,small,large,B):
    x=F(n,k)
    ys=[x*c for c in small]
    h=len(ys)
    Y=F(1)
    for y in ys:Y*=y
    assert all(x<=y<1 for y in ys)
    Z=x*sum(large); J=x*len(large)
    cross=Z<n<=Z+sum(ys)
    counts=[0,0]
    for q in range(n-1):
        r=n-1-q
        lhs=abs(sum((-1)**j*term(n,x,B,Z+z,J+x*j,q) for z,j in subgroups(ys)))
        if r>=h:
            if Z>=n:
                assert lhs==0
                continue
            rhs=Y*abs(B)**q*(1-Z/n)**(r-h)*sum(
                comb(h,v)*(n*x)**(q-v)/factorial(q-v) for v in range(min(h,q)+1))
            counts[0]+=1
        else:
            rhs=Y*2**h*x**(-h)*abs(B)**q*(n*x)**q/factorial(q)
            counts[1]+=1
        assert lhs<=rhs,(n,k,small,large,B,q,lhs,rhs)
    return counts,cross


def check_grouped_bounds():
    rng=Random(221213)
    totals=[0,0]; crosses=0
    for it in range(800):
        n=rng.randrange(3,10)
        k=n*rng.choice((4,10,100,10**8))
        h=rng.randrange(0,n)
        small=[rng.randrange(1,k//n) for _ in range(h)]
        # Force many groups across the truncation boundary.
        if it%3==0 and h and n-h:
            large=[k-max(1,sum(small)//2)]
        else:
            large=[rng.randrange(k//n,2*k+1) for _ in range(rng.randrange(n-h+1))]
        counts,cross=check_group_bound(n,k,small,large,F(rng.randrange(-7,8),3))
        totals=[a+b for a,b in zip(totals,counts)]
        crosses+=cross
    return totals,crosses


def check_ehrhart_cutoff():
    rng=Random(221214); count=0
    for _ in range(180):
        n=rng.randrange(2,8); k=rng.randrange(1,100)
        cap=[rng.randrange(1,2*k+1) for _ in range(n-1)]+[2*k]
        x=F(n,k); D=n-1
        coeff=[F(1)]+[F(0)]*D
        for s,j in subgroups(cap):
            Z=x*s; J=x*j
            if Z>=n:continue
            c=cs(n,x,J)
            for r in range(1,n):
                coeff[r]+=(-1)**j*x**(-D)*c[D-r]*(n-Z)**r/factorial(r)
        for b in range(n+1):
            expected=sum((-1)**j*comb((k-s)*b-j+D,D)
                for s,j in subgroups(cap) if (k-s)*b-j>=0)
            actual=sum(v*b**r for r,v in enumerate(coeff))
            assert actual==expected,(n,k,cap,b,coeff,actual,expected)
            count+=1
    return count


if __name__=='__main__':
    print('principal-part coefficients:',check_principal_parts())
    counts,cross=check_grouped_bounds()
    print('exact grouped bounds (derivative / absolute):',*counts,'cutoff-crossing cases:',cross)
    print('Ehrhart polynomial cutoff identities:',check_ehrhart_cutoff())
