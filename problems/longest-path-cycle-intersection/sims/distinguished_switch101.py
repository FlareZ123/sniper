#!/usr/bin/env python3
"""Exact finite incidence certificate for the distinguished 07/16 switch-track theorem.

The graph bridge is in im-results/distinguished-switch-tracks-agent101.md.
This checker validates only the finite combinatorial identities, not graph connectivity.
"""
from collections import Counter
from itertools import product, combinations

S = set("01234567")
D = ("01", "34", "67")
AR = ("07", "12", "56")
AB = ("02", "16", "57")
BR = ("23", "45")
BB = ("24", "35")
DIST = {"07", "16"}

def edges(p):
    return Counter("".join(sorted((a, b))) for a, b in zip(p, p[1:]))

def cyclic_edges(p):
    return edges(p + p[0])

# Every independent choice is a Hamilton site cycle.
for a, b, order in (
    (AR, BR, "01234567"), (AR, BB, "01243567"),
    (AB, BR, "01675432"), (AB, BB, "01675342"),
):
    assert len(order) == len(set(order)) == 8 and set(order) == S
    assert cyclic_edges(order) == Counter(D + a + b)

# The non-A blocks have no disjoint opposite-side endpoint pair.
assert all(set(e) & set(f) for e, f in product(BR, BB))
assert all(set(e) & set(e) for e in D)

# Exact path pairs. Both endpoint groups are deleted from the mask.
# The path-pair incidence identity is 2*(D+B_selected)+AR+AB.
# The two endpoint groups are restored once, not twice.
TABLE = {
    BR: [
        ("07", "12", "01675432", "76543201"),
        ("07", "56", "01234576", "76102345"),
        ("07", "16", "01234576", "76543201"),
        ("16", "02", "10765432", "67543210"),
        ("16", "57", "10234567", "67012345"),
    ],
    BB: [
        ("07", "12", "01675342", "76534201"),
        ("07", "56", "01243576", "76102435"),
        ("07", "16", "01243576", "76534201"),
        ("16", "02", "10765342", "67534210"),
        ("16", "57", "10243567", "67012435"),
    ],
}
A = set(AR + AB)
required = {frozenset((e, f)) for e in DIST for f in A - {e}}
shared = {
    frozenset((e, f)) for e, f in product(AR, AB)
    if {e, f} & DIST and set(e) & set(f)
}
assert len(required) == 9 and len(shared) == 4
for b, rows in TABLE.items():
    expected = Counter(D + D + b + b + AR + AB)
    covered = set()
    for e, f, u, v in rows:
        assert e != f and e in A and f in A
        pair = frozenset((e, f))
        assert pair not in covered
        covered.add(pair)
        available = set(D + b + AR + AB) - {e, f}
        assert len(u) == len(set(u)) and set(u) <= S
        assert len(v) == len(set(v)) and set(v) <= S
        assert {u[0], v[0]} == set(e)
        assert {u[-1], v[-1]} == set(f)
        assert set(edges(u)) <= available and set(edges(v)) <= available
        assert Counter((e, f)) + edges(u) + edges(v) == expected
    assert covered.isdisjoint(shared)
    assert covered | shared == required
    assert len(covered) == 5

# Every distinguished edge is incident to one endpoint of each outer
# common group; either tour choice yields the required adjacent unit edge
# for a rotation across either outer common group.
for h in ("01", "67"):
    for v in h:
        assert sum(v in e for e in DIST) == 1
        e = next(e for e in DIST if v in e)
        chosen = AR if e in AR else AB
        assert sum(v in g for g in chosen) == 1
print("PASS: four switch tours, all nine distinguished pairs in both masks, "
      "ten exact path-pair identities, and four outer common-group rotation gates.")
