#!/usr/bin/env python3
"""Emit kernel-checkable individual declarations; no native_decide."""
import sys
from itertools import product
from pathlib import Path
row=sys.argv[1]
print("import Apollonian60\nopen Apollonian60\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0")
if row=="parallel":
    for b,c in product(range(7),repeat=2):
        name=f"par_{b}_{c}"
        print(f"theorem {name} : parallelCase {b} {c} = true := by decide +kernel")
        print(f"#print axioms {name}")
else:
    b=int(row)
    assert 0<=b<7
    for c,d in product(range(7),repeat=2):
        name=f"tet_{b}_{c}_{d}"
        print(f"theorem {name} : tetraCase {b} {c} {d} = true := by decide +kernel")
        print(f"#print axioms {name}")
