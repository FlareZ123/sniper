#!/usr/bin/env python3
"""Exact small-order diagnostic for the Poisson occupancy expansion.
Uses A11's integer rational unit weights; no numerical fitting.
"""
from fractions import Fraction as Q
from math import comb, factorial
from collections import defaultdict


def weights(r):
    n, R = 2*r+1, r*(r+1)
    den = 12*n*R*R
    E = []
    for i in range(-r, r+1):
        for j in range(-r, r+1):
            k = -i-j
            if not -r <= k <= r:
                continue
            a, b, v = sorted(map(abs, (i,j,k)))
            w = a*b
            N = (2*R*(r-1)*(r+2)+2*n*(3*R+2)*v+21*R*v*v
                 -6*n*v**3+6*(n*v-R)*w)
            assert N > 0
            E.append((i+r,j+r,k+r,N))
    for c in range(3):
        for i in range(n):
            assert sum(e[3] for e in E if e[c]==i) == den
    return n,den,E


def matching_coeff(n, den, E, cap):
    rows = [[] for _ in range(n)]
    for i,j,k,w in E:
        rows[i].append((1<<j,1<<k,w))
    dp = {(0,0): 1}
    for row in rows:
        new = defaultdict(int,dp)
        for (u,v),w in dp.items():
            if u.bit_count() >= cap:
                continue
            for b,c,a in row:
                if not (u&b or v&c):
                    new[u|b,v|c] += w*a
        dp = new
    ans = [0]*(cap+1)
    for (u,v),w in dp.items():
        ans[u.bit_count()] += w
    return [Q(w,den**k) for k,w in enumerate(ans)]


def mul(A,B,cap):
    return [sum((A[j]*B[k-j] for j in range(k+1)
                 if j<len(A) and k-j<len(B)),Q(0)) for k in range(cap+1)]


def direct_expansion(n,W,cap):
    # F = exp(2nt) sum W_k t^k (1-t)^(3(n-k))
    P = [Q(0)]*(cap+1)
    for k,w in enumerate(W):
        for j in range(cap-k+1):
            if j <= 3*(n-k):
                P[k+j] += w*(-1)**j*comb(3*(n-k),j)
    return mul(P,[Q((2*n)**j,factorial(j)) for j in range(cap+1)],cap)


def mm(A,B):
    return [[sum(a*b for a,b in zip(row,col)) for col in zip(*B)] for row in A]


def cycle_prediction(n,den,E,cap):
    # Symmetric A11 weights: T has three diagonal-zero K blocks.
    K=[[0]*n for _ in range(n)]
    for i,j,k,w in E: K[i][j]=w
    assert K == list(map(list,zip(*K)))
    S=Q(sum(w*w for *_,w in E),den**2)
    B=K
    L=[Q(0)]*(cap+1)
    for j in range(2,cap+1):
        B=mm(B,K)
        tr=Q(sum(B[i][i] for i in range(n)),den**j)
        L[j]=Q((-1)**j*(2**j+2*(-1)**j),2*j)*tr
    L[2]-=S/2
    F=[Q(1)]
    for k in range(1,cap+1):
        F.append(sum(j*L[j]*F[k-j] for j in range(1,k+1))/k)
    return S,F


def lattice_check(r):
    # Every adjacent difference in a part is equivalent to the slope at 0
    # of another part using two literal edges with the same third coordinate.
    for a in range(-r,r):
        for p,q in ((0,1),(1,0),(2,1)):
            h=3-p-q
            e=[0]*3; f=[0]*3
            e[p],e[q],e[h]=a+1,0,-a-1
            f[p],f[q],f[h]=a,1,-a-1
            assert all(-r<=x<=r for x in e+f) and sum(e)==sum(f)==0
    n=2*r+1
    assert 3*sum(i*i for i in range(-r,r+1))==n*r*(r+1)


def main():
    for r in range(1,200): lattice_check(r)
    for r in (2,3,4,5):
        n,den,E=weights(r)
        cap=4
        W=matching_coeff(n,den,E,cap)
        F=direct_expansion(n,W,cap)
        S,G=cycle_prediction(n,den,E,cap)
        assert F[:3]==G[:3]==[Q(1),Q(0),S]
        # All three quantities remain exact rationals; floats only displayed.
        print(n,len(E),"S",float(S),"c3 discrepancy",float(F[3]-G[3]),
              "c4 discrepancy",float(F[4]-G[4]))
    print("PASS: literal lattice pairs through r=199; exact t^0,t^1,t^2; t^3,t^4 diagnostic")

if __name__=='__main__': main()
