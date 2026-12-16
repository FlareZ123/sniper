#!/usr/bin/env python3
"""Exact finite diagnostics for MO 514047 (not the asymptotic proof)."""
from fractions import Fraction
from math import isqrt


def primes(k):
    out = []
    n = 3
    while len(out) < k:
        if all(n % d for d in range(3, isqrt(n) + 1, 2)):
            out.append(n)
        n += 2
    return out


def coeff(c, n):
    return c[n] if 0 <= n < len(c) else 0


def dp_local(a):
    """Suffix coefficient recurrence, grouping d by number of forced primes."""
    T = sum(a)
    n = T // 2
    pref = [0]
    for q in a:
        pref.append(pref[-1] + q)
    k = len(a)
    c = [1]
    lm = 0
    for j in range(k, -1, -1):
        lo = 1 if j == 0 else (a[j-1] + 1) // 2
        hi = (a[j] - 1) // 2 if j < k else max(n, T-n)
        for d in range(lo, hi + 1):
            lm += coeff(c, n+d) + coeff(c, n-d-pref[j])
        if j == 0:
            lm += coeff(c, n)
            best = min(abs(m-n) for m,x in enumerate(c) if x)
            deg = sum(x for m,x in enumerate(c) if abs(m-n) == best)
            return lm, deg
        q = a[j-1]
        c.extend([0]*q)
        for m in range(len(c)-1, q-1, -1):
            c[m] += c[m-q]
    raise AssertionError


def brute(a):
    """Independently enumerate each subset and every one-element flip."""
    n = sum(a)//2
    sums = [0]*(1 << len(a))
    for mask in range(1,len(sums)):
        low = mask & -mask
        sums[mask] = sums[mask-low] + a[low.bit_length()-1]
    E = [abs(m-n) for m in sums]
    lm = sum(all(e < E[mask ^ (1 << i)] for i in range(len(a)))
             for mask,e in enumerate(E))
    best = min(E)
    return lm,E.count(best)


def constants(a):
    gamma = sum((Fraction(p,2**i) for i,p in enumerate(a,1)),Fraction(0))
    C = Fraction(0)
    A = B = 0
    for j,q in enumerate(a):
        lo = 1 if j == 0 else (a[j-1]+1)//2
        hi = (q-1)//2
        for d in range(lo,hi+1):
            C += Fraction((2*d+A)**2-B,4*2**j)
        A += q
        B += q*q
    return gamma,C


if __name__ == "__main__":
    p = primes(300)
    reported_lm = [1,2,2,2,6,10,14,22,44,66,113,214,353,628,1190,2138]
    reported_deg = [1,2,1,2,1,2,3,4,8,14,22,38,70,126,218,394]
    for k in range(1,17):
        x = dp_local(p[:k])
        assert x == brute(p[:k]) == (reported_lm[k-1],reported_deg[k-1]), (k,x)
    print("exhaustive and source counts k=1..16 PASS")
    gamma,C = constants(p)
    print("300-prime truncation Gamma,C:",float(gamma),float(C))
    for k in (20,40,80,120):
        lm,deg = dp_local(p[:k])
        V = Fraction(sum(q*q for q in p[:k]),4)
        rat = Fraction(lm,deg)
        print(k,lm,deg,float(rat),float(V*(rat-gamma)))
