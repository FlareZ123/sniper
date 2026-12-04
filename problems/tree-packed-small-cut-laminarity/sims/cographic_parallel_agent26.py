#!/usr/bin/env python3
"""Exact certificates for the weighted parallel-bundle lifting theorem.
No solver, third-party packages, or floating point. Base orbit census is
Agent50's cographic-obstructions-agent50.py; this checks its strengthened
weights and the new complete one-double-internal expansion of b=1.
"""
from itertools import combinations, permutations

def edges(b):
    return [(u,v) for u in range(3) for v in range(3,6)] + list(combinations(range(3,6),2))[:b]

def canon(A):
    return min(tuple(sorted(x^a for x in A)) for a in A)

def wt(x,w):
    return sum(t for i,t in enumerate(w) if x>>i&1)

def mst(A,w):
    p=list(range(len(A)))
    def root(i):
        while p[i]!=i: i=p[i]
        return i
    total=0
    for z,i,j in sorted((wt(a^b,w),i,j) for i,a in enumerate(A) for j,b in enumerate(A) if i<j):
        i,j=root(i),root(j)
        if i!=j: p[i]=j; total+=z
    return total

def eulerian(x,E):
    z=0
    for i,(u,v) in enumerate(E):
        if x>>i&1:z^=(1<<u)|(1<<v)
    return z==0

def check(A,E,w,allowed):
    assert len(E)==len(w) and len(A)==len(E)-6+2
    assert all(t>=0 for t in w) and sum(w)>0
    assert all(eulerian(x^A[0],E) for x in A)
    assert mst(A,w)>=2*sum(w),(A,w,mst(A,w))
    for x in range(1,1<<len(E)):
        if eulerian(x,E):
            c=wt(x,w)
            assert all(c>=2*w[i] for i in allowed if x>>i&1),(x,w)

W1=[0,0,1,0,0,1,0,0,1,2]
W2=[0,1,0,0,1,0,0,1,0,1,2]
W3=[0,1,0,0,1,0,0,1,0,1,2,1]
W5=[0]*9+[1,1,1]
BASE={1:[((0,45,325,515,565,901),W1,1)],
2:[((0,27,195,515,1029,1075,1411),W2,2),((0,27,515,1029,1075,1411,1859),W2,6)],
3:[((0,27,195,515,1029,1075,1411,3075),W3,3),((0,27,195,515,1029,1075,2371,3075),W3,18),((0,27,515,1029,1075,1859,3075,3779),W3,18),((0,27,515,1029,1075,2947,3075,3779),W3,9),((0,27,515,1029,1411,1859,2091,3075),W3,18),((0,27,515,1029,1859,2091,3075,3779),W5,36),((0,515,1029,1565,2245,2565,3461,3629),W5,6)]}
for b,records in BASE.items():
    for A,w,n in records:
        check(A,edges(b),w,range(9))
    print('base b=',b,'orbits=',len(records),'covered=',sum(x[2] for x in records))

# All lifts of the unique b=1 simple simplex through a double internal edge.
A=BASE[1][0][0]; E=edges(1)+[(3,4)]; delta=(1<<9)|(1<<10)
sols=set()
for k in range(len(A)):
    for mask in range(1<<(len(A)-1)):
        B=tuple(a^(delta if i and mask>>(i-1)&1 else 0) for i,a in enumerate(A))
        sols.add(canon(B+(B[k]^delta,)))
assert len(sols)==96
ix={frozenset(e):i for i,e in enumerate(E[:10])}
perms=[]
for left in permutations(range(3)):
    for x,y in [(3,4),(4,3)]:
        p=left+(x,y,5)
        q=[ix[frozenset((p[u],p[v]))] for u,v in E[:10]]+[10]
        assert q[9]==9
        perms.extend([q,q[:9]+[10,9]])
def orbit(B):
    return {canon([sum(1<<p[i] for i in range(11) if x>>i&1) for x in B]) for p in perms}
CERT=[
((0,45,325,515,565,901,1027),12,[0,0,1,0,0,1,0,0,1,2,0]),
((0,45,325,515,565,1027,1413),12,[0,1,1,1,0,0,1,0,0,1,1]),
((0,45,325,515,565,1413,1536),24,[1,0,0,0,1,1,1,0,0,1,1]),
((0,45,325,515,565,1413,1861),12,[1,0,0,0,1,1,1,0,0,1,1]),
((0,45,515,565,1027,1413,1861),24,[2,4,4,1,1,3,1,1,1,8,4]),
((0,45,515,901,1077,1413,1861),12,[0,1,0,0,1,0,0,1,0,1,1])]
for B,n,w in CERT:
    o=orbit(B); assert len(o)==n and o<=sols; sols-=o
    check(B,E,w,range(9))
    print('double internal orbit',n,'MST',mst(B,w),'>=',2*sum(w))
assert not sols
print('ALL EXACT CHECKS PASS')
