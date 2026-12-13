#!/usr/bin/env python3
"""Exact finite margins for low-mass active-largest-prime exclusion.

All H=D*q^R < 5000, q odd prime, D odd 3<=D<=q/2; no prime-P cutoff.
The large-prime proof assumes P>=10^8 and P>=80H. For every reduced
quotient s>=7 it needs P>T1,T2 and, only if L=0, P>T3. If an absolute
lower bound on P does not give the strict inequality, the largest-prime
coefficient contrast forces P>=B/E, and we check B>E*T exactly.
"""
from math import isqrt

LIMIT = 4999

def prime(q):
    return q >= 2 and all(q % d for d in range(2, isqrt(q)+1))

def omega(d):
    ans = 0
    for p in range(3, isqrt(d)+1, 2):
        if d % p == 0:
            ans += 1
            while d % p == 0:
                d //= p
    return ans + (d > 1)

def row(n):
    a = [1]
    for i in range(1, n//2+1):
        a.append(a[-1]*(n-i+1)//i)
    return a

def binom(a, n, k):
    return 0 if k < 0 or k > n else a[min(k,n-k)]

def main():
    profiles = sizes = absolute = contrast = zero_l = 0
    minratio = None
    for q in range(7, LIMIT//3+1, 2):
        if not prime(q):
            continue
        N = q
        while 3*N <= LIMIT:
            for D in range(3, min(q//2,LIMIT//N)+1,2):
                H = D*N
                M = H//q
                profiles += 1
                mdelta = 3*(D-1)*2**(omega(D)-1)
                b, r3, rq, r3q = (row(H-2), row(H//3), row(M), row(H//(3*q)))
                rd, re, rqm1, rqm2 = row(N-1), row(N//q-1), row(M-1), row(M-2)
                for s in range(7,(H-1)//2+1):
                    sizes += 1
                    B = binom(b,H-2,s-1)
                    U3 = binom(r3,H//3,s//3)
                    Uq = binom(rq,M,s//q)
                    U3q = binom(r3q,H//(3*q),s//(3*q))
                    E = 2*D*D*U3+(N-1)*Uq+6*D*D*N*U3q
                    j,h = divmod(s,q)
                    ue = binom(re,N//q-1,s//(D*q))
                    L = -h*binom(rqm1,M-1,j)+(q-1)*binom(rqm2,M-2,j-1)
                    T1 = 4*(q-1)*ue*ue*mdelta*mdelta
                    T2 = (q*q//4)*L*L
                    T3 = 0
                    if L == 0:
                        zero_l += 1
                        T3 = binom(rd,N-1,s//D)+(N-1)*ue
                    T = max(T1,T2,T3)
                    if T < max(10**8,80*H):
                        absolute += 1
                    else:
                        assert B > E*T, (H,D,q,N,s,B,E,T)
                        contrast += 1
                        ratio = B//(E*T)
                        if minratio is None or ratio < minratio[0]:
                            minratio = (ratio,H,D,q,N,s)
            N *= q
    print('H_max',LIMIT,'profiles',profiles,'sizes',sizes,'L_zero',zero_l)
    print('absolute',absolute,'contrast',contrast,'min_floor_ratio',minratio)
    assert sizes == absolute+contrast

if __name__ == '__main__':
    main()
