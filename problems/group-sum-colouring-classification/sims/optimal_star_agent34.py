#!/usr/bin/env python3
"""Exact certificate for the optimal universal nowhere-zero star at order 2**n.
Standard library only. Small n: exact partition counts; large n: bounded
2-adic tail certificate, with literal binomial coefficients modulo 2**15.
"""
from itertools import combinations
from math import comb

MOD = 1 << 15


def v2(x):
    assert x != 0
    return (abs(x) & -abs(x)).bit_length() - 1


def binom_mod(n, k, mod=MOD):
    """Integer binomial coefficient modulo a power of two, by odd factors."""
    k = min(k, n-k)
    num = den = 1
    e = 0
    for a, b in zip(range(n-k+1, n+1), range(1, k+1)):
        va, vb = v2(a), v2(b)
        e += va-vb
        num = num*(a >> va) % mod
        den = den*(b >> vb) % mod
    assert e >= 0
    return (num*pow(den, -1, mod) << e) % mod


def tail(s):
    """Weights C_s, C_{s-1}, C_{s-2}, C_{s-3}, in that order."""
    m = (1 << s) + 1
    return (1,) + tuple(sum(binom_mod(m, 1 + (r << (s-j)))
                           for r in range(1, 1 << j, 2)) % MOD
                        for j in range(1, 4))


def profiles(eps):
    """All needed excess profiles at levels s-4 through s.
    Large single excesses reduce to 24 by the proof; allow excesses
    up to 24 even if a small s does not realize all of them.
    """
    pairs = [(a, 0) for a in range(25)]
    pairs += [(a, b) for a in range(1, 9+eps)
              for b in range(1, min(a, 8+eps-a)+1)]
    return sorted({tuple(max(a-r, 0)+max(b-r, 0) for r in range(5))
                   for a, b in pairs})


def check_tail(s, c, eps):
    pp = profiles(eps)
    checked = 0
    maxval = -1
    for x, y in combinations(pp, 2):
        if x[1:] == y[1:]:
            continue
        D = max(x[0], y[0])
        value = sum(c[4-r]*((1 << (D-x[r]))-(1 << (D-y[r])))
                    for r in range(1, 5)) % MOD
        assert value, (s, eps, c, x, y)
        maxval = max(maxval, v2(value))
        checked += 1
    return checked, maxval


def partitions(n, cap=None):
    if n == 0:
        yield ()
        return
    for a in range(min(n, n if cap is None else cap), 0, -1):
        for p in partitions(n-a, a):
            yield (a,)+p


def weights(s):
    m = (1 << s)+1
    c = [0]*(s+1)
    b = 1
    for k in range(1, m+1):
        b = b*(m-k+1)//k
        if k >= 2:
            c[v2(k-1)] += b
    assert c[s] == 1
    assert all(v2(c[i]) == (1 << (s-i))-1 for i in range(1, s))
    return c


def check_small():
    total = 0
    for s in range(1, 11):
        c = weights(s)
        for n in (2*s, 2*s+1):
            seen = {}
            for p in partitions(n):
                value = sum(c[i]*(1 << sum(min(i,a) for a in p))
                            for i in range(1,s+1))
                assert value not in seen, (n, p, seen.get(value))
                seen[value] = p
            total += len(seen)
            print('small', n, len(seen))
    return total


def main():
    # Independently compare modular binomial arithmetic with exact integers.
    for n in range(1, 65):
        for k in range(n+1):
            assert binom_mod(n,k) == comb(n,k) % MOD
    small = check_small()
    count = 0
    for s in range(11, 19):
        c = tail(s)
        rr = [check_tail(s, c, eps) for eps in (0, 1)]
        count += sum(x[0] for x in rr)
        print('tail', s, c, rr)
    print('PASS', small, 'small group types;', count, 'tail pair checks')

if __name__ == '__main__':
    main()
