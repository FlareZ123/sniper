#!/usr/bin/env python3
"""Exact finite tables for delta3-component-discharge-agent24.md (stdlib only)."""
from itertools import product

T = {(0, 0)} | {(x, y) for x in range(-3, 4) for y in range(-3, 4)
                 if abs(x)+abs(y) == 3}
W = {(1, 0), (0, 1), (-1, 0), (0, -1)}
def add(a,b):
    return (a[0]+b[0], a[1]+b[1])
def d(a,b):
    return abs(a[0]-b[0])+abs(a[1]-b[1])
def U(C):
    return {add(c,t) for c in C for t in T}
def e(C):
    return 13*len(C)-len(U(C))
def I(z):
    return T & U({z})
def holes(z):
    return {w for w in W if d(z,w)==3}
def transform(z,sx,sy,swap):
    x,y=z
    if swap: x,y=y,x
    return (sx*x,sy*y)
def sym(z):
    return {transform(z,sx,sy,swap) for sx,sy,swap in product((-1,1),(-1,1),(False,True))}
def points(s):
    a=list(map(int,s.split()))
    assert len(a)%2==0
    return set(zip(a[::2],a[1::2]))
rows=[
 ((2,0),"1 -2 1 2","0 1 -1 0 0 -1"),
 ((1,1),"-2 1 -1 2 0 3 1 -2 2 -1 3 0","-1 0 0 -1"),
 ((4,0),"2 -1 2 1","1 0"),
 ((3,1),"1 2 2 -1","1 0 0 1"),
 ((2,2),"-1 2 0 3 2 -1 3 0","1 0 0 1")
]
Q={z for z in product(range(-4,5),repeat=2) if d(z,(0,0)) in (2,4)}
assert Q==set().union(*(sym(z) for z,_,_ in rows))
for z,a,b in rows:
    assert I(z)==points(a)
    assert holes(z)==points(b)
    for sx,sy,swap in product((-1,1),(-1,1),(False,True)):
        f=lambda p:transform(p,sx,sy,swap)
        assert I(f(z))=={f(p) for p in points(a)}
        assert holes(f(z))=={f(p) for p in points(b)}
pairs=[frozenset(I(z)) for z in Q if len(I(z))==2]
assert len(pairs)==len(set(pairs))==16
assert all(len(holes(z))<4 for z in Q)
assert {z for z in Q if len(I(z))<=2 and len(holes(z))==3}==sym((2,0))
for z in sym((2,0)):
    assert W-holes(z)=={(z[0]//2,z[1]//2)}

# Internal component cases.
assert len(T)==13
assert not I((1,0))
assert e({(0,0),(1,0),(2,0)})==2
assert e({(0,0),(1,0),(1,1)})==6
assert e({(j,0) for j in range(4)})==6

# Straight triple external witnesses and overlap table.
C={(-1,0),(0,0),(1,0)}
UC=U(C)
def allowed(w):
    return {z for z in U({w}) if d(z,w)==3 and min(d(z,c) for c in C)>1}
def J(z):
    return UC & U({z})
north=allowed((0,1))
south=allowed((0,-1))
tr=[
 ((3,1),"1 0 1 2 2 -1 3 1"),
 ((2,2),"-1 2 0 3 1 0 2 -1 2 2 3 0"),
 ((1,3),"-1 2 1 0 1 3 2 1"),
 ((0,-2),"-2 -1 -1 0 0 -2 1 0 2 -1"),
 ((0,4),"-1 2 1 2")
]
assert north=={(s*z[0],z[1]) for z,_ in tr for s in (-1,1)}
assert len(north)==len(south)==8 and not north&south
for z,a in tr:
    assert J(z)==points(a)
    for sx,sy in product((-1,1),repeat=2):
        f=lambda p:(sx*p[0],sy*p[1])
        assert J(f(z))=={f(p) for p in points(a)}
def badpair(z,w):
    return len(J(z)|J(w))<=4
assert {(z,w) for z in north for w in south if badpair(z,w)}=={((0,4),(0,-4))}
P=J((0,4))|J((0,-4))
assert P==points("-1 2 1 2 -1 -2 1 -2")
for z in ((0,4),(0,-4)):
    for w in W:
        assert J(add(z,w))-P

# Singleton compensator: a single axial distance-four contact forces h>=4.
P=I((0,-4))
assert P==points("-1 -2 1 -2")
cand={
 (0,-4): (set(),points("0 -1")),
 (-3,-1):(points("-2 1"),points("-1 0 0 -1")),
 (-2,0):(points("-1 2"),points("0 1 1 0 0 -1")),
 (-1,-3):(points("-2 -1"),points("-1 0 0 -1")),
 (1,-3):(points("2 -1"),points("1 0 0 -1")),
 (2,0):(points("1 2"),points("0 1 -1 0 0 -1")),
 (3,-1):(points("2 1"),points("1 0 0 -1"))
}
assert {z for z in Q if len(I(z)|P)<=3}==cand.keys()
for z,(extra,H) in cand.items():
    assert extra==I(z)-P and H==holes(z)
    assert holes(z)|holes((0,-4))!=W
assert len(set().union(*(x for x,_ in cand.values())))==6
assert len(set().union(*(I(z) for z in sym((0,4)))))==8
for t in range(5):
    lb=max(3,2*t,4 if t else 0)
    assert 2*(lb-3)>=t

# Source's upper construction.
S={(x+7*y)%46 for x,y in T}
assert S=={0,3,5,9,13,15,21,25,31,33,37,41,43}
assert {(s+r)%46 for s in S for r in (0,7,14,21)}==set(range(46))
print("PASS: all delta_3 local intersection, discharging and periodic checks")
