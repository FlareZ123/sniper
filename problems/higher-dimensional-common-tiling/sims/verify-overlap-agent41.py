#!/usr/bin/env python3
"""Independent exact checks for Agent41's short-relation overlap constructions."""
from itertools import product
from collections import defaultdict

def add(p,q): return tuple(a+b for a,b in zip(p,q))
def neg(p): return tuple(-a for a in p)
def lin(t,V): return tuple(sum(a*v[j] for a,v in zip(t,V)) for j in range(len(V[0])))
def check(B,V):
    assert B
    for v in V:
        remaining=set(B)
        for p in sorted(B,key=lambda p: sum(a*b for a,b in zip(p,v))):
            if p not in remaining: continue
            q=add(p,v)
            assert q in remaining,(v,p,q)
            remaining.remove(p);remaining.remove(q)
        assert not remaining
def unit(k):
    F=(0,1,3,4)
    B={tuple(x-min(t) for x in t) for t in product(F,repeat=k)}
    B.remove((0,)*k)
    assert len(B)==4**k-2**(k+1)
    return B
A={(x,y,0) for y,l,h in [(0,1,2),(1,0,3),(2,0,3),(3,1,4),(4,3,4)] for x in range(l,h+1)}
e1=(1,0,0);e2=(0,1,0);e3=(0,0,1)
def V(b,c): return [e1,e2,e3,(1,b,0),(0,c,1)]
check(A,[e1,e2,(1,1,0)])
assert len(A)==16 and max(abs(y-y2) for x,y,z in A for x2,y2,z2 in A if x==x2)==3
ct=0
for b in range(1,16):
    for c in range(b,17):
        vs=V(b,c)
        if b>=2 and c>=b+2:
            B={lin(t,vs) for t in product((0,1),repeat=5)}
            assert len(B)==32
        elif b==c and b>=2:
            W=[e1,neg(vs[3]),neg(e3),vs[4]]
            assert lin((1,1,1,1),W)==(0,0,0)
            C={lin(t,W) for t in unit(4)}
            assert len(C)==224 and all(y%b==0 for x,y,z in C)
            B=C|{add(p,e2) for p in C}
            assert len(B)==448
        elif b==1 and c>=4:
            B={add(p,lin(t,[e3,vs[4]])) for p in A for t in product((0,1),repeat=2)}
            assert len(B)==64
        elif c==b+1 and b>=8:
            W=[neg(e1),e2,e3,vs[3],neg(vs[4])]
            assert lin((1,1,1,1,1),W)==(0,0,0)
            B={lin(t,W) for t in unit(5)}
            assert len(B)==960
        else:continue
        check(B,vs);ct+=1
F=(0,1,3,4)
for b in range(2,8):
    W=[neg(e1),e2,e3,(1,b,0),(0,-b-1,-1)]
    d=(-4,b-3,-3,-4,-3)
    pairs=[next((a,c) for a,c in product(F,repeat=2) if a-c==v) for v in d]
    pairs[2]=(1,4);pairs[4]=(0,3)
    t,u=zip(*pairs)
    assert len(set(t))>1 and len(set(u))>1 and len(set(d))>1
    assert lin(t,W)==lin(u,W)
# The two unit seeds both have a four-step zero-sum unit circuit plus a pair sum.
for W,w in [([e1,(-1,-1,0),neg(e3),(0,1,1)],neg(e2)),
            ([e1,e2,e3,(-1,-1,-1)],(1,1,0))]:
    assert lin((1,1,1,1),W)==(0,0,0)
    assert add(W[0],W[1])==w
    a,b,c=W[:3]
    det=a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])
    assert abs(det)==1
print(f'PASS: {ct} parameterized figures, six sharp projection collisions, two unit-seed lattice equivalences.')
