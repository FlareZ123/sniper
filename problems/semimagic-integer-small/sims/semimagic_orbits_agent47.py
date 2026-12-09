"""Exact dual-normal symmetry orbit partition (numpy integer arithmetic).
Usage: ./affine dump | python3 semimagic_orbits_agent47.py
"""
import sys
import numpy as np
from itertools import permutations
from math import gcd
W=np.loadtxt(sys.stdin,dtype=np.int64)
assert W.shape==(7813,10)
T=np.zeros((16,10),dtype=np.int64)
for i in range(3):
    for j in range(3):
        T[4*i+j,3*i+j]=1
for i in range(3):
    T[4*i+3,9]=T[12+i,9]=1
    for j in range(3):
        T[4*i+3,3*i+j]=-1
        T[12+i,3*j+i]=-1
T[15,9]=1
T[15]-=T[12:15].sum(axis=0)
M=[]
for p in permutations(range(4)):
    for q in permutations(range(4)):
        for tr in (0,1):
            x=T.reshape(4,4,10)[list(p)][:,list(q)]
            if tr: x=x.transpose(1,0,2)
            M.append(np.vstack([x[:3,:3].reshape(9,10),x[0].sum(axis=0)]))
M=np.array(M)
def canonical(w):
    g=gcd(*map(int,w))
    w=tuple(int(x)//g for x in w)
    return w if next(x for x in w if x)>0 else tuple(-x for x in w)
S={tuple(w) for w in W}
assert all(canonical(t) in S for t in T)
orbits=[]
while S:
    w=np.array(min(S))
    O={canonical(a) for a in w@M}
    assert O<=S
    S-=O
    rep=min(O,key=lambda w:(sum(abs(x) for x in w),sum(x!=0 for x in w),max(map(abs,w)),abs(w[9]),w))
    orbits.append((len(O),rep))
sizes=[]
for n,w in sorted(orbits,key=lambda x:(sum(abs(t) for t in x[1]),x[0],x[1])):
    print(n,w)
    sizes.append(n)
assert sizes==[16,72,144,288,96,144,144,576,9,576,576,576,36,96,288,576,576,576,144,288,1152,288,576]
print('orbits',len(orbits),'total',sum(sizes))
