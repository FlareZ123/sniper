#!/usr/bin/env python3
"""Read exact residual systems from cactus_symbolic93.py --leaves 4 --json FILE.
Check every residual forces the split/concentrated pendant-cycle family.
"""
from cactus_symbolic93 import *
import sys
C=cases(topologies(2,4));A,B=C[714],C[716]
assert A.T.cycles==B.T.cycles==((0,),(1,))
assert A.T.bridges==((0,4),(1,2),(2,4),(2,6),(3,6),(4,8),(5,8),(6,7),(8,9))
assert B.T.bridges==((0,2),(1,2),(2,6),(3,4),(4,5),(4,6),(6,8),(7,8),(8,9))
d=11;X=tuple(L(var(d,i)) for i in range(d));Y=tuple(R(var(d,i)) for i in range(d))
h,k,a,b,c=(Y[i] for i in (6,10,7,8,4))
P=[]
for H,K,U,V in ((h,k,a,b),(k,h,b,a)):
    x=(H,K,U,V,c,U,H,V,K,H,K)
    for i,j,s,t in ((h,k,a,b),(k,h,b,a)):
        y=(i,j,s,t,c,h,h,a,b,k,k)
        P.append(tuple(sub(v,w) for v,w in zip(X+Y,x+y)))
res=json.load(open(sys.argv[1]));assert len(res)==5
for i,(u,v,E,I,iso) in enumerate(res):
    assert (u,v)==(714,716) and not iso
    E=tuple(map(tuple,E));hit=[j for j,p in enumerate(P) if all(not any(reduce(E,row,True)) for row in p)]
    assert hit,(i,E)
    print('residual',i,'rank',len(E),'family orientations',hit)
print('PASS: all five residual systems imply the stated family')
