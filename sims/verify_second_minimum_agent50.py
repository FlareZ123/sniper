#!/usr/bin/env python3
"""Independent exact checks of the three-arm lifetime reduction in Agent 43's proof."""
from itertools import permutations, product
from random import Random

def life(rank, length, v):
    return min(rank[v], length)

def compatible(a, b):
    ra, ma = a
    rb, mb = b
    for v in range(len(ra)):
        for w in range(len(ra)):
            if life(ra, ma, v) > life(ra, ma, w) and life(rb, mb, v) > life(rb, mb, w):
                return False
    return True

def nonpath(a, b):
    return not compatible(a, b)

def merge_first(a, c):
    """Independent implementation of the truncated-rank merge used in the proof."""
    m, p = a
    n, q = c
    r = list(p)
    if m < len(p) - 1:
        high = [v for v in range(len(p)) if p[v] >= m]
        high.sort(key=lambda v: q[v])
        for new_rank, v in enumerate(high, m):
            r[v] = new_rank
    r = tuple(r)
    assert sorted(r) == list(range(len(r)))
    for v in range(len(r)):
        assert min(p[v], m) == min(r[v], m)
        assert r[v] <= m + q[v]
    return (m + n, r)

def check_case(k, arms):
    pairs = [(i, j) for i in range(3) for j in range(i + 1, 3)]
    good = [compatible(arms[i], arms[j]) for i, j in pairs]
    total = sum(m for m, _ in arms)
    if all(good):
        assert total <= k + 1, (k, arms, total)
        return True
    # Merge the third arm into the first member of a nonpath pair.
    i, j = next(pair for pair, ok in zip(pairs, good) if not ok)
    third = 3 - i - j
    merged = merge_first(arms[i], arms[third])
    assert nonpath(merged, arms[j]), (k, arms, merged, arms[j])
    return False

def main():
    exhaustive = 0
    all_path = 0
    for k in (2, 3):
        ps = list(permutations(range(k + 1)))
        for lengths in product(range(1, k + 3), repeat=3):
            for ranks in product(ps, repeat=3):
                arms = tuple(zip(lengths, ranks))
                all_path += check_case(k, arms)
                exhaustive += 1
    print(f"exhaustive k=2,3: {exhaustive} triples; all-pairs-path={all_path}")
    rng = Random(430617)
    sampled = 0
    for k in range(4, 11):
        ps = list(permutations(range(k + 1)))
        for _ in range(5000):
            arms = tuple((rng.randint(1, 2 * k + 4), tuple(rng.sample(range(k + 1), k + 1))) for _ in range(3))
            all_path += check_case(k, arms)
            sampled += 1
    print(f"seeded k=4..10: {sampled} triples; all-pairs-path total={all_path}")
    print("PASS: lifetime bound and branch-retaining merge checks")
if __name__ == "__main__":
    main()
