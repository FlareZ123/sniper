#!/usr/bin/env python3
"""Exact certificate for the single index-three partition at total 54.

This is not a census or a linear-programming check. The accompanying proof
establishes that a two-point representation of an integer center implies
a centered integer midpoint; distinct bounded sums therefore exclude index 2.
All operations below are exact integer arithmetic, using only the standard library.
"""
from itertools import product
from math import prod

p = 13
old_weights = (3, 4, 18)
old_center = (2, 1, 1)
old_total = sum(w * m for w, m in zip(old_weights, old_center))
assert old_total == 28
assert old_weights[-1] > old_total - old_weights[-1] == 10
prefix_fiber = [(u, v) for u in range(10 // 3 + 1)
                for v in range(10 // 4 + 1) if 3 * u + 4 * v == 10]
assert prefix_fiber == [(2, 1)]
# The largest coordinate is forced, and this remaining fiber is a singleton.

old_bounded = list(product(*(range(m + 1) for m in old_center)))
old_sums = [sum(w * x for w, x in zip(old_weights, u)) for u in old_bounded]
old_residues = sorted(s % p for s in old_sums)
assert prod(m + 1 for m in old_center) == 12 <= p
assert old_residues == [0] + list(range(2, 13))
assert len(set(old_residues)) == len(old_residues) == 12

group_alternatives = ((0, 0, 3), (1, 3, 0), (5, 0, 0))
group_totals = tuple(sum(w * x for w, x in zip(old_weights, u))
                     for u in group_alternatives)
assert group_totals == (54, 15, 15)
assert all((t - old_total) % p == 0 for t in group_totals)
assert all(sum(u[i] for u in group_alternatives) == 3 * old_center[i]
           for i in range(len(old_weights)))
z = tuple((t - old_total) // p for t in group_totals)
assert z == (2, -1, -1)
base_multiplicity = 2
assert tuple(base_multiplicity - t for t in z) == (0, 3, 3)

weights = (3, 4, 13, 18)
center = (2, 1, 2, 1)
alternatives = ((0, 0, 0, 3), (1, 3, 3, 0), (5, 0, 3, 0))
total = sum(w * m for w, m in zip(weights, center))
assert total == 54
assert len(set(alternatives)) == 3 and center not in alternatives
assert all(all(x >= 0 for x in u) for u in alternatives)
assert all(sum(w * x for w, x in zip(weights, u)) == total
           for u in alternatives)
assert all(sum(u[i] for u in alternatives) == 3 * center[i]
           for i in range(len(weights)))

bounded = list(product(*(range(m + 1) for m in center)))
sums = [sum(w * x for w, x in zip(weights, u)) for u in bounded]
assert len(sums) == len(set(sums)) == prod(m + 1 for m in center) == 36

print("PASS: A=(3,3,4,18) is a vertex by forced 18 and singleton prefix fiber.")
print("PASS: product 12 <= modulus 13; all 12 old bounded residues are distinct.")
print("Old bounded residues:", old_residues)
print("PASS: three distinct total-54 alternatives have equal mean (2,1,2,1).")
print("PASS: all 36 bounded sums of the joined center are distinct.")
print("EXACT INDEX 3: the displayed certificate gives <=3; the primitive-step")
print("midpoint lemma plus distinct bounded sums gives >2.")

