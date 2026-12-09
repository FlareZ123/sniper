"""Exact nine-coordinate trace cover bound; stdlib, integer bitsets."""
from itertools import combinations
from collections import Counter


def bitsets(n, k):
    return [sum(1 << x for x in t) for t in combinations(range(n), k)]


def bits(x):
    while x:
        y = x & -x
        yield y.bit_length() - 1
        x -= y


N = 9
T = bitsets(N, 3)
U = bitsets(N, 4)
M = (1 << len(T)) - 1
FULL = (1 << len(U)) - 1
cover = [sum(1 << i for i, a in enumerate(U) if a & t in (0, t)) for t in T]
shadow = [sum(1 << i for i, a in enumerate(U) if a & t == t) for t in T]
candidates = [sum(1 << j for j, c in enumerate(cover) if c >> i & 1) for i in range(len(U))]
nb = [sum(1 << j for j, b in enumerate(U) if not a & b) for a in U]
counts = Counter()
min_forced = {}
calls = Counter()


def inspect(Z, C):
    z = Z.bit_count()
    assert z in (7, 8), ('too small', z)
    counts[z] += 1
    forced = 0
    for i, ne in enumerate(nb):
        potential = ne & C
        n = potential.bit_count()
        if n < 2:
            assert C >> i & 1
            forced |= 1 << i
        elif n == 2 and not C >> i & 1:
            forced |= potential
    y = forced.bit_count()
    min_forced[z] = min(y, min_forced.get(z, 126))
    assert y >= 63 - 3*z
    if z == 7:
        triples = [T[i] for i in bits(Z)]
        assert all((a & b).bit_count() == 1 for a, b in combinations(triples, 2))
        assert len(set.union(*(set(bits(t)) for t in triples))) == 7
        assert C.bit_count() == y == 42
    if z == 8:
        assert y > 39


def rec(Z, forbidden, uncovered, C):
    d = Z.bit_count()
    calls[d] += 1
    allowed = M & ~(Z | forbidden)
    if not uncovered:
        inspect(Z, C)
        # All supersets up to eight, respecting the branch exclusions.
        if d < 8:
            for i in bits(allowed):
                inspect(Z | 1 << i, C | shadow[i])
        return
    if d == 8:
        return
    left = 8 - d
    u = uncovered.bit_count()
    scores = {i: (cover[i] & uncovered).bit_count() for i in bits(allowed)}
    if sum(sorted(scores.values(), reverse=True)[:left]) < u:
        return
    p = min(bits(uncovered), key=lambda i: (candidates[i] & allowed).bit_count())
    opts = sorted(bits(candidates[p] & allowed), key=lambda i: (-scores[i], i))
    for i in opts:
        if scores[i] + (left - 1)*21 >= u:
            rec(Z | 1 << i, forbidden, uncovered & ~cover[i], C | shadow[i])
        forbidden |= 1 << i


if __name__ == '__main__':
    # Any nonempty blocker can be relabeled to contain the first triple.
    rec(1, 0, FULL & ~cover[0], shadow[0])
    assert counts[7] == 90
    print('cover counts', sorted(counts.items()))
    print('minimum forced Y', sorted(min_forced.items()))
    print('recursive nodes', sum(calls.values()))
