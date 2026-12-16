#!/usr/bin/env python3
"""Unconditional linear divisor-sum algorithm for odd-tadpole lower DDD.

Uses the four-family classification in odd-closed-lower-agent17.md.
No prime-gap hypothesis. --check independently enumerates high progressions
and all possible larger cycle cosets, and replays the prior graph checker
when its companion is available.
"""
from math import isqrt
from functools import lru_cache
import argparse


def spf_table(n):
    """Linear sieve: each composite is marked exactly once."""
    spf = [0] * (n + 1)
    spf[1] = 1
    primes = []
    for i in range(2, n + 1):
        if not spf[i]:
            spf[i] = i
            primes.append(i)
        for p in primes:
            if p > spf[i] or i * p > n:
                break
            spf[i * p] = p
    return spf


def largest_proper(x, spf):
    return x // spf[x]


def second_prime(x, spf):
    p = spf[x]
    while x % p == 0:
        x //= p
    return spf[x] if x > 1 else 0


def divisors_from_spf(x, spf):
    ds = [1]
    while x > 1:
        p = spf[x]
        old = ds[:]
        power = 1
        while x % p == 0:
            power *= p
            x //= p
            ds.extend(d * power for d in old)
    return ds


def oddceil(x):
    return x + (x % 2 == 0)


