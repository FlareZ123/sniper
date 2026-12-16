"""Finite diagnostics for the abstract exact-three support counting lemma."""
from collections import Counter, defaultdict
from itertools import combinations, product
from random import Random


def check(rows, k):
    counts = Counter(rows)
    targets = {s for s, n in counts.items() if s.bit_count() == k and n >= 3}
    edges = defaultdict(set)
    directed = []
    for s in counts:
        if s.bit_count() not in (k, k+1):
            continue
        for r in targets:
            diff = s & ~r
            if diff.bit_count() == 1:
                edges[s].add(r)
                edges[r].add(s)
                directed.append((s, r, diff))
    unseen = set(edges)
    active = set()
    total_bound = 0
    while unseen:
        todo = [unseen.pop()]
        comp = set(todo)
        while todo:
            for v in edges[todo.pop()] & unseen:
                unseen.remove(v)
                comp.add(v)
                todo.append(v)
        used_targets = {r for s, r, u in directed if s in comp}
        labels = {u for s, r, u in directed if s in comp}
        w = len(used_targets)
        a = len(comp) - w
        assert w >= 1
        assert len(labels) <= a + 3*w - 3, (rows, k, comp, labels)
        active |= labels
        total_bound += a + 3*w - 3
    assert len(active) <= total_bound
    if directed:
        assert len(active) <= len(rows)-3
    return len(active)


def run():
    universe = range(4)
    supports = [sum(1 << x for x in s) for j in (2, 3)
                for s in combinations(universe, j)]
    exhaustive = 0
    for mult in product((0, 1, 3), repeat=len(supports)):
        rows = [s for s, n in zip(supports, mult) for _ in range(n)]
        check(rows, 2)
        exhaustive += 1
    rng = Random(181207)
    randomized = 0
    for _ in range(12000):
        n = rng.randrange(5, 15)
        k = rng.randrange(2, n)
        base = set(rng.sample(range(n), k))
        sets = []
        for _ in range(rng.randrange(2, 18)):
            s = set(base)
            for _ in range(rng.randrange(4)):
                if s and len(s) < n:
                    s.remove(rng.choice(sorted(s)))
                    s.add(rng.choice(sorted(set(range(n)) - s)))
            if rng.randrange(3) == 0 and len(s) < n:
                s.add(rng.choice(sorted(set(range(n))-s)))
            sets.extend([sum(1 << x for x in s)]*rng.choice((1, 1, 2, 3, 4)))
        check(sets, k)
        randomized += 1
    print(f"PASS {exhaustive} exhaustive multiplicity patterns; {randomized} seeded correlated families")


if __name__ == '__main__':
    run()
