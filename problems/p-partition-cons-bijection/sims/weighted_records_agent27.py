#!/usr/bin/env python3
"""Independent exact replay for weighted poset root records, no dependencies."""
from fractions import Fraction as F
from itertools import combinations, permutations
from functools import lru_cache


def posets(n):
    pairs = list(combinations(range(n), 2))
    for mask in range(1 << len(pairs)):
        d = [1 << i for i in range(n)]
        for k, (i, j) in enumerate(pairs):
            if mask >> k & 1:
                d[j] |= 1 << i
        if all(d[j] & d[i] == d[i] for j in range(n)
               for i in range(j) if d[j] >> i & 1):
            yield d


def bits(s):
    while s:
        b = s & -s
        s -= b
        yield b.bit_length() - 1


def calculations(d, w):
    n = len(d)
    W = [sum(w[i] for i in bits(s)) for s in range(1 << n)]

    @lru_cache(None)
    def p(s):
        if not s:
            return F(1)
        u = notmax = 0
        for i in bits(s):
            u |= d[i]
            notmax |= d[i] ^ (1 << i)
        return sum((F(w[i], W[u]) * p(s ^ (1 << i))
                    for i in bits(s & ~notmax)), F(0))

    # Independently enumerate the exponential race order. Its probability is
    # the product of successive rate/remaining-rate ratios. Compute the root
    # mask without the joint-probability recurrence, then zeta-transform.
    exact = [F(0)] * (1 << n)
    for order in permutations(range(n)):
        remaining = (1 << n) - 1
        roots = 0
        prob = F(1)
        for i in order:
            prob *= F(w[i], W[remaining])
            if d[i] & ~remaining == 0:
                roots |= 1 << i
            remaining ^= 1 << i
        exact[roots] += prob
    assert sum(exact) == 1
    joint = exact.copy()
    for i in range(n):
        for s in range(1 << n):
            if not (s >> i & 1):
                joint[s] += joint[s | (1 << i)]
    return p, joint, W


def overlap(d, i, j):
    return bool(d[i] & d[j]) and not (d[j] >> i & 1) and not (d[i] >> j & 1)


def main():
    ps = systems = joints = conds = 0
    for n in range(1, 6):
        for d in posets(n):
            ps += 1
            for w in ([1] * n, [i % 3 + 1 for i in range(n)]):
                systems += 1
                p, exact, W = calculations(d, w)
                for s in range(1 << n):
                    assert p(s) == exact[s], (d, w, s)
                    product = F(1)
                    for i in bits(s):
                        product *= F(w[i], W[d[i]])
                    strict = any(overlap(d, i, j) for i, j in combinations(bits(s), 2))
                    assert p(s) >= product and (p(s) > product) == strict
                    joints += 1
                    for x in range(n):
                        if s >> x & 1:
                            continue
                        strict_cond = any(overlap(d, x, y) for y in bits(s))
                        lhs, rhs = p(s | (1 << x)), p(s) * p(1 << x)
                        assert lhs >= rhs and (lhs > rhs) == strict_cond, (d, w, s, x, lhs, rhs)
                        conds += 1
    d = [1, 3, 7, 9] # 0<1<2, 0<3; no other nontrivial comparisons
    p, exact, _ = calculations(d, [1]*4)
    assert (p(8), p(10), p(12), p(14)) == (F(1,2),F(1,3),F(5,24),F(1,8))
    assert p(14)*p(8) < p(10)*p(12)
    print(f'{ps} posets, {systems} weighted systems, {joints} joint probabilities, {conds} conditional inequalities and equality cases; exact log-supermodularity counterexample passed.')


if __name__ == '__main__':
    main()
