#!/usr/bin/env python3
"""Exact replay of reverse-deletion partial TP2 results (Agent41).
Finite tests corroborate the analytic proof, not a substitute for it.
"""
from fractions import Fraction as F
from collections import defaultdict


def C(n, k, r, u):
    z = r + 2
    return max(F(0), min(F(z, z - 1) * (1 - F(k*z, u)),
                         F(z*(n-k), n*(r+1)+k)))


def rank0_limit(n, k):
    return F((n+1)*(n+k), (n+k-1)*(3*n-k))


def hazard(n, a, t):
    M = t - n + 2
    return F(M)*(1-a)**2 / ((n-1)*a+M*(1-a))


def norm(x, r, k):
    return sum(sorted((r,)+tuple(x), reverse=True)[:k])


def masses(weights, k, r, T, silent=False):
    """Integer weighted-word sums. Literal norm, not the derived alpha/beta."""
    n = len(weights) - int(silent)
    Q = sum(weights)
    active = weights[1:] if silent else weights
    state = {(0,)*n: 1}
    result = []
    states = 0
    for t in range(T+1):
        A = B = D = 0
        nxt = defaultdict(int)
        for x, w in state.items():
            base = norm(x, r+1, k)
            if norm(x, r, k) == base-1:
                D += w
            if silent:
                d = norm(x,r,k)-base
                if d == -1: B += w*weights[0]
                nxt[x] += w*weights[0]
            for i, p in enumerate(active):
                y = x[:i]+(x[i]+1,)+x[i+1:]
                d = norm(y,r,k)-base
                assert d in (-1,0,1)
                if d == 1: A += w*p
                if d == -1: B += w*p
                nxt[y] += w*p
            states += 1
        assert sum(state.values()) == Q**t
        result.append((A,B,D))
        state = nxt
    return result, states


def verify():
    scalar = 0
    for n,a in [(4,F(19,40)), (5,F(5,12)), (6,F(19,50))]:
        for u in range(8,2*n+3):
            M = u-n+1
            assert 2*u*M*(1-a)**2 >= 3*(u-6)*a*((n-1)+M*(1-a))
            assert hazard(n,a,u-1) >= C(n,2,1,u)/(1+C(n,2,1,u))
            scalar += 1
        for t in range(7,101):
            assert hazard(n,a,t) >= C(n,2,1,t+1)/(1+C(n,2,1,t+1))
            scalar += 1
    for n in range(3,31):
        for k in range(2,n):
            for u in range(2*k+1,4*n+1):
                assert rank0_limit(n,k)*F(u-1,u-k+1) <= 1/(1+C(n,k,0,u))
                scalar += 1
    # Unequal rational vectors, including cases beyond the crude max-rate
    # growth bound. Positive rates only, after deleting zero coordinates.
    configs = [
        ((19,7,7,7),2,1), ((9,8,2,1),2,1),
        ((10,5,4,3,2),2,1), ((5,4,1,1,1),2,1),
        ((19,10,8,7,5,1),2,1), ((7,6,3,2,1,1),2,1),
        ((4,3,2,2),3,0), ((5,2,2,2),3,0),
        ((6,4,3,3,2),3,0), ((21,20,20,20,19),4,0),
        ((4,3,3,3,2,2),3,0), ((7,6,6,6,6,5),4,0),
    ]
    checks = states = 0
    for w,k,r in configs:
        Q,n = sum(w),len(w)
        a = F(max(w),Q)
        rho = F(sum(sorted(w,reverse=True)[:k-1]),Q)
        if r==1:
            assert a <= {4:F(19,40),5:F(5,12),6:F(19,50)}[n]
        else:
            assert rho <= rank0_limit(n,k), (w,k,r,rho,rank0_limit(n,k))
        seq,num = masses(w,k,r,15)
        states += num
        for t in range(15):
            A,B,D = seq[t]; A1,B1,D1 = seq[t+1]
            assert A1*(1+C(n,k,r,t+1)) >= Q*A
            assert A1*B >= A*B1
            assert A1*D >= A*D1
            if r==1 and t>=7:
                lam = 1-hazard(n,a,t)
                assert B1 <= Q*lam*B
                assert D1 <= Q*lam*D
            if r==0 and t>=2*k:
                assert D1 <= Q*rho*F(t,t-k+2)*D
            checks += 1
        # Direct literal source check with a positive silent category.
        seq,num = masses((3,)+w,k,r,10,True)
        states += num
        for t in range(10):
            assert seq[t+1][0]*seq[t][1] >= seq[t][0]*seq[t+1][1]
            checks += 1
    print(f'PASS: {scalar} exact scalar comparisons; {checks} literal adjacent comparisons; {states} count states')


if __name__ == '__main__':
    verify()
