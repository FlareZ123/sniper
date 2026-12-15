#!/usr/bin/env python3
"""Exact scalar regression for the middle-simple-prime analytic theorem.
No Fourier support census; all arithmetic below is integer. The manuscript
proves the inequalities for unbounded parameters. This finite checker tests
the actual rank-gap formulas and their stated boundary estimates.
"""
from itertools import product
from math import isqrt

def primes(n):
    return [p for p in range(3, n+1, 2)
            if all(p % d for d in range(3, isqrt(p)+1, 2))]

def points(lo, hi):
    if lo > hi:
        return ()
    return sorted({lo, hi, (lo+hi)//2, min(lo+1,hi), max(lo,hi-1)})

def check():
    counts = dict(profiles=0, full_top=0, lower_collapse=0, parity=0, graph=0)
    for X in (32,64,128,256,512,1024,2048):
        for p in primes(47):
            P=p*p
            while P < 2*X:
                if P <= X:
                    P*=p
                    continue
                F=P-P//p
                for q in points(X+1, P-2):
                    if q%2==0:
                        q+=1
                    if q>=P:
                        continue
                    Q=q-1; g=Q-X; z=P-X; r=P-q
                    assert g>=0 and r>=2 and r%2==0 and z>=g+3
                    T=P+X*q-1
                    counts["profiles"]+=1
                    assert Q*(F+X//2)>T
                    H=2
                    while H<X:
                        # Equation (1) with m,d maximized below the top;
                        # all omitted costs are nonnegative, M>=1.
                        u=P//p
                        gap=q*z-P-u+Q*H//2-(g+H)*u+2
                        lower=z*(q-u)-P+2*u+H*(Q//2-u)+2
                        assert gap>=lower>0
                        if Q//2>=u:
                            assert lower>=z*(q-u)-r+1>0
                        else:
                            assert p==3 and H<z and 3*z>P
                            assert lower>=z*((3*q-1)//2-2*u)-u+2>0
                        # Full d, but the minimum cost is missing P.
                        gap=q*z-2*P+Q*H//2-(g+H)*u+H*(F-u)+2
                        assert gap>=z*(q-u)-3*u+q+1>0
                        # Both top axes plus forced high binary cost.
                        gap=Q*(F+H//2-1)+(X-H)*F-T
                        assert gap>0
                        counts["full_top"]+=1
                        H*=2
                    D=p
                    while D<P:
                        U=P-D+1; L=(D-D//p-1)*Q
                        assert 2*(D-D//p-1)>=D-1
                        if U>q:
                            assert U+X*q-1+L>=T
                        elif U==q:
                            assert (X+1)*(q-1)+1+L>=T
                        else:
                            assert 2<=r<D-1
                            assert D>=5 and (p!=3 or D>=9)
                            assert D-2*(D//p)>=3
                            assert X*U+q-1+2*L>=T
                            # Parity budget, at representative extreme values.
                            for k in (0,1,2,7):
                                for W in points(D-D//p,D+k+1):
                                    s=D+1+k-W
                                    if s<0 or s>D:
                                        continue
                                    R=Q*W+(X-2)*(P-D+s)+(P-D)+1
                                    form=X*k-(P-D)-2*s+1+g*(W-1)+(X-1)*r
                                    assert R-T==form
                                    assert form>=(X-2)*k+2*X-P+D-2*(D//p)-3>0
                                    counts["parity"]+=1
                            H=4
                            while H<=X:
                                for d0 in (-3,-1,0,1,2):
                                    Smin=H//2+(2 if d0==2 else 1)
                                    for S,w in product(points(Smin,H),
                                                       points(D-D//p+1,D)):
                                        ell=w-(D-D//p); s=D+1-w
                                        C=S-1-d0; W=w+C; t=H+1-S
                                        assert C>=0
                                        A=(D-1)*(S-1)-H*(D//p)
                                        assert A>=H
                                        if d0==2:
                                            assert A-2*S>=0
                                        R0=Q*W+(X-H)*(P-D+s)+(P-D)*t+1
                                        form=r*(X-S)+A+H*(ell-1)+1+g*(w-1)-d0*Q
                                        assert R0-T==form
                                        assert form>=1
                                        counts["graph"]+=1
                                H*=2
                        counts["lower_collapse"]+=1
                        D*=p
                P*=p
    assert min(counts.values())>0, counts
    print("PASS exact middle-simple-prime scalar regressions:", counts)

if __name__=="__main__":
    check()
