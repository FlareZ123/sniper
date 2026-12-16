#!/usr/bin/env python3
"""Order 14 witness. Search: rewire-sparse-agent22 13 50000 221155 31 35, trial 38554.
Verification: independent component-root recurrence, not the signed extension transform.
"""

N = 14
EDGES = [
 (0,3),(0,10),(1,2),(1,5),(1,6),(1,10),(1,12),
 (2,3),(2,6),(2,8),(2,11),(3,6),(3,9),(4,5),(4,7),
 (4,9),(4,12),(5,9),(5,11),(6,7),(6,10),(7,9),(7,11),
 (8,9),(8,11),(8,12),(9,10),(9,12),(0,13),(2,13),
 (3,13),(7,13),(11,13),(12,13),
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
