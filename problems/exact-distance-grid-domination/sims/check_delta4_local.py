#!/usr/bin/env python3
"""Exact finite cases for delta4-fractional-components-agent24.md (stdlib only)."""
from itertools import product, combinations
from fractions import Fraction

T={(0,0)}|{(x,y) for x,y in product(range(-2,3),repeat=2) if max(abs(x),abs(y))==2}
W=set(product(range(-1,2),repeat=2))-{(0,0)}
def d(a,b):return max(abs(a[0]-b[0]),abs(a[1]-b[1]))
def U(C):return {(x+i,y+j) for x,y in C for i,j in T}
def I(z):return T&U({z})
def B(z):return {w for w in W if d(z,w)==2}
def e(C):return 17*len(C)-len(U(C))
def pts(s):
    a=list(map(int,s.split()));assert len(a)%2==0
    return set(zip(a[::2],a[1::2]))
rows=[
 ((2,0),"0 -2 0 0 0 2 1 -2 1 2 2 -2 2 0 2 2","0 -1 0 1"),
 ((2,1),"0 0 0 2 2 -1 2 1","0 -1 0 1 1 -1"),
 ((2,2),"0 0 0 2 2 0 2 2","0 1 1 0"),
 ((3,0),"1 -2 1 2 2 -2 2 2","1 -1 1 0 1 1"),
 ((3,1),"1 2 2 -1","1 -1 1 0 1 1"),
 ((3,2),"1 2 2 0","1 0 1 1"),
 ((3,3),"1 2 2 1","1 1")
]
Q={z for z in product(range(-3,4),repeat=2) if d(z,(0,0)) in (2,3)}
Q2=set()
for z,a,b in rows:
    assert I(z)==pts(a) and B(z)==pts(b)
    for sx,sy,swap in product((-1,1),(-1,1),(False,True)):
        f=lambda p:(sx*p[swap],sy*p[1-swap])
        assert I(f(z))=={f(p) for p in pts(a)}
        assert B(f(z))=={f(p) for p in pts(b)}
        Q2.add(f(z))
assert Q==Q2
assert len(T)==17 and len(I((1,0)))==8 and len(I((1,1)))==2
assert e({(0,0),(1,1),(2,2)})==8
# Exhaust every connected triple containing the origin.
adj=list(W)
C3=set()
for v in adj:
    for x,y in adj:
        for w in [(x,y),(v[0]+x,v[1]+y)]:
            if w not in ((0,0),v):C3.add(frozenset(((0,0),v,w)))
assert min(e(C) for C in C3)==8
# Independent exhaustive cross-check of singleton fractional-credit argument.
solutions={}
for h in range(6):
    nH=nsub=0;best=None
    for A in combinations(T,h):
        H=set(A)
        options=[(I(z),B(z)) for z in Q if I(z)<=H]
        if set().union(*(b for i,b in options))!=W:continue
        nH+=1
        for s in range(1,len(options)+1):
            for X in combinations(options,s):
                if set().union(*(b for i,b in X))!=W:continue
                nsub+=1
                counts=[sum(p in i for i,b in X) for p in H]
                val=sum(Fraction(c,c+1) for c in counts)
                assert val>=Fraction(8,3)
                best=val if best is None else min(best,val)
    solutions[h]=(nH,nsub,best)
assert solutions[0]==solutions[1]==solutions[2]==solutions[3]==(0,0,None)
assert solutions[4]==(2,2,Fraction(8,3))
assert solutions[5]==(26,50,Fraction(8,3))
# Diagonal pair finite witness table.
C={(0,0),(1,1)};UC=U(C)
holes={(c[0]+x,c[1]+y) for c in C for x,y in W}-UC
assert holes=={(0,1),(1,0)}
def options(w):
    return {z for z in U({w}) if d(z,w)==2 and all(d(z,c)>1 for c in C)}
def J(z):return UC&U({z})
P=options((0,1));Q=options((1,0))
tab=[
 ((-2,-1),"-2 -1 -2 1 -1 1 0 -2 0 -1 0 0",9),
 ((-2,0),"-2 -2 -2 0 -2 2 -1 -2 -1 2 0 -2 0 -1 0 0 0 2",12),
 ((-2,1),"-2 -1 -2 1 -1 -1 -1 3 0 -1 0 0 0 2 0 3",12),
 ((-2,2),"-2 0 -2 2 -1 0 0 0 0 2 0 3",9),
 ((-2,3),"-2 1 -1 1 0 2 0 3",8),
 ((-1,3),"-2 1 -1 1 -1 3 1 1 1 2 1 3",9),
 ((0,3),"-2 1 -2 2 -1 1 0 3 1 1 2 1 2 2 2 3",12),
 ((1,3),"-1 1 -1 2 -1 3 1 1 1 3 2 1 3 1 3 2 3 3",12),
 ((2,-1),"0 -2 0 -1 0 0 1 1 2 -1 2 1 3 1",10),
 ((2,3),"0 2 0 3 1 1 2 1 2 3 3 1",9)
]
assert P=={z for z,_,_ in tab}
assert Q=={(y,x) for x,y in P} and len(P)==len(Q)==10
for z,a,m in tab:
    assert J(z)==pts(a)
    assert min(len(J(z)|J(w)) for w in Q)==m
assert min(len(J(z)|J(w)) for z in P for w in Q)==8
# Matching source construction.
S={(5*x-4*y)%43 for x,y in T}
assert S=={0,2,3,6,8,10,13,14,18,25,29,30,33,35,37,40,41}
assert {(s+r)%43 for s in S for r in (0,9,18)}==set(range(43))
print("PASS: distance-four component tables, singleton exhaustive credits, 100 diagonal-pair cases, upper construction")
