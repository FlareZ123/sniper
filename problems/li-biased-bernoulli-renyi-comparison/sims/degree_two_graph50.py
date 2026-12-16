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

# Sharpness: the analogous *arbitrary-Y* 3-bit star contraction is FALSE.
# Seven tiny, isolated atoms inflate support but not the common triple peak.
from fractions import Fraction as Q
q={0:Q(1),1:Q(1),2:Q(1)}
q.update({100*k:Q(1,100) for k in range(1,8)})
from collections import defaultdict
F=defaultdict(Q)
for b in product((0,1),repeat=3):
    offset=sum(x*y for x,y in zip(b,(0,1,2)))
    t=sum(b)
    for y,m in q.items():F[(y+offset,t)]+=m
assert len(q)==10 and len(F)==72 and max(F.values())==3
assert Q(len(F)*max(F.values())**2,4**3*len(q)*max(q.values())**2)==Q(81,80)>1
print("SHARPNESS: universal degree-3 monotonicity false (exact ratio 81/80)")
