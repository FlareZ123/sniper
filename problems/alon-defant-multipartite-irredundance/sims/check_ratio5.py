"""Exact finite regression for independence-ratio formula (not proof)."""
from fractions import Fraction
from itertools import product
from math import prod
import random


def maximal_intersecting(d):
    full = (1 << d) - 1
    pairs = [(s, full ^ s) for s in range(1 << (d - 1))]
    for bits in range(1 << len(pairs)):
        f = [pair[(bits >> j) & 1] for j, pair in enumerate(pairs)]
        if all(a & b for a in f for b in f):
            yield f


def weights(a, b):
    return [prod(a[i] if s >> i & 1 else b[i] for i in range(len(a)))
            for s in range(1 << len(a))]


def closed_formula(a, b):
    n = prod(x + y for x, y in zip(a, b))
    h = [i for i in range(len(a)) if a[i] >= b[i]]
    if not h:
        return n * max(Fraction(x, x+y) for x, y in zip(a, b))
    w = weights([a[i] for i in h], [b[i] for i in h])
    return (n // sum(w)) * sum(max(w[s], w[-1-s]) for s in range(len(w)//2))


def main():
    rng = random.Random(20261215)
    cases = 0
    for d in range(1, 6):
        fams = list(maximal_intersecting(d))
        print(f'd={d} maximal intersecting families={len(fams)}')
        tests = list(product([(1,2),(2,2),(3,2)], repeat=d))
        tests += [tuple((rng.randint(1,20), rng.randint(1,20)) for _ in range(d)) for _ in range(1000)]
        for pairs in tests:
            a, b = zip(*pairs)
            w = weights(a, b)
            exact = max(sum(w[s] for s in f) for f in fams)
            assert exact == closed_formula(a, b), (a,b,exact,closed_formula(a,b))
            cases += 1
    print(f'PASS {cases} exact rational/integer instances')

if __name__ == '__main__':
    main()
