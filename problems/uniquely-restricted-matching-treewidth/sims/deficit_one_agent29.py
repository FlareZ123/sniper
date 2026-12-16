#!/usr/bin/env python3
"""Exact certificate for deficit-one URM gadget. Standard Python, no dependencies."""
from functools import lru_cache
from itertools import combinations

EDGES=((0,1),(0,2),(0,5),(0,6),(0,9),(0,10),(1,2),(1,7),(1,8),(2,3),(2,4),(3,4),(5,6),(7,8),(9,10))
PORTS=((5,6),(0,4),(6,9),(0,9),(0,8,9),(1,8))
EXPECTED={2,6,15,27,31}
def adjacency(n,edges):
    a=[0]*n
    for i,j in edges:
        a[i]|=1<<j;a[j]|=1<<i
    return a
def counter(a,cap=None):
    @lru_cache(None)
    def pm(s):
        if not s:return 1
        i=(s&-s).bit_length()-1
        t=s^(1<<i);q=a[i]&t;total=0
        while q:
            b=q&-q;q^=b;total+=pm(t^b)
            if cap and total>=cap:return cap
        return total
    return pm
def certificate():
    a=adjacency(11,EDGES);F=(1<<11)-1;pm=counter(a)
    union=set()
    for z in range(11):
        assert pm(F^(1<<z))==1
        pairs=[]
        for p,q in combinations(range(6),2):
            if any(pm(F^(1<<z)^(1<<x)^(1<<y)) for x in PORTS[p] for y in PORTS[q] if z not in (x,y) and x!=y):
                pairs.append((p,q))
        def color(p,b):return 1 if p==0 else (b>>(p-1))&1
        feas={b for b in range(32) if all(color(p,b)==color(q,b) for p,q in pairs)}
        union|=feas
        print('expose',z,'compatible-port-pairs',','.join(str(p)+str(q) for p,q in pairs),'allowed',sorted(feas))
    assert union==EXPECTED
    print('gadget relation',sorted(union))
    for b in range(32):
        x,y,z,u,v=(b>>i&1 for i in range(5))
        assert (b in union)==bool(y and x==u and (not v or x) and (not x or z or v))
if __name__=='__main__':
    certificate()
