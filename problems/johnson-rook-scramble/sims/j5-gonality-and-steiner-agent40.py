#!/usr/bin/env python3
"""Exact arithmetic for the rank-five and perfect-packing gonality theorems.
A is an externally published packing lower bound (not assumed optimal).
All bounds and comparisons use integers or fractions.
"""
from fractions import Fraction as F
from math import comb


def burned(n, k, A):
    N, d, l = comb(n, k), k*(n-k), n-k+1
    m = N-A
    lim = (m-1)//(n-2)
    U = [[0]*(l+1) for _ in range(lim+1)]
    for a in range(1, lim+1):
        for c in range(2, l+1):
            if c > a:
                U[a][c] = U[a][c-1]
                continue
            z = min(comb(a, 2), k*(c-1)*a//2)
            if c >= 3:
                z = min(z, comb(c, 2)+2*(a-c)+U[a-c][c])
            U[a][c] = max(U[a][c-1], z)
    return max(a for a in range(1, lim+1)
               if d*a-2*U[a][l] <= m and n*a*(N-a) <= m*N)


def shell_coeff(n, k, s, j):
    l = n-k+1
    p = min(k, (l-1)//2)
    T = F(p, k)
    for i in range(1, j+1):
        ci = i*(i+1)
        z = F(1) if i == 1 else i+F(ci, l-i)
        T = (ci*T+z)/(ci-1)
    M = comb(k-1, j)*comb(l, j+1)
    assert M > s
    return F(k, l)*T/(1-F(s, M))


def linear_coeff(n, k, s, K):
    l = n-k+1
    p = min(k, (l-1)//2)
    L = min(K*(l-b)+max(0, (k-1)*comb(b, 2)+b-s)
            for b in range(2, min(l,s)+1))
    return F(p*K+comb(k,2)*(l-1), L)


def feasible(n, k, s, e, b):
    l = n-k+1
    M = [comb(k-1,i)*comb(l,i+1) for i in range(k)]
    e -= (b-1)*(l-b)
    if e < 0:
        return False
    bi = max(0, (k-1)*comb(b,2)-e)
    total = b+bi
    if total>s or bi>M[1]:
        return False
    for i in range(2,k):
        ci = i*(i+1)
        num = ci*M[i]*bi-(M[i]+e)*M[i-1]
        den = (ci-1)*M[i-1]
        bi = max(0,(num+den-1)//den)
        total += bi
        if total>s or bi>M[i]:
            return False
    return True


def close(n,k,A,s,c):
    l, N = n-k+1, comb(n,k)
    p = min(k, (l-1)//2)
    history = []
    while True:
        assert c < k
        if c < 1:
            return history
        e = int(k*(F(N,l)-A)/(k-c))
        b = max((b for b in range(2,min(l,s)+1)
                 if feasible(n,k,s,e,b)), default=0)
        history.append((e,b))
        if e == 0 or b == 0 or l-b >= p:
            return history
        assert b < l
        nc = min(c,F(p,l-b))
        assert nc < c
        c = nc


# Brouwer A(n,4,5) packing lower bounds, retrieved 2026-12-01.
A5 = [36,66,80,123,169,242,322,444,544,692,874,1113,1386,1771,
      1920,2380,2816,3456,3718,4423]
for n,A in enumerate(A5,10):
    s = burned(n,5,A)
    c = linear_coeff(n,5,s,{10:17,11:21}[n]) if n<=11 else shell_coeff(n,5,s,2 if n<=21 else 3)
    print(n,A,s,c,close(n,5,A,s,c))
assert shell_coeff(30,5,F(comb(30,5),28),3) == F(1198800,1203631) < 1

# All ranks k>=6: coefficient strictly less than k, independent of A.
# Remaining infinite regimes are bounded analytically in the proof.
H = lambda r: sum((F(1,i) for i in range(1,r+1)),F(0))
T = lambda k: 4+H(k-2)+2*H(k-1)
assert T(33) < F(33,2)-F(1,32)
assert T(6) < 12
best = (F(0),None)
for k in range(6,33):
    for n in range(2*k,4*k):
        N,l = comb(n,k),n-k+1
        s = F(N,n-2)
        c = min(shell_coeff(n,k,s,j) for j in range(1,k)
                if comb(k-1,j)*comb(l,j+1)>s)
        assert c < k
        if c/k > best[0]:
            best = (c/k,(k,n))
assert best == (F(95,161),(6,12)), best
print('all finite rank-five and general coefficient checks passed; maximum c/k =',best)
