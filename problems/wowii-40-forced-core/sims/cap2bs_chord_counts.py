"""Exact counts of normalized sharp CAP2-BS chord patterns.
Vertices 0..p-1; q_i's two selected labels are i and (i+1)%p.
Root s=0 may not have a chord. For other labels every nonincident q
is a candidate. The selected cycle is forced iff the chord dependency
multidigraph is acyclic. Count by sink inclusion-exclusion, and compare
with direct enumeration for p<=5.
"""
from functools import cache

def candidates(p):
    return [(v, (1<<i)|(1<<((i+1)%p)))
            for v in range(1,p) for i in range(p)
            if v not in (i,(i+1)%p)]

def count(p):
    edges=candidates(p)
    heads=[[] for _ in range(p)]
    for v,m in edges: heads[v].append(m)
    full=(1<<p)-1
    # s=0 is always a sink; arcs pointing to it cannot close a cycle.
    @cache
    def F(U):
        if not U: return 1
        free=[sum(not(m&U) for m in heads[v]) for v in range(p)]
        ans=0; T=U
        while T:
            power=sum(free[v] for v in range(p) if (T>>v)&1)
            ans += (1 if T.bit_count()%2 else -1)*(1<<power)*F(U^T)
            T=(T-1)&U
        return ans
    return F(full^1)

def brute(p):
    edges=candidates(p); full=(1<<p)-1; ans=0
    for mask in range(1<<len(edges)):
        adj=[0]*p
        for k,(v,m) in enumerate(edges):
            if mask>>k&1: adj[v]|=m
        U=full
        while U:
            T=sum(1<<v for v in range(p) if U>>v&1 and not adj[v]&U)
            if not T: break
            U^=T
        ans+=not U
    return ans

if __name__=='__main__':
    for p in range(2,13):
        c=count(p)
        if p<=5: assert c==brute(p)
        print(p,c,c*(1<<(3*p-2)))
