#!/usr/bin/env python3
"""Exact diagnostics for the packet-cluster transport theorem (Agent 86).
No finite census or floating-point inference is used in the theorem.
"""
from fractions import Fraction as F
from math import factorial, prod
from functools import lru_cache
from itertools import combinations
import random

def subsets(xs):
    xs=tuple(xs)
    for k in range(len(xs)+1):
        for v in combinations(xs,k):
            yield frozenset(v)

def scalar_constants():
    z=F(17,25)
    assert max(F(2,3)*k*z**k for k in (1,2,3)) < F(2,3)
    assert F(4,3)*z < 1  # ratios decrease from k=3 onwards
    assert max(F(2,3)*(k+1)*z**k for k in (1,2)) == F(578,625)
    assert F(578,625)*F(301,300) < F(13,14)
    eta, b, g, R = F(1,14), F(2,3), F(51,500000), F(101,100)
    T=(1+2*b)/eta
    C,q=R*T,2*g*T
    assert C==F(4949,150) and q==F(833,125000)
    assert C*2*q/(1-2*q)==F(4122517,9250050)<F(1,2)

def scalar_gap(a, debt, sizes, i, j):
    """Integer coefficient after multiplication by total cell factorial."""
    if i==j: return 1
    N=sum(sizes[i:j])
    v=F(a[j-1],factorial(sizes[j-1]))*F(
        scalar_gap(a,debt,sizes,i,j-1),factorial(N-sizes[j-1]))
    for h in range(i,j-1):
        Nh=sum(sizes[h:j])
        v-=F(debt[h,j],factorial(Nh))*F(
            scalar_gap(a,debt,sizes,i,h),factorial(N-Nh))
    v*=factorial(N)
    assert v.denominator==1
    return v.numerator

