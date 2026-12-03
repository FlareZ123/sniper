#!/usr/bin/env python3
"""Exhaustive five-position assignment diagnostic, independent of analytic proof."""
from itertools import product
from fractions import Fraction
pairs = [{(p+1)%5,(p+3)%5} for p in range(5)]
counts = {2:0,3:0}
for types in product(range(3), repeat=5):
    options = [[p] if typ==0 else [p,(p+3)%5] if typ==1 else [(p+3)%5,(p+1)%5]
               for p,typ in enumerate(types)]
    def maximum_load(labels):
        return max(sum(v in pairs[label] for label in labels) for v in range(5))
    cap = min(maximum_load(labels) for labels in product(*options))
    assert cap in counts
    counts[cap] += 1
    # Analytic rule, tested separately from exhaustive optimum.
    c=[int(typ==2) for typ in types]
    labels=[(p+c[p])%5 for p in range(5)]
    overloaded=[r for r in range(5) if sum(r in pairs[l] for l in labels)==4]
    assert len(overloaded)<=1
    if overloaded:
        r=overloaded[0]
        labels[(r-2)%5]=(r+1)%5
    assert all(l in o for l,o in zip(labels,options))
    assert maximum_load(labels)<=3
assert counts=={2:113,3:130}
t=Fraction(45,3023)
assert Fraction(5,2)-t/6==(225+6025*t)/126
assert t/6==Fraction(15,6046)
assert Fraction(15,6046)>14*Fraction(5,28508)
print("PASS",counts,"uniform gap",t/6)
