"""Exact certificates for Nasernejad--Crispin Quinonez--Toledo Q3.10.
Python 3 standard library only; no numerical or heuristic decisions.
"""
from itertools import product

N = 6
I = ((1,4),(2,4),(3,4),(1,3,5),(1,6),(2,3,6),(4,6))
Q = {1,6}
B = ((1,4),(1,3,5),(1,6),(2,3,6),(4,6))
V = (1,1,1,2,0,1)

def le(a,b):
    return all(x <= y for x,y in zip(a,b))

def encode(edge):
    return tuple(int(i in edge) for i in range(1,N+1))

def plus(*args):
    return tuple(map(sum,zip(*args)))

def minimal(xs):
    xs=set(xs)
    return {x for x in xs if not any(y != x and le(y,x) for y in xs)}

def mixed(theta):
    factors=[tuple(map(encode,I))]*theta+[tuple(map(encode,B))]*(3-theta)
    return minimal(plus(*gs) for gs in product(*factors))

def member(a,gs):
    return any(le(g,a) for g in gs)

units=tuple(encode((i,)) for i in range(1,N+1))
box=tuple(product(range(3),repeat=N))
assert len(box)==729
assert minimal(encode(tuple(set(g)|{i})) for g in I for i in Q)==set(map(encode,B))
assert any(not(set(g)&Q) for g in I)
expected=[(),(V,),(),()]
for theta in range(4):
    gs=mixed(theta)
    assert all(max(g)<=3 for g in gs)
    outside=[u for u in box if not member(u,gs)]
    socles=[u for u in outside if all(member(plus(u,e),gs) for e in units)]
    assert tuple(socles)==expected[theta]
    print(theta,len(gs),len(outside),socles)
assert not member(V,mixed(1))
assert all(member(plus(V,e),mixed(1)) for e in units)
assert member(V,mixed(2))
print('PASS: maximal prime of L^3, absent from both pure endpoints.')
