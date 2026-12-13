"""Exact classification of 8-center dissociation sets of the halved Q7.
Run Python 3.10+; no dependencies. All enumeration is integer-exact.
A center set containing 0 is represented by a 64-bit index mask.
"""
from collections import Counter
from itertools import permutations

V = [v for v in range(128) if v.bit_count() % 2 == 0]
I = {v: i for i, v in enumerate(V)}
N = [sum(1 << j for j, w in enumerate(V) if (v ^ w).bit_count() == 2)
     for v in V]
ALL = (1 << len(V)) - 1


def indices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


# Candidates are strictly above the last selected index and never
# neighbor a paired selected vertex. Singles are selected isolated vertices.
sets = set()
nodes = Counter()


def search(chosen, cand, singles):
    size = chosen.bit_count()
    nodes[size] += 1
    assert size <= 8, "nine-center counterexample"
    if size == 8:
        assert chosen not in sets
        sets.add(chosen)
    if size + cand.bit_count() < 8:
        return
    while cand:
        b = cand & -cand
        cand ^= b
        v = b.bit_length() - 1
        hits = N[v] & singles
        if hits.bit_count() > 1:
            continue
        if hits:
            z = hits.bit_length() - 1
            search(chosen | b, cand & ~(N[v] | N[z]), singles ^ hits)
        else:
            search(chosen | b, cand, singles | b)


def words(mask):
    return [V[i] for i in indices(mask)]


def counts(a):
    dist = Counter((x ^ y).bit_count() for i, x in enumerate(a) for y in a[:i])
    assert dist[2] <= 4 and dist[6] <= dist[2]
    return dist[2], dist[6]


def orbit_of_zero_sets(a):
    out = set()
    for p in permutations(range(7)):
        b = [sum(1 << p[i] for i in range(7) if v >> i & 1) for v in a]
        for w in b:
            out.add(sum(1 << I[v ^ w] for v in b))
    return out


def main():
    search(1, ALL ^ 1, 1)
    print("nodes", sorted(nodes.items()))
    print("sets containing 0", len(sets))
    hist = Counter(counts(words(s)) for s in sets)
    print("pair-count histogram", sorted(hist.items()))
    assert len(sets) == 83505
    expected = {(0, 0): 30, (2, 2): 1260, (3, 1): 840,
                (3, 2): 25200, (3, 3): 6720, (4, 2): 10080,
                (4, 3): 30240, (4, 4): 9135}
    assert hist == expected
    n = 0
    while sets:
        a = words(min(sets))
        orbit = orbit_of_zero_sets(a)
        assert orbit <= sets
        sets.difference_update(orbit)
        n += 1
        print(n, counts(a), len(orbit), a)
    assert n == 13
    print("PASS: 13 orbits; 668040 pure high sets per fixed full parity")


if __name__ == "__main__":
    main()
