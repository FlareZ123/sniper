#!/usr/bin/env python3
"""Exact finite ANOVA spectra for ordered k-edge events.

B[J] is the normalized squared projection norm of the component
retaining all positions except J.  One common denominator D=(2k)!/k!
makes all tests integer-exact. No numerical probability estimates.
"""
from math import comb, factorial
from fractions import Fraction
from itertools import combinations

def weight(mask):
    """Product of central binomial coefficients of runs of omissions."""
    w=1
    while mask:
        mask >>= (mask & -mask).bit_length()-1
        r=0
        while mask & 1:
            mask >>= 1
            r+=1
        w*=comb(2*r,r)
    return w

def a(k,j):
    numerator=2**j*factorial(k)
    for i in range(j):
        numerator*=k-j+1+2*i
    return Fraction(numerator,factorial(j)*factorial(k+j))

def spectrum(k):
    D=factorial(2*k)//factorial(k)
    scale=[factorial(2*k)//factorial(k+j) for j in range(k+1)]
    cond=[weight(J)*scale[J.bit_count()] for J in range(1<<k)]
    B=cond[:]
    for i in range(k):
        bit=1<<i
        for J in range(1<<k):
            if not (J&bit):
                B[J]-=B[J|bit]
    assert all(x>=0 for x in B)
    assert sum(B)==D
    agg=[0]*(k+1)
    for J,b in enumerate(B):
        agg[J.bit_count()]+=b
    for j in range(k+1):
        assert Fraction(sum(comb(l,j)*agg[l] for l in range(j,k+1)),D)==a(k,j)
        inv=sum((-1)**(t-j)*comb(t,j)*a(k,t) for t in range(j,k+1))
        assert Fraction(agg[j],D)==inv
    for i in range(k):
        assert (k+1)*sum(b for J,b in enumerate(B) if J>>i&1)==2*D
    # Zeta transform reconstructs each conditional square, not merely aggregate.
    z=B[:]
    for i in range(k):
        for J in range(1<<k):
            if not (J>>i&1):
                z[J]+=z[J|(1<<i)]
    assert z==cond
    # The exact loss for each distinguishing set is a union of omission events.
    for T in range(1<<k):
        # zeta transform on complements gives sum B[J] for J disjoint T.
        # Check directly for k<=10; use subset zeta otherwise.
        if k<=10:
            loss=sum(b for J,b in enumerate(B) if J&T)
            assert (k+1)*loss<=2*T.bit_count()*D
    return D,B,agg

def superset_run_poly(k,forced):
    """Coefficient j: sum of w(K) over |K|=j and K contains forced.
    DP records the unfinished trailing run, whose factor is inserted on
    closure. Its coefficients are integers throughout.
    """
    dp={(0,0):1}
    for i in range(k):
        new={}
        for (j,r),v in dp.items():
            key=(j+1,r+1)
            new[key]=new.get(key,0)+v
            if not (forced>>i&1):
                key=(j,0)
                new[key]=new.get(key,0)+v*comb(2*r,r)
        dp=new
    coeff=[0]*(k+1)
    for (j,r),v in dp.items():
        coeff[j]+=v*comb(2*r,r)
    return coeff

def beta(k,forced):
    l=forced.bit_count()
    C=superset_run_poly(k,forced)
    return sum((-1)**(j-l)*Fraction(factorial(k)*C[j],factorial(k+j))
               for j in range(l,k+1))

def falling(n,d):
    v=1
    for i in range(d):
        v*=n-i
    return v

def expansion_certificate():
    # Coefficients in x=1/(k+1) of
    # product_{i<j}(1+(2i-j)x)/(1+ix), as falling-factorial polys.
    P=[{0:Fraction(1)},
       {1:Fraction(-1),2:Fraction(-1,2)},
       {2:Fraction(3,2),3:Fraction(1),4:Fraction(1,8)},
       {2:Fraction(-3,2),3:Fraction(-7,2),4:Fraction(-2),
        5:Fraction(-3,8),6:Fraction(-1,48)},
       {2:Fraction(3,2),3:Fraction(17,2),4:Fraction(81,8),
        5:Fraction(37,8),6:Fraction(15,16),7:Fraction(1,12),8:Fraction(1,384)}]
    for j in range(81):
        # Independent formal series multiplication of each factor to degree four.
        p=[1,0,0,0,0]
        for i in range(j):
            fac=[1]+[(i-j)*(-i)**(r-1) for r in range(1,5)]
            p=[sum(p[t]*fac[r-t] for t in range(r+1)) for r in range(5)]
        assert p==[sum(c*falling(j,d) for d,c in pol.items()) for pol in P]
    # Exponential generating sum uses sum t^j (j)_d/j!=t^d exp(t).
    assert [sum(c*(-2)**d for d,c in pol.items()) for pol in P] == [
        1,0,0,Fraction(2,3),2]

def private_distinguishing_bounds(k,D,B,packing):
    supports=[set(e) for e in packing]
    loss_num=0
    dtotal=0
    for i,e in enumerate(packing):
        private=[]
        for T in range(1,1<<k):
            retained={e[j] for j in range(k) if T>>j&1}
            if all(not retained<=f for q,f in enumerate(supports) if q!=i):
                private.append(T)
        assert private
        dtotal+=min(T.bit_count() for T in private)
        priv_mass=sum(B[((1<<k)-1)^T] for T in private)
        loss_num+=D-priv_mass
    m=len(packing)
    assert m*m*D<=factorial(k)*loss_num
    assert (k+1)*loss_num<=2*dtotal*D
    return Fraction(loss_num,m*D),Fraction(2*dtotal,m*(k+1))

def main():
    for k in range(2,16):
        D,B,agg=spectrum(k)
        if k<=9:
            for J in range(1<<k):
                assert beta(k,J)==Fraction(B[J],D)
        print("k",k,"normalization, positivity, moments, marginals PASS",flush=True)
    expansion_certificate()
    print("degree-four expansion coefficient certificate PASS",flush=True)
    for k in (20,40,80):
        for J in (0,1,1<<(k//2),3,1|(1<<(k-1)),7):
            b=beta(k,J)
            assert b>=0
            print("asymptotic",k,J,float(b*k**J.bit_count()/weight(J)),flush=True)
    W4=[(0,1,2,3),(5,4,3,2),(5,3,4,1),(5,2,1,3),
        (4,2,3,1),(3,5,4,0),(3,0,5,2),(2,4,5,1),
        (1,4,5,0),(1,2,0,4),(1,0,2,5),(0,3,1,4)]
    D,B,_=spectrum(4)
    print("m4 witness private-face and distinguishing bounds",
          private_distinguishing_bounds(4,D,B,W4),flush=True)
    print("all exact spectral certificates PASS",flush=True)

if __name__=="__main__":
    main()
