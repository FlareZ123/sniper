#!/usr/bin/env python3
"""Exact normalized obstruction for proper P5 at q=9; no solver dependencies."""
from collections import Counter
from itertools import combinations, permutations


def main():
    q = 9
    universe = frozenset(range(q))
    sets = [frozenset((s + 2 * k) % q for k in range(4)) for s in range(q)]
    triples = [frozenset(t) for t in combinations(range(q), 3)]
    # Verify the claimed list of independent 4-sets without a gap argument.
    independent = {frozenset(t) for t in combinations(range(q), 4)
                   if all((x + 1) % q not in t for x in t)}
    assert independent == set(sets) and len(sets) == q
    admitted = uncovered = 0
    sizes, isolation = Counter(), Counter()
    for p in permutations(range(q)):
        if any(z not in sets[p[z]] for z in range(q)):
            continue
        admitted += 1
        rows = [frozenset(z for z in range(q) if z != x and x in sets[p[z]])
                for x in range(q)]
        assert all(len(r) == 3 for r in rows)
        allowed = [t for t in triples if all(len(t & r) == 1 for r in rows)]
        if frozenset().union(*allowed) != universe:
            uncovered += 1
            continue
        isolated = [t for t in allowed if all(t == u or not t & u for u in allowed)]
        assert isolated, (p, rows, allowed)
        sizes[len(allowed)] += 1
        isolation[len(isolated)] += 1
    assert admitted == 484 and uncovered == 440
    assert sizes == {3: 20, 5: 18, 9: 6}
    assert isolation == {1: 24, 3: 20}
    print('admissible permutations:', admitted)
    print('uncovered cases:', uncovered)
    print('covered cases by number of triples:', sorted(sizes.items()))
    print('covered cases by number of isolated triples:', sorted(isolation.items()))
    print('PASS: every admissible assignment is obstructed')


if __name__ == '__main__':
    main()
