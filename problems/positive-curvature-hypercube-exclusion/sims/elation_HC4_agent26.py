#!/usr/bin/env python3
"""Exact F8 elation-semibiplane certificates for H(C4)-e, no search."""
from itertools import product,combinations

# F_8 = F_2[X]/(X^3+X+1). The degree-three polynomial has no F2 root.
P=11
Q=8
def mul(a,b):
    z=0
    while b:
        if b&1:z^=a
        b>>=1;a<<=1
        if a&Q:a^=P
    return z

def adj(a,b):
    x,y=a;s,t=b
    return ((mul(x,s)^y^t)&~1)==0

V=list(product(range(Q),range(0,Q,2)))
NB={v:{w for w in V if adj(v,w)} for v in V}
assert all(len(NB[v])==Q for v in V)
assert all(len(NB[v]&NB[w])==(0 if v[0]==w[0] else 2) for v,w in combinations(V,2))

# Points: a,i0..i3,t0..t3. Blocks: A0..A3,W0..W3.
POINTS=['a']+[f'i{k}' for k in range(4)]+[f't{k}' for k in range(4)]
BLOCKS=[f'A{k}' for k in range(4)]+[f'W{k}' for k in range(4)]
ED=set()
for k in range(4):
    l=(k+1)%4
    ED.update([('a',f'A{k}'),(f'i{k}',f'A{k}'),(f'i{k}',f'W{k}'),(f'i{l}',f'W{k}'),(f't{k}',f'W{k}'),(f't{k}',f'A{k}'),(f't{k}',f'A{l}')])
assert len(ED)==28
CERT={
 ('a','A0'): ([(0,0),(0,6),(5,0),(2,2),(1,2),(7,0),(1,0),(6,6),(2,4)],
              [(1,6),(0,0),(1,0),(2,0),(5,6),(7,6),(6,4),(4,6)]),
 ('i0','A0'): ([(0,0),(6,2),(5,0),(2,2),(1,2),(4,0),(1,0),(6,6),(2,4)],
               [(7,0),(0,0),(1,0),(2,0),(1,4),(7,6),(6,4),(4,6)]),
 ('i0','W0'): ([(0,0),(4,4),(2,0),(6,6),(3,4),(1,0),(5,0),(1,2),(5,4)],
               [(1,0),(0,0),(2,0),(3,0),(6,6),(4,2),(6,4),(0,4)]),
 ('t0','A0'): ([(0,0),(6,2),(5,0),(2,2),(1,2),(4,0),(1,0),(6,6),(4,2)],
               [(5,0),(0,0),(1,0),(2,0),(1,4),(7,6),(6,4),(0,2)]),
 ('t0','W0'): ([(0,0),(2,2),(4,0),(3,6),(6,0),(1,0),(5,0),(1,2),(5,4)],
               [(1,0),(0,0),(2,0),(3,0),(6,4),(1,4),(7,4),(5,2)]),
}
# Dihedral actions on C4; edge k = {k,k+1}.
AUT=[]
for s,b in product([1,-1],range(4)):
    f=lambda i:(s*i+b)%4
    g=lambda k:f(k) if s==1 else f(k+1)
    a={'a':'a'}
    for k in range(4):
        a[f'i{k}']=f'i{f(k)}';a[f'A{k}']=f'A{f(k)}'
        a[f't{k}']=f't{g(k)}';a[f'W{k}']=f'W{g(k)}'
    assert {(a[u],a[v]) for u,v in ED}==ED
    AUT.append(a)
covered=set();checks=0
for e,(pv,bv) in CERT.items():
    assert len(pv)==len(set(pv))==9 and len(bv)==len(set(bv))==8
    assert set(pv)<=set(V) and set(bv)<=set(V)
    A=dict(zip(POINTS,pv));B=dict(zip(BLOCKS,bv))
    assert not adj(A[e[0]],B[e[1]])
    for u,v in ED-{e}:
        assert adj(A[u],B[v]);checks+=1
    orbit={(a[e[0]],a[e[1]]) for a in AUT}
    assert not covered&orbit;covered|=orbit
    print('PASS',e,'orbit size',len(orbit))
assert covered==ED and checks==135
print('PASS: 5 exact embeddings, 135 incidences, all 28 deletions.')
