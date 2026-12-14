#!/usr/bin/env python3
"""Exact finite regression for degree-two graph-incidence entropy domination.

General proof is algebraic; this checks arbitrary small nonuniform Y laws.
"""
from itertools import product
for masses in product(range(4),repeat=5):
    q={i-2:x for i,x in enumerate(masses) if x}
    if not q:continue
    R=len(q);peak=max(q.values())
    for g in range(-4,5):
        old={s:q.get(s,0)+q.get(s-g,0)
             for s in set(q)|{x+g for x in q}}
        old={s:v for s,v in old.items() if v}
        L=len(old);oldpeak=max(old.values())
        # New output (Y+g*U,U-V), U,V independent fair bits.
        new={}
        for s,x in q.items():
            for u in (0,1):
                for v in (0,1):
                    key=(s+g*u,u-v)
                    new[key]=new.get(key,0)+x
        assert len(new)==L+2*R,(masses,g,L,R)
        assert max(new.values())==max(oldpeak,peak)
        assert (L+2*R)*max(new.values())**2<=16*R*peak**2
        # The exact underlying support/peak inequalities:
        assert L<=2*R and oldpeak<=2*peak
print("PASS: arbitrary five-atom nonuniform Y laws, every integer edge weight -4..4")
