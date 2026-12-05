#!/usr/bin/env python3
"""Exact diagnostics for the unit-tail high-mark recurrence (not its proof)."""
from random import Random
from math import comb


def marked_det(heights, e):
    """All coefficients of det((1+k*t)*e[k]), subset determinant DP."""
    w = len(heights)
    dp = {0: [1] + [0]*w}
    for i, b in enumerate(heights):
        nxt = {}
        for used, f in dp.items():
            for j in range(w):
                k = b+j-i
                if used >> j & 1 or k < 0 or k >= len(e) or not e[k]:
                    continue
                sign = (-1)**((used >> (j+1)).bit_count())
                g = nxt.setdefault(used | (1 << j), [0]*(w+1))
                for r in range(i+1):
                    g[r] += sign*e[k]*f[r]
                    g[r+1] += sign*k*e[k]*f[r]
        dp = nxt
    return dp.get((1 << w)-1, [0]*(w+1))


def power_sums(e, H):
    # P = -z F'/F, F = sum (-1)^n e_n z^n.
    p = [0]*(H+1)
    for n in range(1, H+1):
        p[n] = (-1)**(n+1)*n*e[n]
        p[n] -= sum((-1)**j*e[j]*p[n-j] for j in range(1,n))
    return p


def test(core, e, H):
    m = len(core)
    arr = [marked_det(core+(1,)*h, e) for h in range(H+1)]
    p = power_sums(e, H)
    count = 0
    for h in range(H+1):
        for r in range(m+1, m+h+1):
            rhs = sum(p[n]*arr[h-n][r-1]
                      for n in range(1,h+1) if r-1 < len(arr[h-n]))
            assert arr[h][r] == rhs, (core,h,r,e,arr[h][r],rhs)
            count += 1
    return count


def main():
    rng = Random(20261205)
    tests = identities = 0
    for m in range(1,5):
        for _ in range(100):
            core = tuple(sorted((rng.randrange(2,7) for _ in range(m)),reverse=True))
            e = [1]+[rng.randrange(-7,8) for _ in range(18)]
            identities += test(core,e,5)
            tests += 1
            # Genuine elementary values, then zero to three affine factors.
            xs = [rng.randrange(1,6) for _ in range(rng.randrange(2,9))]
            e = [1]+[0]*18
            for x in xs:
                for k in range(18,0,-1):
                    e[k] += x*e[k-1]
            for _ in range(rng.randrange(4)):
                t = rng.randrange(0,6)
                e = [v*(1+k*t) for k,v in enumerate(e)]
            identities += test(core,e,5)
            tests += 1
    print(f'PASS: {tests} exact core/specialization cases, {identities} recurrence identities')


if __name__ == '__main__':
    main()
