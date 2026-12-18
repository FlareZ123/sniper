#!/usr/bin/env python3
"""Exact W5 profile classification and strict-interior point-count regression."""
from itertools import product
from w5_incidence137 import patterns, canonical, lows, solve

def check_strict_interior_count(s, u, v, w):
    H = 2*s + 1 + u + v + w
    caps = (s+1+v+w, s+1+u+w, s+1+u+v)
    direct = sum(
        1 for a in range(1, caps[0])
        for b in range(1, caps[1])
        for c in range(1, caps[2])
        if a+b+c == H
    )
    formula = s*(s+1)//2 + s*(u+v+w) + u*v + u*w + v*w
    assert direct == formula, (s, u, v, w, direct, formula)

count_checks = 0
for s in range(1, 7):
    for u, v, w in product(range(6), repeat=3):
        check_strict_interior_count(s, u, v, w)
        count_checks += 1
print(f"PASS: {count_checks} exact strict-interior count instances", flush=True)

raw = patterns()
classes = sorted({canonical(p) for p in raw})
assert len(raw) == 493
assert len(classes) == 19
profiles = sorted({(sum(bool(x) for x in p), len(lows(p))) for p in classes})
print("All (r,L) profiles:", profiles, flush=True)
# The additive r=0 branch has a separate analytic D>=49 proof in the dossier.
# For r>0, the aggregate charges leave only the four-failed/four-low profile
# with nonnegative slack at D<=48.
potential = [p for p in classes
             if sum(bool(x) for x in p) > 0
             and 48-18-4*sum(bool(x) for x in p)-3*len(lows(p)) >= 0]
assert len(potential) == 1
p = potential[0]
r = sum(bool(x) for x in p)
L = len(lows(p))
assert (r, L) == (4, 4)
witness, nodes, _ = solve(p, 48)
assert witness is None, witness
print(f"PASS: {len(raw)} rank patterns, {len(classes)} symmetry classes; "
      f"only nonadditive candidate is (r,L)=({r},{L}), excluded in {nodes} states")