def check_shape(p,x,packets,t):
    """Return whether every basis coefficient was certified; always test algebra.
    packets is the set of row-boundary indices inside designated pairs.
    All indexing of row intervals is zero-based, half-open.
    """
    r=len(p); N=sum(p); A=N-sum(x)-1
    assert r>=2 and A>=1 and len(x)==r-1
    assert all(1<=x[i]<=min(p[i],p[i+1]) for i in range(r-1))
    assert all(x[i-1]+x[i]<=p[i]+1 for i in range(1,r-1))
    @lru_cache(None)
    def data(i,j,C):
        cuts=(i,)+tuple(sorted(C))+(j,)
        factors=[]; den=1
        for a,b in zip(cuts,cuts[1:]):
            w=sum(p[a:b])-sum(x[a:b-1])
            factors+=list(range(1,w))
            den*=factorial(w+b-a-1)
            for h in range(a,b-1):
                factors+=list(range(1,x[h]))
                den*=factorial(x[h]-1)
        n=sum(p[i:j]); m,rem=divmod(factorial(n),den)
        assert not rem and len(factors)==n-(j-i)
        return tuple(sorted(factors)),m
    @lru_cache(None)
    def U(i,j,C): return prod(t+h for h in data(i,j,C)[0])
    def coeff(i,j,C,D):
        cuts=(i,)+tuple(sorted(C))+(j,)
        d=prod(h-a+1+(h+1 in D)
               for a,b in zip(cuts,cuts[1:]) for h in range(a,b-1))
        return d*data(i,j,C)[1]
    def transport(i,j,C,D,K):
        """Actual integer cost, verify each affine telescope at t."""
        from collections import Counter
        c=C; n=K; value=0
        for cut in sorted(D-C):
            ref=c|{cut}
            low0,high0=map(Counter,(data(i,j,ref)[0],data(i,j,c)[0]))
            common=low0&high0
            low=sorted((low0-common).elements()); high=sorted((high0-common).elements())
            assert len(low)==len(high)
            old=n; prefix=prod(t+h for h in common.elements())
            suffix=prod(t+h for h in high)
            for l,h in zip(low,high):
                assert 1<=l<=h<=A
                suffix//=t+h
                new=(n*h+l-1)//l
                count,slope=new-n,new*l-n*h
                assert 0<=slope<=A*count
                value+=prefix*suffix*(count*t+slope)
                prefix*=t+l; n=new
            assert value>=0
            c=ref
        assert value==n*U(i,j,D)-K*U(i,j,C)
        return n,value
    basis_total=F(0); all_certified=True; gap_checks=0
    for D in subsets(range(1,r)):
        bounds=(0,)+tuple(sorted(D))+(r,)
        groups=list(zip(bounds,bounds[1:]))
        # A designated pair is exceptional only if its right group is one row.
        E={groups[k][1] for k in range(len(groups)-1)
           if groups[k][1]-1 in packets and groups[k+1][1]-groups[k+1][0]==1}
        atoms=[]
        k=0
        while k<len(groups):
            i,j=groups[k]
            if j in E:
                atoms.append((i,groups[k+1][1])); k+=2
            else:
                atoms.append((i,j)); k+=1
        m=len(atoms); sizes=[sum(p[i:j]) for i,j in atoms]
        a=[]; debt={}; positive={}; fine={}; local={}
        for h in range(m):
            for k in range(h+1,m+1):
                i,j=atoms[h][0],atoms[k-1][1]
                Ds=frozenset(v for v in D if i<v<j)
                Es=frozenset(v for v in E if i<v<j)
                fine[h,k]=U(i,j,Ds)
                terms=[(C,coeff(i,j,C,Ds),(-1)**len(Ds-C))
                       for C in subsets(Es)]
                local[h,k]=sum(s*K*U(i,j,C) for C,K,s in terms)
                if k==h+1:
                    H=coeff(i,j,Ds,Ds)
                    n=0; pos=0
                    if Es:
                        assert len(Es)==1 and len(terms)==2
                        n,pos=transport(i,j,frozenset(),Ds,coeff(i,j,frozenset(),Ds))
                    a.append(H-n)
                    positive[h,k]=pos
                    assert local[h,k]==(H-n)*fine[h,k]+pos
                else:
                    b=0; pos=0
                    for C,K,s in terms:
                        if s>0: pos+=K*U(i,j,C)
                        else:
                            n,v=transport(i,j,C,Ds,K)
                            b+=n; pos+=v
                    debt[h,k]=b; positive[h,k]=pos
                    assert local[h,k]==pos-b*fine[h,k]
        # Verify the exact regrouping over atom compositions against the direct cut sum.
        f=[F(1)]
        for k in range(1,m+1):
            f.append(sum(f[h]*F(local[h,k],factorial(sum(sizes[h:k])))
                         for h in range(k)))
        direct=sum((-1)**len(D-C)*coeff(0,r,C,D)*U(0,r,C)
                   for C in subsets(D))
        assert f[m]*factorial(N)==direct
        # Gap scalars and positive-block expansion (even if some scalar is negative).
        gap={}
        for h in range(m+1):
            for k in range(h,m+1):
                gap[h,k]=scalar_gap(a,debt,sizes,h,k); gap_checks+=1
        all_certified &= min(gap.values())>=0 and min(a)>=0
        # Choose leftmost positive block or no positive block.
        @lru_cache(None)
        def expansion(h):
            v=F(gap[h,m]*prod(fine[i,i+1] for i in range(h,m)),
                factorial(sum(sizes[h:m])))
            for i in range(h,m):
                g=F(gap[h,i]*prod(fine[l,l+1] for l in range(h,i)),
                    factorial(sum(sizes[h:i])))
                for j in range(i+1,m+1):
                    v+=g*F(positive[i,j],factorial(sum(sizes[i:j])))*expansion(j)
            return v
        assert expansion(0)==f[m]
        basis_total+=F(direct*t**(len(D))*(t+1)**(r-1-len(D))*t)
    # Independent literal Kreweras determinant with row interval endpoints.
    # Row ends decrease down the diagram; take bottom start = 0.
    mu=[0]*r; lam=[0]*r
    lam[-1]=p[-1]
    for i in range(r-2,-1,-1):
        mu[i]=lam[i+1]-x[i]
        lam[i]=mu[i]+p[i]
    from itertools import permutations
    det=F(0)
    for perm in permutations(range(r)):
        v=F((-1)**sum(perm[i]>perm[j] for i in range(r) for j in range(i+1,r)))
        for i,j in enumerate(perm):
            k=lam[i]-mu[j]-i+j
            if k<0: v=0; break
            v*=F(prod(t+i-j+h for h in range(k)),factorial(k))
        det+=v
    assert basis_total==factorial(N)*det
    return all_certified,gap_checks

def main():
    scalar_constants()
    rng=random.Random(86)
    shapes=certified=checks=0
    for r in range(2,7):
        for trial in range(24):
            p=[rng.randrange(2,10) for _ in range(r)]
            E=set()
            for i in range(0,r-1,2):
                if rng.randrange(2): p[i+1]=p[i]; E.add(i)
            x=[rng.randrange(1,min(p[i],p[i+1])//2+1) for i in range(r-1)]
            for t in (2,4):
                ok,n=check_shape(p,x,E,t); shapes+=1; certified+=ok; checks+=n
    print("PASS scalar margins; literal determinant comparisons",shapes,
          "all-basis positive certificates",certified,"integer gap checks",checks)

if __name__=="__main__": main()
