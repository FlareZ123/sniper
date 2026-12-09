#!/usr/bin/env python3
"""Exact diagnostics for first-rank orbit priorities and prime-power greedy.

These are finite algebra/combinatorics checks, NOT a proof of the graph theorem.
No external dependencies. Python 3.11+.
"""
from itertools import product, permutations
from functools import lru_cache, cmp_to_key

INF = 99


def rank_vectors(lengths):
    """One signed simple-cycle contribution per present valuation.

    index i is the p**i orbit: it fixes exactly valuations >= i.
    """
    ranks = sorted(set(lengths) - {INF})
    return tuple(tuple((-1)**L * sum(v >= i and lengths[v] == L
                                      for v in range(len(lengths)))
                       for L in ranks)
                 for i in range(len(lengths)+1))


def greedy(q, p, a, vectors):
    # Collapse equal profiles using their smallest powers; then prioritize
    # by lexicographic signed-rank vector, independent of orbit size.
    reps = {}
    for i, vector in enumerate(vectors):
        reps.setdefault(vector, i)
    cost = [0] * len(vectors[0])
    for vector, i in sorted(reps.items()):
        k, q = divmod(q, p**i)
        for r, v in enumerate(vector):
            cost[r] += k * p**i * v
    assert q == 0
    return tuple(cost)


def exact_dp(p, a, vectors, limit):
    """Independent unbounded-knapsack optimization over every orbit size."""
    costs = [(0,) * len(vectors[0])]
    for q in range(1, limit+1):
        options = [tuple(u + p**i*v for u,v in zip(costs[q-p**i], vec))
                   for i, vec in enumerate(vectors) if p**i <= q]
        costs.append(min(options))
    return costs


@lru_cache(None)
def separable(lo, hi):
    if lo == hi:
        return frozenset({(lo,)})
    out = set()
    for v in range(lo, hi):
        for left in separable(lo, v):
            for right in separable(v+1, hi):
                out.add(left+right)
                out.add(right+left)
    return frozenset(out)


def order_from_priorities(priority, signs):
    a = len(priority)
    def cmp(i,j):
        if i == j:
            return 0
        if i > j:
            return -cmp(j,i)
        v = min(range(i,j), key=priority.__getitem__)
        # Even cycle prefers larger orbit, odd prefers smaller.
        return signs[v]
    return tuple(sorted(range(a+1), key=cmp_to_key(cmp)))


def main():
    spectra = decisions = period_tests = 0
    for a in range(1,5):
        for lengths in product((4,5,6,7,INF), repeat=a):
            vectors = rank_vectors(lengths)
            b = min(range(a+1), key=lambda i: (vectors[i],i))
            for p in (2,3,5) if a <= 3 else (2,3):
                period = p**b
                limit = 2*p**a + 3
                dp = exact_dp(p,a,vectors,limit)
                spectra += 1
                for q, exact in enumerate(dp):
                    got = greedy(q,p,a,vectors)
                    assert got == exact, (p,lengths,q,got,exact)
                    base = tuple(q*v for v in vectors[b])
                    assert (exact == base) == (q % period == 0)
                    if q >= period:
                        old_base = tuple((q-period)*v for v in vectors[b])
                        assert tuple(x-y for x,y in zip(exact,base)) == tuple(
                            x-y for x,y in zip(dp[q-period],old_base))
                        period_tests += 1
                    decisions += 1
    print(f'greedy: {spectra} spectra, {decisions} exact knapsack decisions, '
          f'{period_tests} exact residual-period comparisons PASS')
    for a in range(1,7):
        observed = set()
        cases = 0
        for priority in permutations(range(a)):
            for signs in product((-1,1), repeat=a):
                observed.add(order_from_priorities(priority,signs))
                cases += 1
        expected = separable(0,a)
        assert observed == expected, (a, observed^expected)
        print(f'{a+1} types: {cases} priority/sign cases, '
              f'{len(expected)} separable orders PASS')

if __name__ == '__main__':
    main()
