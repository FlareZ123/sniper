#!/usr/bin/env python3
"""Independent component-root recurrence, not the signed extension transform."""
from itertools import combinations

N = 13
EDGES = [
 (0,1),(0,2),(0,3),(0,6),(0,7),(0,10),
 (1,2),(1,3),(1,4),(1,8),(1,10),(1,11),
 (2,7),(2,11),(3,5),(3,9),(4,6),(4,7),(4,9),
 (5,7),(5,8),(5,10),(5,11),(6,8),(6,9),(7,9),(7,11),(8,10),
 (2,12),(9,12),(10,12),
]

def component_counts(n, edges):
    adj = [0]*n
    for u,v in edges:
        assert 0 <= u < n and 0 <= v < n and u != v and not adj[u]>>v&1
        adj[u] |= 1<<v
        adj[v] |= 1<<u
    a = [1]*(1<<n)
    c = [0]*(1<<n)
    for s in range(1,1<<n):
        b=s&-s
        a[s]=a[s^b]<<((adj[b.bit_length()-1]&(s^b)).bit_count())
        c[s]=a[s]
        u=(s-1)&s
        while u:
            if u&b:
                c[s]-=c[u]*a[s^u]
            u=(u-1)&s
    return adj,a,c

if __name__=="__main__":
    adj,a,c=component_counts(N,EDGES)
    assert c[-1]==1<<(len(EDGES)-1)
    print("order",N,"edges",len(EDGES),"connected",c[-1])
    full=(1<<N)-1
    best=max((sum(c[s]*c[full^s] for s in range(1,full) if s>>u&1 and not s>>v&1),u,v)
             for u,v in combinations(range(N),2) if not adj[u]>>v&1)
    print("maximum nonadjacent two-terminal split count",best,"doubling target",1<<(len(EDGES)-2))
    assert best[0]==262161428
