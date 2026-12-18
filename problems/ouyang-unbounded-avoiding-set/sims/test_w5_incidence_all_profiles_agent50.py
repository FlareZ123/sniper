#!/usr/bin/env python3
"""Exact W5 rectangle-sign classification and nonadditive D<=48 replay."""
from w5_incidence137 import patterns, canonical, lows, solve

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
