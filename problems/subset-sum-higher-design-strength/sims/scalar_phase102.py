#!/usr/bin/env python3
"""Exact diagnostics for order-p^2 scalar-phase obstruction.
No finite range is a premise of the analytic theorem.
"""
from fractions import Fraction
from math import comb


def triangle(p,r,T,E,Q=None):
    """Phase coefficient triangles with unit indices, Q=p or p^2."""
    Q=p if Q is None else Q
    return (sum(1+(r-i-(T-i*E)%p)//p for i in range(1,r+1) if i%p),
            sum(1+(Q+r-i-(T-i*E)%p)//p for i in range(r+1,Q) if i%p))


def scalar(p,M,L,r):
    a=r+1
    return (M-2)*(Fraction(a*(a-1),2*L)+Fraction((p-a)*(p-a-1),2*(M-L-1)))-p*(p-1)


def check_geometry():
    profiles=0; contrasts=0; slope_cases=0
    for p in (5,7,11,13,17,19,23,29,31):
        for r in range(1,p-2):
            v=(r*pow(2,-1,p))%p
            for T in range(p):
                PW=[triangle(p,r,T,E) for E in range(p)]
                big=[triangle(p,p*v+r,T,E,p*p) for E in range(p)]
                F=[P+W for P,W in PW]
                P0=[P for P,W in PW]; W0=[W for P,W in PW]
                assert len({big[E][0]-v*F[E]-P0[E] for E in range(p)})==1
                assert len({big[E][1]-(p-1-v)*F[E]-W0[E] for E in range(p)})==1
                assert sum(P0)==r*(r+1)//2
                assert sum(F)==p*(p+1)//2-r-1
                assert sum(P0)%p and sum(W0)%p
                if T<=r:
                    assert F[0]-F[1]==P0[0]-P0[1]==r-2*T
                else:
                    assert P0[0]==P0[1]==0 and F[0]-F[1]==p+r-2*T
                profiles+=1
                A=[P+v*f for P,f in zip(P0,F)]
                candidates=set()
                for E in range(1,p):
                    if A[E]!=A[0]: candidates.add(Fraction(p*(F[E]-F[0]),A[E]-A[0]))
                    elif F[E]!=F[0]: candidates.add(None)
                if len(candidates)==1 and None not in candidates:
                    Z=next(iter(candidates))
                    if Z>=2:
                        assert r%2==0 and T==v and Z==Fraction(p-2,v)
                        slope_cases+=1
                if not candidates: raise AssertionError((p,r,T))
                for M in (2*p+1,80*p*p+1):
                    for s in sorted({1, max(1,M//(2*p)),max(1,(M-1)*r//(2*(p-1))-2),(M-1)//2}):
                        L=p*s+v; M1=p*M
                        if not (1<=s<=(M-1)//2 and 2*(p-1)*L<r*(M1-1)):continue
                        vals=[(M-1)*a-p*s*f for a,f in zip(A,F)]
                        assert max(vals)>min(vals)
                        contrasts+=1
    return profiles,contrasts,slope_cases


def check_bounds():
    ncases=0
    for p in (5,7,11,17,31,101,1009):
        for M in (80*p*p+1,80*p*p+3,200*p*p+1):
            for s in (14,15,80,(M-1)//2):
                R=M-3-M//3; T=s-1-s//3
                assert 9<=T<=R-9
                assert 2*(R-8)>=M
                assert M**5>2**9*362880*p**4
                assert comb(R,9)>p**4*M**4
                ncases+=1
    return ncases


if __name__=='__main__':
    print('phase profiles, contrasts, constant slopes:',check_geometry())
    print('dominance margins:',check_bounds())
