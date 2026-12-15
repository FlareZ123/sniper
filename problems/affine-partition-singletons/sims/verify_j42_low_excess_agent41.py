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
print("PASS: heavy profile and both low-excess recharts")

# Marked modular-energy bound for e=5..8.
def mod_cost(residue):
    return (0,4,6,6,4)[residue%5]
for t in range(6):
    for n in range(19):
        if (t==0 and n>1) or (t==1 and n>3):
            continue
        assert mod_cost(12+17*t-6*n)>=6-2*t-2*n+2*n*(t==1)
for e,constant,threshold in [(5,126,30),(6,198,48),(7,244,60),(8,264,64)]:
    C_e=732-204*e+17*e*(e-1)
    assert 108-2*e-C_e+4*e*(e-1)==constant
    assert 4*threshold<constant
# At e5, J<=38 leaves V=0 or V=2 with J=38 only.
for J in range(0,39,2):
    vs=[v for v in range(0,100,2) if 13*v<=4*J-126]
    assert set(vs)<={0,2}
    assert (2 in vs)==(J==38)
assert (52+6*9)//4==26
assert 17-(26-18)+1>5+4
assert 11*6+7*4==94
assert 17-(106-94)//4>9
assert 18+6*10==98-2*10==78
assert (301+78-10)//5==73
assert 9*17-(73-1)>0
# e9: all exceptional line points are unit directions.
for n9 in range(4):
    for n6 in range(5):
        if 9*n9+6*n6>29:
            continue
        assert mod_cost(29-9*n9-6*n6)>=3*(n9-1)-3*n6
assert min(18*f-comb(f,2) for f in range(16,20))==168
assert min(18*f-comb(f,2) for f in range(15,20))==165
assert 34*36<2262-66*15
assert 34*38<2262-66*14
# Max ordered collisions at cap5 with heavy mass <=9, unique maximizing multiset.
heavy=[(a,b,c,d,2*a+3*b+4*c+5*d,2*a+6*b+12*c+20*d)
       for a in range(5) for b in range(4) for c in range(3) for d in range(2)
       if 2*a+3*b+4*c+5*d<=9]
assert max(x[-1] for x in heavy)==32
assert [x for x in heavy if x[-1]==32]==[(0,0,1,1,9,32)]
assert 12+17*5>18*5
assert [(f,s) for f in range(15) for s in range(0,100,2)
        if 2262-66*f+25*s<=34*40]==[(14,0)]
assert [(a,b,c) for a in range(7) for b in range(5) for c in range(4)
        if 2*a+6*b+12*c==32 and 2*a+3*b+4*c<=13]==[(1,1,2)]
assert 17*40-1104+36*14==80
assert 6*(18-8)+4*(14-7)>80
assert 18*4-comb(4,2)>(369-9*14+80)//5
print("PASS: excess5 J38, excess6..8 local-interface range, excess9 J40")
