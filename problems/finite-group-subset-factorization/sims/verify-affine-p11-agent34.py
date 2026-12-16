#!/usr/bin/env python3
"""Exact (11,24,11) factorization for Kabenyuk Q2."""
from itertools import product
p=11
I=(1,0,0,1)
Z=(10,0,0,10)
def mm(a,b):
    return tuple((a[2*i]*b[j]+a[2*i+1]*b[2+j])%p
                 for i in range(2) for j in range(2))
def inv(a):
    return (a[3],-a[1]%p,-a[2]%p,a[0])
def mv(a,v):
    return ((a[0]*v[0]+a[1]*v[1])%p,(a[2]*v[0]+a[3]*v[1])%p)
def subgroup(gens):
    S={I};todo=[I]
    while todo:
        h=todo.pop()
        for a in gens:
            k=mm(h,a)
            if k not in S:
                S.add(k);todo.append(k)
    return S
Q=subgroup([(0,1,10,0),(1,3,3,10)])
assert len(Q)==8
SL=[a for a in product(range(p),repeat=4)
    if (a[0]*a[3]-a[1]*a[2])%p==1]
assert len(SL)==1320
H=[I]+sorted(h for h in SL if h!=I and
             {mm(mm(h,q),inv(h)) for q in Q}==Q)
assert len(H)==24
U=(3,4,5,7)
assert U in H and U!=I and mm(mm(U,U),U)==I
F=[[0,1],[1],[10],[],[],[1],[10],[1],[0,1],[],
   [0,1],[],[0,1],[0,10],[],[0,10],[],[0,10],[10],[1],[10],[],
   [0,10],[]]
D=dict(zip(H,F))
A=[((0,t),I) for t in range(p)]
B=[((t,0),h) for h,fs in zip(H,F) for t in fs]
C=[((0,0),u) for u in (I,U,mm(U,U))]+[((8,5),q) for q in Q]
assert len(A)==11 and len(B)==24 and len(C)==len(set(C))==11
for g in H:
    assert sorted(t for u in (I,U,mm(U,U)) for t in D[mm(g,u)])==[0,1,10]
    assert set(D[mm(g,Z)])=={(-t)%p for t in D[g]}
    reps=[q for q in Q if q<mm(q,Z)]
    residues=[]
    for q in reps:
        h=mm(g,inv(q))
        for t in D[h]:
            r=(t+mv(h,(8,5))[0])%p
            residues.append(min(r,p-r))
    assert sorted(residues)==[2,3,4,5]
    vals=[(t+mv(mm(g,inv(k)),v)[0])%p for v,k in C
          for t in D[mm(g,inv(k))]]
    assert sorted(vals)==list(range(p))
def gm(x,y):
    u,h=x;v,k=y;z=mv(h,v)
    return (((u[0]+z[0])%p,(u[1]+z[1])%p),mm(h,k))
products=[gm(gm(a,b),c) for a,b,c in product(A,B,C)]
expected={(v,h) for v in product(range(p),repeat=2) for h in H}
assert len(products)==len(set(products))==len(expected)==2904
assert set(products)==expected
print("24 scalar permutations and 2904 distinct products PASS")
