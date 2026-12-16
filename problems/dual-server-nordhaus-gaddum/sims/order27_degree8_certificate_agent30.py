"""Standalone exact certificate for the order-27 degree-eight trace lemma.

Run with Python 3 (standard library only).  The script enumerates the relevant
intersecting triple-family orbits, then checks eight literal disjoint-failure
packings.  All arithmetic is integral; there is no optimization solver, cached
enumeration, or imported graph-bound recurrence.

The maximal-clique/orbit enumeration follows the method of Agent 86's
order28-eight-family-packing work (source blob
40155e8e8b45aabebd1658b388bd0e86c3f77f73).  The order-27 thresholds and partial
coloring certificates below are new Agent 30 work.
"""

from collections import Counter
from functools import reduce
from itertools import permutations
from time import monotonic


def bits(x):
    while x:
        q = x & -x
        yield q.bit_length() - 1
        x ^= q


def mask(label):
    return sum(1 << (int(c) - 1) for c in label)


UNIVERSE = 255
TRIPLES = tuple(x for x in range(256) if x.bit_count() == 3)
POSITION = {x: i for i, x in enumerate(TRIPLES)}
BALANCED = tuple(x for x in range(256)
                 if x.bit_count() == 4 and x < (UNIVERSE ^ x))
FORBIDDEN = tuple(sum(1 << j for j, a in enumerate(BALANCED)
                      if not (x & a) or not (x & (UNIVERSE ^ a)))
                  for x in TRIPLES)


def family(labels):
    return sum(1 << POSITION[mask(s)] for s in labels.split())


def common(f):
    return reduce(int.__and__, (TRIPLES[i] for i in bits(f)), UNIVERSE)


def good_count(f):
    bad = 0
    for i in bits(f):
        bad |= FORBIDDEN[i]
    return 35 - bad.bit_count()


def permutation_maps():
    return [tuple(1 << POSITION[sum(1 << p[j] for j in bits(x))]
                  for x in TRIPLES)
            for p in permutations(range(8))]


def orbit(f, maps):
    indices = tuple(bits(f))
    return {sum(p[i] for i in indices) for p in maps}


def maximal_intersecting_families():
    adjacency = tuple(sum(1 << j for j, b in enumerate(TRIPLES)
                          if i != j and a & b)
                      for i, a in enumerate(TRIPLES))

    def bron_kerbosch(r, p, x):
        if not p and not x:
            yield r
            return
        pivot = max(bits(p | x),
                    key=lambda j: (p & adjacency[j]).bit_count())
        for i in bits(p & ~adjacency[pivot]):
            q = 1 << i
            yield from bron_kerbosch(r | q, p & adjacency[i],
                                    x & adjacency[i])
            p ^= q
            x |= q

    return set(bron_kerbosch(0, (1 << len(TRIPLES)) - 1, 0))


# A row (a, "") means the full split a | complement(a), with failure weight 2.
# A row (a, b) means select a red and b blue.  Sizes (3,3) have failure
# weight 3, and sizes (3,2) have failure weight 4.  The manuscript proves
# these weights by subtracting every possibly deficient unselected vertex
# of T from the elementary repair threshold.
CERTIFICATES = (
    ("123 145 246 356 347 257 167", (
        ("123", "456"), ("356", "124"), ("257", "134"),
        ("167", "234"), ("347", "125"), ("246", "135"),
        ("145", "236"))),
    ("134 135 245 236 146 156 127 128", (
        ("134", "256"), ("156", "234"), ("135", "246"),
        ("146", "235"), ("236", "145"), ("245", "136"),
        ("123", ""))),
    ("123 134 135 245 236 146 156 127 128", (
        ("245", "13"), ("134", "256"), ("156", "234"),
        ("135", "246"), ("146", "235"), ("236", "145"))),
    ("234 235 145 126 136 127 137 128 138", (
        ("234", "156"), ("235", "146"), ("145", "236"),
        ("123", ""), ("124", ""), ("134", ""),
        ("125", ""), ("135", ""))),
    ("134 234 135 235 145 245 126 127 128", (
        ("134", "256"), ("234", "156"), ("135", "246"),
        ("235", "146"), ("145", "236"), ("245", "136"),
        ("123", ""))),
    ("134 234 135 245 126 236 146 127 128", (
        ("134", "256"), ("234", "156"), ("135", "246"),
        ("146", "235"), ("236", "145"), ("245", "136"),
        ("123", ""))),
    ("134 234 135 245 236 146 127 128", (
        ("135", "246"), ("146", "235"), ("236", "145"),
        ("245", "136"), ("123", ""), ("124", ""),
        ("134", ""), ("234", ""))),
    ("123 145 126 136 147 157 148 158 178", (
        ("123", ""), ("124", ""), ("134", ""),
        ("125", ""), ("135", ""), ("145", ""),
        ("2345", ""), ("126", ""), ("136", ""),
        ("146", ""))),
)


