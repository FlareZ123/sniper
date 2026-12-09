"""Exact small-cube certificates for maximal-clique rigidity (Python 3.10+)."""
from collections import Counter
from itertools import combinations, permutations, product


def project(s, indices):
    return tuple(sorted({sum(((x >> i) & 1) << j for j, i in enumerate(indices)) for x in s}))


def mst(s, weights):
    if len(s) <= 1:
        return 0
    d = [sum(w for i, w in enumerate(weights) if x >> i & 1) for x in range(1 << len(weights))]
    left = set(s)
    x = left.pop()
    best = {y: d[x ^ y] for y in left}
    cost = 0
    while left:
        x = min(left, key=best.__getitem__)
        cost += best[x]
        left.remove(x)
        for y in left:
            best[y] = min(best[y], d[x ^ y])
    return cost


def conditioned(s, k, i):
    a = [x for x in s if x >> i & 1]
    b = [x for x in s if not x >> i & 1]
    return mst(a, (1,) * k) + mst(b, (1,) * k) + min((x ^ y).bit_count() for x in a for y in b)


def rooted_orbit(s, k):
    out = set()
    for p in permutations(range(k)):
        a = [sum(((x >> i) & 1) << p[i] for i in range(k)) for x in s]
        for t in a:
            out.add(tuple(sorted(x ^ t for x in a)))
    return out


def cycle(k):
    full = (1 << k) - 1
    p = [(1 << j) - 1 for j in range(k + 1)]
    return tuple(sorted(set(p) | {full ^ x for x in p}))


def star(k):
    return (0,) + tuple(1 << i for i in range(k)) + ((1 << k) - 1,)


def base(k):
    good = set()
    boundary = set()
    counts = Counter()
    for n in range(4, 2 * k + 1):
        for t in combinations(range(1, 1 << k), n - 1):
            s = (0,) + t
            if any(len(project(s, ij)) != 4 for ij in combinations(range(k), 2)):
                continue
            counts['cross', n] += 1
            c = sorted(conditioned(s, k, i) for i in range(k))
            assert min(c) >= 2 * k - 1
            if c == [2 * k - 1] * k:
                good.add(s)
                counts['good', n] += 1
            elif c == [2 * k - 1] * (k - 1) + [2 * k]:
                boundary.add(s)
                counts['boundary', n] += 1
    assert good == rooted_orbit(star(k), k) | rooted_orbit(cycle(k), k)
    if k == 4:
        assert boundary == rooted_orbit((0, 1, 2, 4, 9, 14, 15), 4)
        assert len(boundary) == 84
    print('base', k, sorted(counts.items()))
    return good


def extensions(good):
    """Necessary antichain extensions of the four-clique, with integer MST exclusions."""
    reps = [star(4), (0, 1, 3, 5, 9, 14), (0, 7, 11, 13, 14, 15), cycle(4)]
    # The first three are the root at star centre, a leaf, or the opposite atom.
    # Permutations alone partition all 18 rooted supports into these four orbits.
    def perm_orbit(s):
        return {tuple(sorted(sum(((x >> i) & 1) << p[i] for i in range(4)) for x in s))
                for p in permutations(range(4))}
    assert set.union(*(perm_orbit(s) for s in reps)) == good
    weights = sorted(product(range(1, 4), repeat=5), key=sum)
    for j, s in enumerate(reps):
        actual = set()
        counts = Counter()
        for st in product(range(3), repeat=len(s)):
            if st[0] == 1 or st.count(2) > 1:
                continue
            f = tuple(sorted([x for x, v in zip(s, st) if v != 1] + [x | 16 for x, v in zip(s, st) if v != 0]))
            if not any(x & 16 for x in f):
                continue
            if any(not any((x & 16) and not (x >> i & 1) for x in f) or
                   not any(not (x & 16) and (x >> i & 1) for x in f) for i in range(4)):
                continue
            nb = tuple(i for i in range(4) if any((x & 16) and (x >> i & 1) for x in f))
            if len(nb) == 4:
                continue
            counts['raw', len(nb)] += 1
            if len(nb) == 3 and project(f, nb + (4,)) not in good:
                continue
            counts['clique', len(nb)] += 1
            if any(5 * mst(f, w) >= 9 * sum(w) for w in weights):
                continue
            counts['retained', len(nb)] += 1
            assert st[0] == 2 and st.count(2) == 1
            actual.add(frozenset(x for x, v in zip(s, st) if v == 1))
        if j == 0:
            expected = {frozenset(t) for r in range(4) for t in combinations((1, 2, 4, 8), r)}
        elif j == 1:
            expected = {frozenset(), frozenset((14,))}
        elif j == 2:
            expected = {frozenset()}
        else:
            expected = {frozenset(), *(frozenset(a[:r]) for a in ((1, 3, 7), (8, 12, 14)) for r in range(1, 4))}
        assert actual == expected, (s, actual, expected)
        print('extension', j, sorted(counts.items()))


def boundary_pack():
    s = (0, 1, 2, 4, 9, 14, 15)
    t0 = [(0, 4), (2, 14), (0, 2), (1, 0), (9, 1), (9, 15)]
    t1 = [(0, 4), (1, 9), (0, 1), (2, 0), (14, 2), (14, 15)]
    t2 = [(0, 2), (1, 9), (0, 1), (4, 0), (14, 4), (14, 15)]
    t3 = [(0, 2), (0, 4), (1, 0), (9, 1), (15, 9), (14, 15)]
    loads = []
    for t in (t0, t1, t2, t3, t2):
        assert len(t) == len(s) - 1
        seen = {0}
        for _ in s:
            for x, y in t:
                if x in seen or y in seen:
                    seen.update((x, y))
        assert seen == set(s)
        loads.append(tuple(sum((x ^ y) >> i & 1 for x, y in t) for i in range(4)))
    assert all(sum(x[i] for x in loads) == 9 for i in range(4))
    print('boundary pack', loads)


if __name__ == '__main__':
    base(3)
    extensions(base(4))
    boundary_pack()
    print('PASS: exact cube classification, rooted extensions and boundary pack')
