#!/usr/bin/env python3
"""Exact constant-size certificate for URM deficit-one hardness on Konig graphs."""
from functools import lru_cache
from itertools import combinations
TREE=((1,0),(2,0),(3,0),(4,3),(5,2),(6,3))
ADDED=((1,4),(2,3)) # zero-based indices of tree edges
PORTS=((0,1,2,5),(3,6),(0,2,5),(4,6),(4,6),(0,1))
RELATION={2,15,18,30,31}
N=13
EDGES=tuple((u,7+i) for i,e in enumerate(TREE) for u in e)+tuple((7+i,7+j) for i,j in ADDED)
A=[0]*N
for u,v in EDGES:A[u]|=1<<v;A[v]|=1<<u
@lru_cache(None)
def pm(s):
    if not s:return 1
    i=(s&-s).bit_length()-1;t=s^(1<<i);q=A[i]&t;total=0
    while q:
        b=q&-q;q^=b;total+=pm(t^b)
    return total

def main():
    F=(1<<N)-1;union=set()
    for z in range(N):
        c=pm(F^(1<<z));assert c==int(z<7)
        if not c:continue
        pairs=[(i,j)for i,j in combinations(range(6),2) if any(pm(F^(1<<z)^(1<<x)^(1<<y)) for x in PORTS[i] for y in PORTS[j] if z not in (x,y) and x!=y)]
        feasible={b for b in range(32)if all((1 if i==0 else b>>(i-1)&1)==(1 if j==0 else b>>(j-1)&1)for i,j in pairs)}
        print('expose',z,'compatible-port-pairs',','.join(str(i)+str(j) for i,j in pairs),'allowed',sorted(feasible));union|=feasible
    assert union==RELATION
    for b in range(32):
        z,t,x,u,y=(b>>i&1 for i in range(5))
        assert (b in union)==bool(t and x==u and (not z or x) and (not x or y or z))
    print('gadget relation',sorted(union))
if __name__=='__main__':main()