def high_tail_min(g, y, spf, branch=None):
    """Exact high-family minimum, or None, with (tail_size,j,u,q) witness.

    J=largest proper divisor, j0=(J-1)//2, e0=h+j0+2.
    Valid only 0<=y=n-e0<=(J-3)//2. The optional branch selects
    r=j-j0=0 or r>=1 for independent tests.
    """
    J = largest_proper(g, spf)
    assert J >= 3 and 0 <= y <= (J - 3) // 2
    s = second_prime(g, spf)
    H = g // s if s else 0
    best = None
    for q in range(3, J + 2 * y + 1, 2):
        u0 = (largest_proper(q, spf) - 1) // 2
        if 2 * u0 > y:
            continue
        # r=0: L=J+2u, and e=e0+2u.
        if branch != 1:
            lo = max(J + 2 * u0, q)
            hi = min(J + 2 * (y // 2), J + q - 3)
            if H:
                # Exclude every larger coset by at least one of the three
                # monotone thresholds / residue conditions in the proof.
                a = max(lo, 2 * H - 1)
                b = max(lo, H + q - 1)
                delta = J - H
                c = lo if lo % q < delta else oddceil(lo + q - lo % q)
                L = min(a, b, c)
            else:
                L = lo
            if L <= hi:
                cand = (1 + L // q, (J - 1) // 2, (L - J) // 2, q)
                if best is None or cand < best:
                    best = cand
        # r>=1: fix u=u0 without loss, retain L=J+2r+2u.
        if branch != 0 and y >= 2 * u0 + 1:
            lo = max(J + 2 * u0 + 2, q)
            hi = J + 2 * y - 2 * u0
            a = max(lo, J + q - 1)
            b = max(lo, oddceil((1 + (J + 2 * u0) // q) * q))
            L = min(a, b)
            if L <= hi:
                r = (L - J - 2 * u0) // 2
                cand = (1 + L // q, (J - 1) // 2 + r, u0, q)
                if best is None or cand < best:
                    best = cand
    return best


def contribution(m, n, g, spf):
    """Minimum size for an exact nonzero cycle modulus g, n<m."""
    h = m // 2
    K = m // g
    J = largest_proper(g, spf)
    if J == 1:
        return K + (n >= h)
    j0 = (J - 1) // 2
    if n <= h - j0 and not second_prime(g, spf):
        return K
    if n < h - (g - 5) // 2:
        return None
    if n <= h - j0:
        return K + 1
    if n <= h + j0 + 1:
        return K + min(n - h + j0, J - 1)
    if n >= h + J + 1:
        return K + 1
    y = n - (h + j0 + 2)
    cand = high_tail_min(g, y, spf)
    return K + min(J - 1, cand[0] if cand is not None else J - 1)


def lower_number(m, n, spf=None):
    """Exact dd_D(T(m,n)) for odd m>=3 and n>=1."""
    if m < 3 or not m % 2 or n < 1:
        raise ValueError('require odd m>=3 and n>=1')
    if spf is None:
        spf = spf_table(m)
    h = m // 2
    G = largest_proper(m, spf)
    if G == 1:
        return 1 if n < h else 2
    if n >= h + G + 1:
        return 2
    best = n + 1
    for g in divisors_from_spf(m, spf):
        if g == 1 or m // g >= best:
            continue
        v = contribution(m, n, g, spf)
        if v is not None:
            best = min(best, v)
    return best


# Independent reference: explicitly enumerate (j,e,q) and reconstruct
# reflected larger-coset cutoffs. No optimized threshold or r/u reduction.
@lru_cache(None)
def trial_divisors(x):
    ds = set()
    for d in range(1, isqrt(x) + 1):
        if x % d == 0:
            ds.update((d, x // d))
    return tuple(sorted(ds))


def allowed(t, l, d, cap):
    return t >= l and (t < d or (t <= cap and (t - d) % 2 == 1))


def reference_profiles(g):
    J = trial_divisors(g)[-2]
    if J == 1:
        return None
    h = g // 2
    j0 = (J - 1) // 2
    e0 = h + j0 + 2
    end = h + J
    profiles = [[None] * (end - e0 + 1) for _ in range(2)]
    for j in range(1, min((g - 3) // 2, J - 2) + 1):
        c = (g - 1) // 2 - j
        l, d = h - j + 1, h + j + 1
        ext = []
        for gp in trial_divisors(g)[1:-1]:
            cp = min(c % gp, (-c) % gp)
            if cp:
                jp = (gp - 1) // 2 - cp
                lp = h - jp + 1 if jp else h
                dp = h + jp + 1
                ext.append((lp, dp, dp + gp - 2))
        for e in range(d + 1, min(end, d + g - 2) + 1, 2):
            theta = e - d + 2
            for q in range(theta, e - l + 1, 2):
                if trial_divisors(q)[-2] >= theta:
                    continue
                k = (e - l) // q
                x, b = e - k * q, e - q
                if any(x >= ll and allowed(e, ll, dd, cc) and allowed(b, ll, dd, cc)
                       for ll, dd, cc in ext):
                    continue
                if j < j0 or e < e0:
                    raise RuntimeError(('unexpected early high witness', g, j, e, q))
                branch = int(j > j0)
                i = e - e0
                old = profiles[branch][i]
                profiles[branch][i] = k + 1 if old is None else min(old, k + 1)
    for row in profiles:
        best = None
        for i, val in enumerate(row):
            if val is not None:
                best = val if best is None else min(best, val)
            row[i] = best
    return profiles


def check_witness(g, y, witness):
    if witness is None:
        return
    J = trial_divisors(g)[-2]
    h = g // 2
    e0 = h + (J - 1) // 2 + 2
    size, j, u, q = witness
    l, d = h - j + 1, h + j + 1
    e = d + 1 + 2 * u
    if not (1 <= j <= (g - 3) // 2 and e <= min(e0 + y, d + g - 2)
            and 3 + 2 * u <= q <= e - l and q % 2
            and trial_divisors(q)[-2] < 3 + 2 * u and size == 1 + (e - l) // q):
        raise RuntimeError(('invalid optimized high witness', g, y, witness))
    Q = tuple(e - k * q for k in range(size))
    c = (g - 1) // 2 - j
    for gp in trial_divisors(g)[1:-1]:
        cp = min(c % gp, (-c) % gp)
        if not cp:
            continue
        jp = (gp - 1) // 2 - cp
        lp = h - jp + 1 if jp else h
        dp = h + jp + 1
        if all(allowed(t, lp, dp, dp + gp - 2) for t in Q):
            raise RuntimeError(('optimized witness admits larger coset', g, y, witness, gp))


def diagnostics(limit=501):
    spf = spf_table(limit)
    count = 0
    for g in range(9, limit + 1, 2):
        if spf[g] == g:
            continue
        profiles = reference_profiles(g)
        for y in range(len(profiles[0])):
            for branch in range(2):
                w = high_tail_min(g, y, spf, branch)
                got = w[0] if w is not None else None
                if got != profiles[branch][y]:
                    raise RuntimeError(('branch mismatch', g, y, branch, got, profiles[branch][y]))
                check_witness(g, y, w)
                count += 1
    print('independent high-family branch minima and witnesses PASS', count, flush=True)
    try:
        from odd_tadpole_formula_agent17 import divisor_formula, raw_minimum
    except ImportError:
        print('prior companion not present; high-family checks only')
        return
    count = 0
    for m in range(3, min(limit, 251) + 1, 2):
        G = largest_proper(m, spf)
        for n in range(1, m // 2 + G + 3):
            a = lower_number(m, n, spf)
            b = divisor_formula(m, n)
            if a != b:
                raise RuntimeError(('full formula mismatch', m, n, a, b))
            count += 1
    print('prior full divisor formula PASS', count, flush=True)
    count = 0
    for m in range(3, 26, 2):
        for n in range(1, m // 2 + largest_proper(m, spf) + 3):
            a = lower_number(m, n, spf)
            b = raw_minimum(m, n)
            if a != b:
                raise RuntimeError(('raw graph minimum mismatch', m, n, a, b))
            count += 1
    print('raw detour/tie-closure minima PASS', count, flush=True)


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('m', type=int, nargs='?')
    ap.add_argument('n', type=int, nargs='?')
    ap.add_argument('--check', action='store_true')
    ap.add_argument('--limit', type=int, default=501)
    args = ap.parse_args()
    if args.check:
        diagnostics(args.limit)
    else:
        print(lower_number(args.m, args.n))
