#!/usr/bin/env python3
"""Exact bounded-tail certification for pure vs two odd residual profiles.

The analytic proof supplies the complete finite parameter box and denominator
separation gate. This program uses integer arithmetic throughout (Fraction
only for the last, usually empty, exact signed-sum fallback).
"""
from fractions import Fraction
from math import comb
from collections import Counter
import sys


def tails_at_most(cap):
    def walk(left, lo, parts, parity):
        if parity == 0:
            yield parts
        for l in range(lo, left + 1):
            yield from walk(left-l, l, parts+(l,), parity ^ (l % 2 == 0))
    yield from walk(cap, 2, (), 0)


def mul(p,q):
    a=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q):
            a[i+j]+=x*y
    return a


def integer_weight(rho):
    # W = y prod F_l = 2^(-D) sum c_k y^k, D=sum(l-1).
    w=[0,1]
    for l in rho:
        w=mul(w,[comb(l,j) if (l-j)%2==1 else 0 for j in range(l)])
    assert all(x>=0 for x in w) and all(w[k]==0 for k in range(0,len(w),2))
    D=len(w)-2
    assert sum(w)==1<<D
    return w


def moments_scaled(n,h,m):
    # returns S_k=(n+2)_k E[Y^k], beta(h+1,n-h+1), Y=1-2X.
    a=n-2*h
    S=[1]
    if m: S.append(a)
    for k in range(1,m):
        S.append(a*S[k]+k*(n+k+1)*S[k-1])
    return S


def weighted_scaled(coeff,n,h,m):
    # (n+2)_m times expectation of polynomial with integer coefficients.
    S=moments_scaled(n,h,m)
    fac=1
    val=0
    for k in range(m,-1,-1):
        val+=coeff[k]*S[k]*fac
        fac*=n+k+1
    return val


def poly_cutoff(m,k):
    # d in [2^k,2^(k+1)), y=ln(2d)< 7(k+2)/10.
    y=Fraction(7*(k+2),10)
    return Fraction(29*m,4)+2+Fraction(5*(m+1),2)*y+Fraction(25,4)*y*(y+Fraction(1,9))


def cutoff(m):
    k=1
    while 2**k < max(10,m) or 2**k <= poly_cutoff(m,k):
        k+=1
    # P_m is a quadratic in k+2 with positive coefficients; ratio <2
    # for k>=1, since ((k+3)/(k+2))^2 <=16/9 <2.
    assert 2**k>poly_cutoff(m,k) and k>=1
    return 2**k


def enumerate_pairs(mmax,Dmax):
    limit=cutoff(mmax)
    counts=Counter()
    kept=[]
    for d in range(3,limit):
        for b in range(3,2*d,2):
            counts['bd']+=1
            n=(b+1)*d
            emax=((b-1)*d+1)//2
            A=B=1
            for e in range(1,emax+1):
                j=e-1
                A*=d+j
                B*=b*d-j
                if e%2: continue
                if 2*(n+1)*A<=3*B:
                    counts['coarse_exit']+=1
                    break
                counts['parameter']+=1
                # Necessary: e<d for d>=10. This is independently proved.
                assert d<10 or e<d
                # E = (b-2)2^(d-1)/b^(d-1).  B*U_int <= B*2^D*m*(n+m)^(m-1).
                E_num=(b-2)<<(d-1)
                E_den=b**(d-1)
                if E_num*B*(1<<Dmax)*mmax*(n+mmax)**(mmax-1)<E_den:
                    counts['grid_uniform']+=1
                    continue
                kept.append((b,d,e,A,B,E_num,E_den))
    return limit,counts,kept


def exact_fallback(b,d,e,A,B,wi,Ui,Vn,Un):
    n=(b+1)*d; r=b+1; m=len(wi)-1
    # H exact, since L_v=(n+1)L_u.
    H=Fraction(A*Vn,B*Un)
    a1=Fraction(r,comb(n,d))
    eps=Fraction(0)
    for q in range(2,r//2+1):
        Uq=weighted_scaled(Ui,n,q*d,m-1)
        aq=Fraction(comb(r,q),comb(n,q*d))
        sign=1 if d%2 else (-1)**(q-1)
        eps+= (1 if q==r//2 else 2)*sign*aq/a1*Fraction(Uq,Un)
    assert eps and (eps>0)==(d%2==1)
    return H != 2+eps


def certificate(cap):
    weights=[(rho,integer_weight(rho)) for rho in tails_at_most(cap)]
    mmax=max(len(w)-1 for _,w in weights); Dmax=mmax-1
    assert mmax<=cap+1
    limit,counts,kept=enumerate_pairs(mmax,Dmax)
    print(f'cap={cap} tails={len(weights)} degree={mmax} cutoff={limit} parameters={len(kept)} {dict(counts)}',flush=True)
    tests=Counter(); closest=None
    # The per-tail grid is optional, but cheaply removes most large parameters.
    for b,d,e,A,B,E_num,E_den in kept:
        n=(b+1)*d
        for rho,w in weights:
            m=len(w)-1; D=m-1
            tests['tail_parameter']+=1
            if E_num*B*(1<<D)*m*(n+m)**(m-1)<E_den:
                tests['tail_grid']+=1
                continue
            der=[k*w[k] for k in range(1,m+1)]
            V=weighted_scaled(w,n-1,d-1+e,m)
            U=weighted_scaled(der,n,d,m-1)
            assert U>0 and V>0
            # Exact H and the bound V/U <= 1 are independent checks.
            assert V <= (n+1)*U
            if 2*A*V<=3*B*U:
                tests['weighted_size']+=1
                continue
            numerator=A*V-2*B*U
            if numerator==0 or (numerator>0)!=(d%2==1):
                tests['sign']+=1
                continue
            if abs(numerator)*E_den>E_num*B*U:
                tests['rational_margin']+=1
                continue
            # Use a_2/a_1 exactly; Uq <= U makes this a rigorous refinement.
            # b=3 has only the middle term, also covered.
            tighter_num=(b-2)*b*comb(n,d)
            tighter_den=2*comb(n,2*d)
            if abs(numerator)*tighter_den>tighter_num*B*U:
                tests['tight_margin']+=1
                continue
            tests['exact_fallback']+=1
            assert exact_fallback(b,d,e,A,B,w,der,V,U), ('COLLISION',rho,b,d,e)
    print('PASS',dict(tests),flush=True)
    return counts,tests


def verify_recurrence():
    for n in range(1,21):
        for h in range(n+1):
            S=moments_scaled(n,h,14)
            for k in range(15):
                den=1
                for j in range(k): den*=n+2+j
                expected=Fraction(0)
                for j in range(k+1):
                    # exact power moment E[X^j]
                    a=b=1
                    for t in range(j): a*=h+1+t; b*=n+2+t
                    expected+=comb(k,j)*(-2)**j*Fraction(a,b)
                assert Fraction(S[k],den)==expected
    print('PASS scaled beta recurrence, 3450 comparisons',flush=True)

if __name__=='__main__':
    verify_recurrence()
    certificate(int(sys.argv[1]) if len(sys.argv)>1 else 16)
