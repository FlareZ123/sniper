#!/usr/bin/env python3
"""Exact robust sign-score certificate for bounded integer geometric blocks.
Run without -O. No float, no conditional renormalization, no sampling.
"""
from itertools import combinations_with_replacement
from math import gcd, isqrt
from fractions import Fraction
import argparse

def law(coefficients, L):
    # X in {-1,...,L}, weight 2**(L-X), denominator 2**(L+2).
    # All omitted outcomes have nonnegative contribution to the lower score.
    p = [1]
    lo = 0
    for c in coefficients:
        k = abs(c)
        q = [0] * (len(p) + k * (L + 1))
        if c < 0:
            p = p[::-1]
            lo = -lo - len(p) + 1
        for i in range(len(q)):
            t = (p[i] << (L + 2)) if i < len(p) else 0
            if i >= k:
                t += q[i - k]
            j = i - k * (L + 2)
            if 0 <= j < len(p):
                t -= p[j]
            assert t >= 0 and t % 2 == 0
            q[i] = t // 2
        lo -= k
        p = q
        if c < 0:
            p = p[::-1]
            lo = -lo - len(p) + 1
    den = 1 << ((L + 2) * len(coefficients))
    assert sum(p) == ((1 << (L + 2)) - 1) ** len(coefficients)
    return lo, p, den

def minimum(coefficients, L):
    lo, p, den = law(coefficients, L)
    cum = [0]
    for w in p:
        cum.append(cum[-1] + w)
    total = cum[-1]
    def F(j):
        return cum[max(0, min(len(p), j - lo + 1))]
    def pm(j):
        return p[j-lo] if lo <= j < lo+len(p) else 0
    variance = 2 * sum(c*c for c in coefficients)
    H = isqrt(3 * variance) + 1
    best = Fraction(3, 8)
    witness = None
    for h in range(H + 1):
        z = min(pm(h), pm(-h))
        positive = 2 * total - F(h) - F(-h)
        negative = F(h-1) + F(-h-1)
        for sg, mass in ((1, positive), (-1, negative)):
            val = Fraction(3 * mass + 2*z, 6*den)
            if val < best:
                best, witness = val, (h, sg)
    return best, witness

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--bound', type=int, default=6)
    ap.add_argument('--size', type=int, default=6)
    ap.add_argument('--cap', type=int, default=28)
    args = ap.parse_args()
    assert args.bound >= 1 and args.size >= 2 and args.cap >= 1
    alphabet = [i for i in range(-args.bound, args.bound+1) if i]
    target = Fraction(1,3) + Fraction(1,400)
    for k in range(2, args.size+1):
        best, witness, n = Fraction(1), None, 0
        for cs in combinations_with_replacement(alphabet, k):
            if gcd(*cs) != 1 or tuple(sorted(-c for c in cs)) < cs:
                continue
            n += 1
            r, w = minimum(cs, args.cap)
            assert r >= target, (cs, r, w)
            if r < best:
                best, witness = r, (cs, w)
        print(f'k={k} patterns={n} minimum={best} witness={witness}', flush=True)
    print('PASS', flush=True)

if __name__ == '__main__':
    main()
