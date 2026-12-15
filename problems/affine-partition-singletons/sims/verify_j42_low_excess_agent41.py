#!/usr/bin/env python3
"""Exact scalar and residue checks for agent41's mass204 J42 low-excess bridge."""
from math import comb
assert (17*53+17-comb(34,2)) == 17*21
assert 21 > 34//2
for s in (-1,1):
    assert all(sum((d+s*4*pow(x,8,17))%17 for x in range(17)) != 34
               for d in range(17))
    assert [d for d in range(17) if sum((d+s*9*pow(x,8,17))%17 for x in range(17)) == 34] == [10]
    assert sum(comb((10+s*9*pow(x,8,17))%17,2) for x in range(17)) == 53
for e, vmax in [(1,6),(2,24)]:
    m=12+e
    D=42+vmax
    b=m-10
    assert b+9<18 and D-b*(b-1)<180+17*b
    b=m-11
    assert b+10<18 and D<=66
    S=D-b*(b-1)
    assert all(w+(18-b-w)*(11-w)>S for w in (2,3))
    assert min(142-11*b,138-11*b)>S
    assert b*(b-1)<=12 and b<=4
assert max(v for v in range(0,100,2) if 608-17*v>=170)==24
assert min(204*e-732 for e in range(6,9))>17*28
assert max(F for F in range(175) if (18*F)**2<=174*(18*F+F*(F-1)))==19
assert 204*9-732-36*19>17*24
for t in range(6):
    costs=[a*4+b*6+c*6+d*4
           for a in range(19) for b in range(19-a)
           for c in range(19-a-b) for d in range(19-a-b-c)
           if (a+2*b+3*c+4*d-(12+17*t))%5==0]
    assert min(costs)>=6-2*t
assert 386>17*22
print("PASS: heavy profile, both recharts, e>=6 and e5 modular-energy cut")
