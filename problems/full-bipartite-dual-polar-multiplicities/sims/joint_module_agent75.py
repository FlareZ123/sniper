#!/usr/bin/env python3
"""Exact rational diagnostics for the joint dual-polar law and moving edge.
All finite identities are checked literally; infinite products/sums use explicit
intervals, not floating-point estimates. No finite test is a proof premise.
"""
from fractions import Fraction as F
from itertools import product
from functools import lru_cache


def prod(xs):
    p = F(1)
    for x in xs:
        p *= x
    return p


@lru_cache(None)
def G(q, n, h):
    if not 0 <= h <= n:
        return 0
    out = prod(F(q**(n-i)-1, q**(h-i)-1) for i in range(h))
    assert out.denominator == 1
    return out.numerator


def gaussian_f(q, E, D):
    f = [1, E-1]
    for t in range(1, D):
        f.append((E-1)*q**t*f[-1]+E*q**(t-1)*(q**t-1)*f[-2])
    return f[:D+1]


def coeffs(Q, a, N):
    A, C, K, P = [F(1)], [F(1)], [F(1)], [F(1)]
    for n in range(1, N+1):
        A.append(A[-1]*a*Q**(n-1)/(1-Q**n))
        C.append(((1-a)*C[-1]+(a*C[-2] if n>1 else 0))/(1-Q**n))
        K.append(K[-1]*(1+a*Q**(n-1)))
        P.append(P[-1]*(1-Q**n))
    return A, C, K, P


def interval_sum(A, Q, k, N):
    low = sum(A[k+l]*A[l] for l in range(N+1))
    # The ratio of successive terms is at most Q^(k+2l).
    hi = low + A[k+N+1]*A[N+1]/(1-Q**(k+2*N+2))
    return low, hi


def assert_interval(lo, hi, lo_bound, hi_bound):
    assert lo_bound <= lo <= hi <= hi_bound, (lo, hi, lo_bound, hi_bound)


def main():
    checks = dict(joint=0, edge=0, overshoot=0, profile=0, theta=0,
                  tv_sign=0, conditional=0)
    N = 20
    for q,E in product(range(2,7), repeat=2):
        Q,a = F(1,q),F(1,E)
        A,C,K,P = coeffs(Q,a,2*N+20)
        kl,ku = K[N],K[N]/(1-a*Q**N/(1-Q))
        pl,pu = P[N]*(1-Q**(N+1)/(1-Q)),P[N]
        # R_t=K_infty P_infty C_t; bounds from the paired CDF.
        for t in range(15):
            rl,ru = kl*pl*C[t],ku*pu*C[t]
            assert_interval(rl,ru,F(3,16),F(3,2))
            if q<=E:
                assert ru<1
                if t>=1:
                    assert C[t]>=C[t-1]
                    assert (C[t]==C[t-1]) == (q==E and t%2==1)
            else:
                assert (rl>1 if t%2==0 else ru<1)
                if t>=2:
                    assert (C[t]<C[t-2] if t%2==0 else C[t]>C[t-2])
            checks['profile']+=1
        for D in range(1,15):
            fs=gaussian_f(q,E,D)
            V=prod(1+E*q**i for i in range(D))
            assert V==E**D*q**(D*(D-1)//2)*K[D]
            ms=[F(0)]*(2*D+1)
            byj={}
            # Independently enumerate each thin module and each eigenvalue.
            for j in range(D+1):
                t=D-j
                raw=G(q,D,t)*fs[t]
                byj[j]={}
                for h in range(j//2+1):
                    d=j-2*h
                    copies=raw*(G(q,j,h)-G(q,j,h-1))
                    for k in range(-d,d+1,2):
                        byj[j][h,k]=F(copies,V)
                        ms[D+k]+=F(copies,V)
                for u in range(j+1):
                    k=2*u-j
                    direct=sum(p for (h,kk),p in byj[j].items() if kk==k)
                    tilt=P[D]*C[t]*A[u]*A[j-u]/K[D]
                    assert direct==tilt
                    checks['joint']+=1
                    den=direct
                    for s in range((j-abs(k))//2+2):
                        tail=sum(p for (h,kk),p in byj[j].items()
                                 if kk==k and j-2*h>=abs(k)+2*s)
                        assert tail<=den*Q**(s*(abs(k)+s))
                        checks['overshoot']+=1
            assert sum(ms)==1 and ms==ms[::-1]
            for k in range(D+1):
                low,high=interval_sum(A,Q,k,N)
                lo,hi=ms[D+k]*kl**2/high,ms[D+k]*ku**2/low
                j=D-k
                edgel=P[D]*C[j]*kl**2/K[D]
                edgeu=P[D]*C[j]*ku**2/K[D]
                assert lo-edgeu>=-6*Q**k and hi-edgel<=6*Q**k
                assert_interval(lo,hi,1-100*max(Q,a)**j,1+100*max(Q,a)**j)
                minmod=byj[k][0,k]
                assert minmod*(1+F(32,3)*Q**k)>=ms[D+k]
                checks['edge']+=1
                checks['conditional']+=1
        # All positive-mode signs and equal-parameter parity classification.
        b1=(a+Q)/(1-Q)
        u1=-Q**2/((1-Q)*(a+Q))
        for j in range(18):
            assert (b1+u1*Q**(-j)>0)==(Q**(-j)<(1+a/Q)**2)
            if a==Q:
                b=Q/(2*(1+Q))
                for Dpar in range(2):
                    sign=b1+Q**(-j)*(u1+(-1)**(Dpar+j)*b)>0
                    target=({0,1,2} if q==2 else {0}) if Dpar==0 else {0,1}
                    assert sign==(j in target)
            checks['tv_sign']+=1
    # Conditional diameter/eigenvalue law is an explicit theta kernel.
    for q in range(2,7):
        Q=F(1,q)
        for j in range(1,31):
            n,eps=divmod(j,2)
            N2=25
            W=[Q**(b*(b+eps)) for b in range(N2+2)]
            # Normalize truncated limiting law by the theta partial sum.
            # The omitted total mass has a direct geometric upper bound.
            S=sum((1 if eps==0 and b==0 else 2)*W[b] for b in range(N2+1))
            tail=2*W[N2+1]/(1-Q**(2*(N2+1)+eps+1))
            raw=[(2*b+eps+1)*(W[b]-W[b+1]) for b in range(N2+1)]
            # The finite theta numerator differs from S by the end term.
            assert sum(raw)==S-(2*N2+eps+1)*W[N2+1]
            V=sum(G(q,j,u) for u in range(j+1))
            finite=[F((2*b+eps+1)*(G(q,j,n-b)-G(q,j,n-b-1)),V)
                    if b<=n else F(0) for b in range(N2+1)]
            assert sum(finite)==1
            # Compare to normalized finite-prefix limit, then bound omitted mass.
            wsum=sum(raw)
            tv=sum(abs(x-y/wsum) for x,y in zip(finite,raw))/2
            omitted=tail+(2*N2+eps+1)*W[N2+1]
            assert tv+omitted<=44*Q**(n+1)
            checks['theta']+=1
    print('PASS', ', '.join(f'{k}={v}' for k,v in checks.items()))


if __name__=='__main__':
    main()
