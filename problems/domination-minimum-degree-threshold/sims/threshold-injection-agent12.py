#!/usr/bin/env python3
"""Finite diagnostics for the high-minimum-edge transversal theorem.
No external libraries. These check combinatorial identities, not asymptotics.
"""
from fractions import Fraction as Q
from itertools import product
import random


def require(c, msg):
    if not c:
        raise AssertionError(msg)


def bits(x):
    return [1 << i for i in range(x.bit_length()) if x >> i & 1]


def evaluate(n, es):
    full = (1 << n) - 1
    good = [all(s & e for e in es) for s in range(1 << n)]
    X = [sum(not good[s ^ v] for v in bits(s)) if good[s] else 0
         for s in range(1 << n)]
    ranks = [[s for s in range(1 << n) if good[s] and s.bit_count() == l]
             for l in range(n + 1)]
    # Adjacent-level addition law and exact biased-mean comparison.
    layer_checks = 0
    for l in range(1, n + 1):
        U, L = ranks[l], ranks[l - 1]
        if not L:
            continue
        den = sum(l - X[s] for s in U)
        require(den == (n - l + 1) * len(L), 'edge count')
        b = Q(sum(X[s] for s in U), len(U))
        b0 = Q(sum(X[s] for s in L), len(L))
        var = Q(sum(X[s] ** 2 for s in U), len(U)) - b * b
        biased = Q(sum(X[s] * (l - X[s]) for s in U), den)
        require(biased == b - var / (l - b), 'variance identity')
        require(biased <= b0, 'addition comparison')
        for s in L:
            for v in bits(full ^ s):
                require(X[s | v] <= X[s], 'critical vertices increased')
        layer_checks += 1
    # Product Russo identity, and Harris bound for all unique-hit events.
    for p in (Q(1, 2), Q(3, 4), Q(2, 5)):
        w = [p ** l * (1 - p) ** (n - l) for l in range(n + 1)]
        F = sum(w[s.bit_count()] for s in range(1 << n) if good[s])
        deriv = sum(w[s.bit_count()] * (Q(s.bit_count(), p) - Q(n - s.bit_count(), 1 - p))
                    for s in range(1 << n) if good[s])
        require(sum(w[s.bit_count()] * X[s] for s in range(1 << n) if good[s]) == p * deriv,
                'Russo identity')
        for e in es:
            miss_or_unique = sum(w[s.bit_count()] for s in range(1 << n)
                                 if good[s] and (s & e).bit_count() <= 1)
            d = e.bit_count()
            require(miss_or_unique <= F * ((1-p)**d + d*p*(1-p)**(d-1)), 'Harris bound')
    # Encode all nonfalsified restrictions having t distinct unit variables.
    # Triple (zero,one,free); a clause is falsified iff e subset zero.
    width = max(e.bit_count() for e in es)
    q = Q(1, 16 * width)
    enc = [dict() for _ in range(n + 1)]
    sums = [[Q(0), Q(0)] for _ in range(n + 1)]
    restrictions = 0
    for vals in product((0, 1, 2), repeat=n):
        z = sum(1 << i for i, x in enumerate(vals) if x == 0)
        o = sum(1 << i for i, x in enumerate(vals) if x == 1)
        f = full ^ (z | o)
        if any(e & z == e for e in es):
            continue
        units = sorted({e & f for e in es if not e & o and (e & f).bit_count() == 1})
        if not units:
            continue
        restrictions += 1
        for t in range(1, len(units) + 1):
            remaining = set(units[:t])
            modified = z | sum(remaining)
            zz = modified
            advice = []
            for _ in range(t):
                e = next((e for e in es if e & zz == e), None)
                require(e is not None, 'no falsified witness while changes remain')
                v = min(v for v in remaining if v & e)
                advice.append(bits(e).index(v))
                remaining.remove(v)
                zz ^= v
            require(zz == z and not remaining, 'decode did not restore original')
            key = (modified, o, tuple(advice))
            require(key not in enc[t], 'encoding collision')
            enc[t][key] = (z, o)
            # product probabilities at p=1/2 and 3/4
            for j, p in enumerate((Q(1, 2), Q(3, 4))):
                sums[t][j] += ((1-q)*(1-p))**z.bit_count() * ((1-q)*p)**o.bit_count() * q**f.bit_count()
    for t in range(1, n + 1):
        for j, p in enumerate((Q(1, 2), Q(3, 4))):
            require(sums[t][j] <= (width*q/((1-q)*(1-p)))**t,
                    'weighted injection tail')
    return layer_checks, restrictions, sum(map(len, enc))


def main():
    rng = random.Random(120405)
    total = [0, 0, 0]
    cases = 0
    for n in range(3, 9):
        # Shared core and disjoint/overlapping random clauses.
        examples = [[(1 << n) - 1], [1 | (1 << i) for i in range(1, n)],
                    [(1 << i) | (1 << ((i+1) % n)) for i in range(n)]]
        for _ in range(10):
            examples.append(sorted(set(rng.randrange(1, 1 << n) for __ in range(rng.randrange(1, n+1)))))
        for es in examples:
            vals = evaluate(n, es)
            for i, v in enumerate(vals): total[i] += v
            cases += 1
    print('PASS', cases, 'hypergraphs;', total[0], 'layer identities;', total[1],
          'unit-containing restrictions;', total[2], 'injective encodings')


if __name__ == '__main__':
    main()
