#!/usr/bin/env python3
"""Independent exact certificate for P2548 using anchored cyclic prototypes."""
from collections import Counter
from math import isqrt

p=3571
assert all(p%d for d in range(2,isqrt(p)+1))
a,b=1104,2468
assert (a*a-a-1)%p==(b*b-b-1)%p==0
assert a!=b and a*b%p==p-1

def subgroup(x):
    s={1}; y=x%p
    while y!=1:
        assert y not in s
        s.add(y); y=y*x%p
    return s

G=subgroup(a); H=subgroup(b*pow(a,-1,p)%p)
assert len(G)==17 and len(H)==34
assert subgroup(b)==H and G < H and p-1 in H
m=(p-1)//len(G)
assert m==210
g=next(g for g in range(2,p) if len(subgroup(g))==p-1)
log={pow(g,j,p):j for j in range(p-1)}
assert len(log)==p-1
assert G=={pow(g,j,p) for j in range(0,p-1,m)}
assert H=={pow(g,j,p) for j in range(0,p-1,m//2)}
M=(1<<m)-1

def rotate(mask,t):
    return ((mask<<t)|(mask>>(m-t)))&M

prototypes=[]
for j in range(m//2):
    r=pow(g,j,p)
    xs={(1+r*h)%p for h in H}
    assert len(xs)==len(H)
    if 0 in xs: continue
    support={log[x]%m for x in xs}
    if len(support)==len(H):
        prototypes.append(sum(1<<j for j in support))
all_masks=[rotate(s,t) for s in prototypes for t in range(m)]
assert len(set(all_masks))==len(all_masks)
assert all(x.bit_count()==34 for x in all_masks)
counts=Counter(); weights=Counter()
pairmask=(1<<(m//2))-1

def weight(s):
    used=((s|(s>>(m//2)))&pairmask).bit_count()
    return 1<<(m//2-used)

def extend(mask,candidates,k):
    counts[k]+=1
    weights[k]+=weight(mask)
    for i,x in enumerate(candidates):
        assert not mask&x
        extend(mask|x,[y for y in candidates[i+1:] if not x&y],k+1)

for anchor in prototypes:
    extend(anchor,[x for x in all_masks if not anchor&x],1)
N=[1]+[0]*max(counts)
W=[1<<(m//2)]+[0]*max(counts)
for k in sorted(counts):
    assert counts[k]*m%k==0 and weights[k]*m%k==0
    N[k]=counts[k]*m//k
    W[k]=weights[k]*m//k
print('primitive root',g,'prototypes',len(prototypes),'mixed cycles',len(all_masks))
print('anchor incidence counts',dict(sorted(counts.items())))
print('clique counts',N)
print('weighted counts',W)
print('weighted counts mod 17',[x%17 for x in W])
F=sum(W)
print('fixed count',F,'residue',F%17)
assert F%17 not in {pow(2,j,17) for j in range(16)}
