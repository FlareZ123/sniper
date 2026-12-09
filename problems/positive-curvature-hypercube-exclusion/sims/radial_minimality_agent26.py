#!/usr/bin/env python3
"""Exact finite certificate for the minimal odd-square link and its deletions."""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter

def det(u,v):
    return u[0]*v[1]-u[1]*v[0]

def primes(n):
    n=abs(n)
    out=set()
    p=2
    while p*p<=n:
        while n%p==0:
            out.add(p);n//=p
        p+=1
    if n>1:out.add(n)
    return out

names=("x","y","z","p","q","Pxy","Pyz","Pzx","Qxy","Qyz","Qzx")
faces={"Pxy":("x","y","p"),"Pyz":("y","z","p"),"Pzx":("z","x","p"),
       "Qxy":("x","y","q"),"Qyz":("y","z","q"),"Qzx":("z","x","q")}
E={(u,v) for v,us in faces.items() for u in us}
squares=[]
for a,b in combinations(names[:5],2):
    common=[v for v in faces if (a,v) in E and (b,v) in E]
    assert len(common)<=2
    if len(common)==2:squares.append({(u,v) for u in (a,b) for v in common})
for a,b in combinations(faces,2):
    assert len(set(faces[a])&set(faces[b]))<=2
assert len(squares)==9
assert Counter(e for s in squares for e in s)==Counter({e:2 for e in E})
assert all(sum(set(faces[v])<=set(A) for v in faces)<4 for A in combinations(names[:5],4))
print("L0: 11 vertices, 18 edges, 9 squares, every edge twice, no crown")

base={"x":(1,0),"y":(0,1),"z":(-4,-9),"p":(F(-8,7),F(-27,7)),
      "q":(2,3),"Pyz":(-1,F(-5,2)),"Pzx":(F(5,9),1),
      "Qxy":(1,1),"Qyz":(-1,-2),"Qzx":(F(-1,3),-1)}
for label,missing,vector,expected in [
    ("pole",("p","Pxy"),(-1,1),{2,3,5,7,11,13,19}),
    ("equator",("x","Pxy"),(-1,F(-17,4)),{2,3,5,7,11,13,17,19})]:
    V={k:tuple(map(F,v)) for k,v in (base|{"Pxy":vector}).items()}
    assert all(abs(det(V[a],V[b]))==1 for a,b in E-{missing})
    assert abs(det(V[missing[0]],V[missing[1]]))!=1
    bad=set()
    for v in V.values():
        for x in v:bad|=primes(x.denominator)
    for a,b in combinations(names,2):
        d=det(V[a],V[b]);assert d
        bad|=primes(d.numerator)|primes(d.denominator)
    assert bad==expected
    print(label,": 17 incidences, 55 distinct-direction pairs; exceptional primes",sorted(bad))
print("PASS")
