#!/usr/bin/env python3
"""Exact boundary contact certificate and planar interval-row controls.
Agent12, 2026-12-04. Run in this sims directory. Reuses Agent14's
explicit bitset witness and Agent30's exact extraction.
"""
from itertools import product
from verify_overlap_fiber_gluing_agent30 import core_components
from verify_overlap_lift_agent14 import directions
from verify_overlap_repair_agent14 import matching

def check_core():
    cs, labels = core_components()
    A = {(p[0], 4*labels[p][0]+labels[p][1], p[2]) for p in cs[0]}
    assert len(A)==624
    for d in directions(4)[:4]:
        assert len(matching(A,d))==312
    A = {(x,y-5*z,z) for x,y,z in A}
    assert min(p[0] for p in A)==-4
    assert {z for x,u,z in A if (x,u)==(-4,-22)}=={-2,-1,0}
    D = {tuple(a-b for a,b in zip(p,q)) for p,q in product(A,repeat=2)}
    exterior = [(-4,-22,-3),(-4,-22,1)]
    contact = {tuple(a-b for a,b in zip(p,q))
               for p in exterior for q in A if q[0]==-4} - D
    assert contact=={(0,2,-4),(0,7,-5)},contact
    print("624-point fixed-core contact certificate: PASS",sorted(contact))

def check_intervals():
    for l in range(2,41):
        H=set()
        for i in range(l+1):
            H.update((t,2*i) for t in range(i,i+l))
            if i<l:
                H.update((t,2*i+1) for t in range(i,i+l+1))
        assert len(H)==2*l*(l+1)
        for d in [(0,1),(1,1)]:
            assert len(matching(H,d))==l*(l+1)
    print("39 interval-row control factors: PASS")

if __name__=="__main__":
    check_core()
    check_intervals()