def verify_packings():
    weights = []
    for number, (labels, rows) in enumerate(CERTIFICATES, 1):
        c = [mask(s) for s in labels.split()]
        assert all(a & b for a in c for b in c)
        possible = c + [s for s in range(256)
                        if s.bit_count() >= 4 and all(s & a for a in c)]
        occupied = set()
        weight = 0
        for a_label, b_label in rows:
            a, b = mask(a_label), mask(b_label)
            if not b_label:
                assert 0 < a < UNIVERSE
                missed = {s for s in possible
                          if not s & a or not s & (UNIVERSE ^ a)}
                failure_weight = 2
            else:
                assert a.bit_count() == 3 and b.bit_count() in (2, 3)
                assert not a & b and a in c
                assert all(a & s for s in possible)
                missed = {s for s in possible if not s & b}
                repair_cap = {2: 6, 3: 4}[b.bit_count()]
                unselected_inside = 8 - a.bit_count() - b.bit_count()
                failure_weight = repair_cap + 1 - unselected_inside
            assert not (occupied & missed), (number, a_label, b_label)
            occupied |= missed
            weight += failure_weight
        assert weight > 18
        weights.append(weight)
        print(f"packing {number}: triples={len(c)}, "
              f"good={good_count(family(labels))}, weight={weight}", flush=True)
    assert weights == [21, 20, 19, 19, 20, 20, 20, 20]


def verify_exhaustion():
    started = monotonic()
    maps = permutation_maps()
    maximal = maximal_intersecting_families()
    total = len(maximal)
    representatives = []
    while maximal:
        f = min(maximal)
        representatives.append(f)
        maximal -= orbit(f, maps)
    assert total == 23936 and len(representatives) == 15
    print(f"maximal intersecting triple families: {total}; "
          f"orbits: {len(representatives)}", flush=True)

    nonstar = set()
    star = None
    for f in representatives:
        if common(f):
            assert star is None
            star = f
            continue
        q = f
        while q:
            if not common(q):
                nonstar.add(q)
            q = (q - 1) & f
    assert len(nonstar) == 103236
    hard_nonstar = {f for f in nonstar if f.bit_count() + good_count(f) <= 9}
    assert Counter(f.bit_count() for f in hard_nonstar) == {7: 1, 8: 2, 9: 8}
    print(f"nonstar subfamilies examined: {len(nonstar)}; "
          f"hard labelled cases: {len(hard_nonstar)}", flush=True)

    assert star is not None and star.bit_count() == 21
    hard_star = set()
    q = star
    while q:
        if q.bit_count() + good_count(q) <= 9:
            hard_star.add(q)
        q = (q - 1) & star
    assert len(hard_star) == 35
    print(f"star subfamilies examined: {(1 << 21) - 1}; "
          f"hard labelled cases: {len(hard_star)}", flush=True)

    covered = set()
    for number, (labels, _) in enumerate(CERTIFICATES, 1):
        f = family(labels)
        assert f.bit_count() + good_count(f) <= 9
        image = orbit(f, maps)
        assert not covered & image, f"equivalent certificate {number}"
        covered |= image
    assert hard_nonstar <= covered
    assert hard_star <= covered
    assert sum(not common(family(labels)) for labels, _ in CERTIFICATES) == 7
    assert sum(bool(common(family(labels))) for labels, _ in CERTIFICATES) == 1
    print(f"all hard cases covered by eight inequivalent certificates; "
          f"elapsed={monotonic() - started:.2f}s", flush=True)


if __name__ == "__main__":
    verify_packings()
    verify_exhaustion()
    print("PASS: order-27 degree-eight trace lemma; worst packing 19 > 18")
