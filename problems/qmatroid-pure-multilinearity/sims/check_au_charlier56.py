#!/usr/bin/env python3
"""Exact rational diagnostics for the Charlier AU existence certificate.

No finite-field search is used.  The analytic rank/degree bridge is in the
accompanying manuscript.  All finite bounds here use the conservative floor
of half-integral exponents, so they are rational certificates, not floats.
"""
from fractions import Fraction as F
from math import comb, factorial


def series(x, n):
    term = F(1)
    terms = [term]
    sums = [term]
    for i in range(1, n+1):
        term = term*x/i
        terms.append(term)
        sums.append(sums[-1]+term)
    return terms, sums


def mul_fall(a, b):
    c = [F(0)]*(len(a)+len(b)-1)
    for i, u in enumerate(a):
        for j, v in enumerate(b):
            for r in range(min(i,j)+1):
                c[i+j-r] += u*v*comb(i,r)*comb(j,r)*factorial(r)
    return c


def expect(a, lam):
    return sum(u*lam**i for i,u in enumerate(a))


def norm_and_ideal(lam, L, terms=None, sums=None, double=None):
    if terms is None:
        terms, sums = series(lam, L+1)
        _, double = series(2*lam, L)
    A = sums[L] - lam*terms[L]
    def B(i,j):
        return sum(terms[r]*double[i-r]*double[j-r]
                   for r in range(min(i,j)+1))
    B0 = B(L,L)
    B1 = B(L,L-1) if L else F(0)
    B2 = B(L-1,L-1) if L else F(0)
    return A, (1+lam)*B0+2*lam*B1+lam*B2


def qp(q, e):
    return F(q)**e


def error(q, s, m, K):
    d = (m+s)//2
    if m+s != 2*d or d > m or d < 2*K:
        return None
    u = m//2  # conservative for odd m
    tau = q*(q-1)
    first = qp(q, 2*K-d)
    second = (K*q+tau*comb(K,2))*qp(q, -m)
    z = qp(q, 2*K-u)
    Faff = 1+qp(q,1-s//2)+qp(q,3-s)+qp(q,-2-s)
    Fpar = 1+qp(q,1-s//2)+qp(q,4-s)+qp(q,-2-s)
    estimates = []
    if z < 1:
        estimates.append(Faff**K*qp(q,3*K-u)/(1-z))
    R = q*q*K*z
    if R < 1:
        estimates.append(Fpar**K*R/(1-R))
    if not estimates:
        return None
    return first+second+min(estimates)


def works(q, s, m, L, A, B):
    D = error(q,s,m,2*L+2)
    return D is not None and A > D*B


def threshold(q, s, L, A, B):
    # m=2*j+s%2; monotonic at fixed q,s,L.
    lo, hi = 0, 1
    while not works(q,s,2*hi+s%2,L,A,B):
        hi *= 2
    while lo+1 < hi:
        mid = (lo+hi)//2
        if works(q,s,2*mid+s%2,L,A,B):
            hi = mid
        else:
            lo = mid
    m = 2*hi+s%2
    assert works(q,s,m,L,A,B)
    assert m < 2 or not works(q,s,m-2,L,A,B)
    return m


def independent_polynomial_checks():
    cases = 0
    for lam in [F(1,3),F(1,2),F(1),F(3,2),F(2),F(3),F(7,2),F(8)]:
        for L in range(0,13):
            _, sums = series(lam,L)
            G = [sums[L-i]/factorial(i) for i in range(L+1)]
            P = [(-1)**i*g for i,g in enumerate(G)]
            P2 = mul_fall(P,P)
            GP = mul_fall(G,G)
            y = [F(0),F(1)]
            yP = mul_fall(y,P2)
            yG = mul_fall(y,GP)
            A,B = norm_and_ideal(lam,L)
            assert expect(P2,lam)-expect(yP,lam) == A
            assert expect(GP,lam)+expect(yG,lam) == B
            # Independent signed falling-factorial coefficients of P(x)/x.
            signed = [(P2[i] if i<len(P2) else 0)-u for i,u in enumerate(yP)]
            assert sum(abs(u)*lam**i for i,u in enumerate(signed)) <= B
            for x in range(0,21):
                value = x*(2-x)*sum(P[i]*fall(x-1,i) for i in range(L+1))**2
                assert value <= 0 if x != 1 else value == sums[L]**2
            cases += 1
    print('Independent rational polynomial/orthogonality checks:',cases)


def fall(x,i):
    p=1
    for j in range(i):
        p*=x-j
    return p


def table():
    print('q s lambda L certified_m n=1+(m+s)/2')
    for q,s in [(2,5),(2,6),(2,7),(2,8),(2,9),
                (3,3),(3,4),(3,5),(3,6),
                (4,3),(4,4),(4,5),(5,3),(5,4),(5,5)]:
        lam=F(q**s,q*(q-1))
        top=(2*lam).__ceil__()+12
        terms,sums=series(lam,top+1)
        _,double=series(2*lam,top)
        first=next(L for L in range(top) if sums[L]>lam*terms[L])
        best=None
        # A small deterministic search of polynomial degrees; no optimality claim.
        for L in range(first,min(top,first+9)+1):
            A,B=norm_and_ideal(lam,L,terms,sums,double)
            m=threshold(q,s,L,A,B)
            if best is None or m<best[0]: best=(m,L)
        m,L=best
        print(q,s,str(lam),L,m,1+(m+s)//2)


if __name__ == '__main__':
    independent_polynomial_checks()
    table()
