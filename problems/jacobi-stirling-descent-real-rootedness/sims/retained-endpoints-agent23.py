#!/usr/bin/env python3
"""Exact certificates for retained-endpoints-agent23.md; standard library only."""
from fractions import Fraction as Q
from math import comb


def T(f, m):
    # T_(m+1) in the x variable.
    return [(r+1)*(f[r] if r < len(f) else 0)
            + (r+m)*f[r-1]*(r > 0) for r in range(len(f)+1)]


def H(k, J):
    f = [1]
    for m in range(1, k+1):
        if m > 1:
            f = T(f, m)
        if m in J:
            f = T(f, m)
    return f


def bezout(f, g):
    d = len(f)-1
    assert len(g) == len(f)
    B = [[0]*d for _ in range(d)]
    for i in range(d-1, -1, -1):
        for j in range(d):
            B[i][j] = (g[i+1]*f[j]-f[i+1]*g[j]
                       + (B[i+1][j-1] if i+1 < d and j else 0))
    assert all(B[i][j] == B[j][i] for i in range(d) for j in range(d))
    return B


def bareiss_first_nonpositive(A):
    p = 1
    n = len(A)
    for i in range(n):
        x = A[i][i]
        if x <= 0:
            return i+1, x
        for j in range(i+1, n):
            for k in range(j, n):
                z, r = divmod(x*A[j][k]-A[j][i]*A[i][k], p)
                assert r == 0
                A[j][k] = A[k][j] = z
        p = x
    return None, p


def jet(f, x):
    v = d = e = Q(0)
    for a in reversed(f):
        e = e*x + 2*d
        d = d*x + v
        v = v*x + a
    return v, d, e


def touchard_table(n):
    S = [[1]]
    for r in range(1, n+1):
        prev = S[-1]
        S.append([(prev[h-1] if h else 0)
                  + h*(prev[h] if h < len(prev) else 0) for h in range(r+1)])
    return S


def peval(f, x):
    out = Q(0)
    for a in reversed(f):
        out = out*x + a
    return out


def poisson_eval_at_N(N):
    p = [Q(0), Q(0), Q(0), Q(1,360), Q(1,432), -Q(1,24),
         Q(31,432), -Q(2,45), Q(1,108)]
    for m in range(1, 21):
        a = sum(r*r for r in range(1,m))
        b = sum(r**4 for r in range(1,m))
        assert peval(p,m) == Q(m*m*(a*a-b),12)
    shifted = [sum(p[r]*comb(r,h)*N**(r-h) for r in range(h,len(p)))
               for h in range(len(p))]
    S = touchard_table(8)
    return sum(a*peval(t,-N) for a,t in zip(shifted,S))


def check_power_sums():
    from itertools import combinations
    nchecks = 0
    for k in range(1,8):
        for j in range(min(3,k)+1):
            for J in combinations(range(1,k+1),j):
                f = [1]
                for m in range(1,k+1):
                    for _ in range((m>1)+(m in J)):
                        v,d,e = jet(f,Q(-1))
                        p1,p2 = -d/v,(d/v)**2-e/v
                        f = T(f,m)
                        v,d,e = jet(f,Q(-1))
                        pp1,pp2 = -d/v,(d/v)**2-e/v
                        assert pp1 == Q(m+1,m)*(p1+1)
                        assert pp2 == Q(m+2,m)*(p2+1)+((p1+1)/m)**2
                        nchecks += 1
    return nchecks


def main():
    for k in range(4,29):
        f,g = H(k,{1,2,3}),H(k,{k-2,k-1,k})
        bad,det = bareiss_first_nonpositive(bezout(f,g))
        if k<28:
            assert bad is None
        else:
            assert bad == 30 and det < 0
    f,g = H(28,{1,2,3}),H(28,{26,27,28})
    P = [273*a+b for a,b in zip(f,g)]
    v,d,e = jet(P,Q(-87983,100000))
    assert d*d-v*e < 0
    for N in range(3,30):
        assert poisson_eval_at_N(N) == Q(N*N*(2100*N*N-2045*N-6),2160)
    assert poisson_eval_at_N(3) == Q(4253,80)
    print('Exact: 24 strict Bezout tests k=4..27; k=28 first negative pivot 30;')
    print('273:1 Laguerre witness; 27 exact Poisson moment identities;')
    print(check_power_sums(), 'exact power-sum recurrence tests; all passed.')


if __name__ == '__main__':
    main()
