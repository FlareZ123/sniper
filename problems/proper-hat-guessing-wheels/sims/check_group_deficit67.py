#!/usr/bin/env python3
"""Replay three new exact positive schedules and the three-group local example."""
from sharp_extended_schedule67 import analytic_plan, check_plan
from sharp_pair_rounding67 import widths
from sharp_group_deficit67 import group_kind, group_gaps, group_word

s,w,d,D=827,2410,1135,1259
cert=group_kind(s,w,d,D)
assert cert is not None and cert[1][0]==3
assert group_word(s,w,d,D,cert) is not None
print("PASS three-group literal word",s,cert,flush=True)
for s,K in ((1694190,3421),(2455530,4120),(8023380,7448)):
    W=widths(s); assert len(W)-1==K
    plan=analytic_plan(s,W); assert plan is not None
    V,steps=check_plan(s,W,plan); assert V==W
    arcs=[]
    for i,typ,_ in steps:
        if typ=='group':
            w,t,u=W[i:i+3];d=4*s-1-t;D=4*s-1-u
            cert=group_kind(s,w,d,D)
            assert cert is not None and group_gaps(s,w,d,D,cert) is not None
            arcs.append((i,w,d,D,cert))
    assert arcs
    print("PASS exact positive schedule",s,2*K+3,arcs,flush=True)
