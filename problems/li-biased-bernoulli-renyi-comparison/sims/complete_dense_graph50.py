#!/usr/bin/env python3
"""Exact certificate for the complete/dense graph incidence theorem of Agent 50.

All acceptance checks use integers. The finite Bessel-integral bounds use
rounded dyadic Taylor polynomials, positive series, monotonicity and a
rigorous Gaussian tail; see the linked proof for the unbounded ranges.
"""
from math import comb
from functools import lru_cache
from collections import Counter

P = 2048
Q = 1 << P

def ceildiv(a, b):
    return (a + b - 1) // b

def exp_neg_upper(num, den):
    """Integer U with exp(-num/den) <= U/Q via lower Taylor polynomial."""
    assert num >= 0 and den > 0
    term = total = Q
    for j in range(1, 257):
        term = term * num // (den * j)
        total += term
        if term == 0:
            break
    return ceildiv(Q * Q, total)

def h_upper(k):
    """Upper bound for exp(-k/16) I_0(k/16), scaled by Q."""
    term = total = Q
    K = ceildiv(k, 16) + 40
    for j in range(1, K + 1):
        term = ceildiv(term * k * k, 1024 * j * j)
        total += term
    # True subsequent term ratios are <=1/4; tail <= last term/3.
    assert 4 * k * k <= 1024 * (K + 1)**2
    total += ceildiv(term, 3)
    return min(Q, ceildiv(total * exp_neg_upper(k, 16), Q))

def verify_integrals():
    max_n = 255
    max_k = 8 * max_n + 256
    V = [h_upper(k) for k in range(max_k)]
    E1 = [exp_neg_upper(k*k, 128) for k in range(max_k + 1)]
    E34 = [exp_neg_upper(k*k, 96) for k in range(max_k + 1)]
    power = [Q] * max_k
    checked = 0
    for n in range(1, max_n + 1):
        for k in range(max_k):
            power[k] = ceildiv(power[k] * V[k], Q)
        for b, c, E, lo, hi in [(1, 1, E1, 12, 127),
                                  (3, 4, E34, 32, 255)]:
            if not lo <= n <= hi:
                continue
            # beta=b/c, truncation R=n/2+16, center beta*n/4.
            Rk = 8*n + 256
            center = 4*b*n//c
            assert center*c == 4*b*n
            total = 0
            for k in range(Rk):
                d = max(k-center, center-k-1, 0)
                total += c*(2*k+1)*E[d]*power[k]
            # Exact denominator and upward Gaussian tail.
            D = 128*b*Q*Q
            T = c*(Rk-center)**2//(128*b)
            total += ceildiv(2*D, 1 << T)
            F_upper = 2*(n+1)**(n-2)
            assert total*total*F_upper <= D*D, (b,c,n)
            checked += 1
    assert checked == 340
    print("Bessel integral inequalities:", checked, "PASS")
    # Endpoint rational inequalities for both unbounded analytic tails.
    assert 6*10**6*2**128 < 3**128
    assert 6*9000**2*8**256 < 9**256
    print("Unbounded endpoint gates: 2 PASS")

@lru_cache(None)
def tour_count(scores):
    """Exact orientation count for a fixed (sorted) target score tuple."""
    n = len(scores)
    if n == 0:
        return 1
    if sum(scores) != n*(n-1)//2 or scores[0] < 0 or scores[-1] >= n:
        return 0
    s = scores[0]
    groups = list(Counter(scores[1:]).items())
    def rec(j, left, out, mult):
        if j == len(groups):
            return mult*tour_count(tuple(sorted(out))) if left == 0 else 0
        b, c = groups[j]
        ans = 0
        for t in range(min(c,left)+1):
            if t and b == 0:
                continue
            if c-t and b == n-1:
                continue
            ans += rec(j+1, left-t, out+[b-1]*t+[b]*(c-t), mult*comb(c,t))
        return ans
    return rec(0, n-1-s, [], 1)

def verify_small():
    F = [1]
    for n in range(1,12):
        F.append(sum(comb(n-1,s-1)*(1 if s==1 else s**(s-2))*F[n-s]
                     for s in range(1,n+1)))
        s = (n-1)//2
        scores = tuple([s]*n if n%2 else [s]*(n//2)+[s+1]*(n//2))
        peak = tour_count(scores)
        assert F[n]*peak*peak <= 2**(n*(n-1)), n
        print("n =", n, "forests =", F[n], "balanced coefficient =", peak, "PASS")

if __name__ == "__main__":
    verify_small()
    verify_integrals()
