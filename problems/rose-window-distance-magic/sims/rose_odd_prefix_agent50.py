#!/usr/bin/env python3
"""Exact affine replay of Agent50 odd-prefix component, no external dependencies."""
from collections import Counter

def add(x,y): return (x[0]+y[0],x[1]+y[1])
def neg(x): return (-x[0],-x[1])
def slots(f,c):
    a,b,d,e=f
    return [add(c,a),add(c,neg(a)),add(c,b),add(c,neg(b)),
            add(neg(c),d),add(neg(c),neg(d)),add(neg(c),e),add(neg(c),neg(e))]
U=((-49,0),(19,0),(-15,0),(-51,0))
V=((-5,-6),(7,2),(5,-2),(-7,-6))
Uc=((-6,-2),(-4,-2),(-2,-2),(0,-2),(2,-2),(4,-2),(6,6))
Vc=((-50,0),(16,0),(18,0))
tiles=[slots(U,c) for c in Uc]+[slots(V,c) for c in Vc]
labels=[x for T in tiles for x in T]
assert len(labels)==len(set(labels))==80
assert Counter(labels)==Counter(neg(x) for x in labels)
table={-6:[9,11,13,43,45],-2:[9,11,13,15,17,19,21,23,43,45,47,49,51,53,55],
        2:[11,13,15,17,19,21,23,25,45,47,49,51,53,55,57],6:[21,23,25,55,57]}
assert {x for x in labels if x[0]>0}=={(k,r) for r,ks in table.items() for k in ks}
edges=[(1,2,(-55,-2)),(1,8,(43,-2)),(1,3,(13,-2)),(1,10,(-25,-2)),
       (1,9,(-9,2)),(9,7,(21,6)),(9,6,(-11,-2)),(9,5,(-21,2)),(5,4,(51,-2))]
for i,j,x in edges:
    assert x in tiles[i-1] and neg(x) in tiles[j-1]
seen={1}
for _ in range(10):
    for i,j,x in edges:
        if i in seen or j in seen:seen.update((i,j))
assert len(seen)==10
assert all(k%2 and abs(r)<=6 for k,r in labels)
U2=((33,0),(-67,0),(-3,0),(-1,0))
V2=((5,4),(-7,-8),(-7,0),(-5,0))
all_labels=labels+slots(U2,(0,0))+slots(V2,(0,0))
assert len(all_labels)==len(set(all_labels))==96
assert Counter(all_labels)==Counter(neg(x) for x in all_labels)
old_even=[slots(((16,0),(48,0),(18,0),(52,0)),c)
          for c in [(1,2)]+[(2*i+1,6) for i in range(6)]]
old_even += [slots(((0,2),(0,6),(2,2),(12,6)),c) for c in [(-17,0),(-49,0),(-51,0)]]
assert len(set(labels)&{x for T in old_even for x in T})==40
def at(x,q):return x[0]*q+x[1]
for q in range(11,400,4):
    assert len({at(x,q) for x in all_labels})==96
    assert sum(at(c,q)%4==2 for c in Uc)==3
    assert sum(at(c,q)%4==2 for c in Vc)==2
    assert sum(x*x for x in (8*q,24*q,9*q,26*q,1,3,q+1,6*q+3))%8==0
print("PASS: 80 affine labels, spanning tree, 96-label odd-only seed, 40-label overlap, 98 q values")
