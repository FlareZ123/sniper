#!/usr/bin/env python3
"""Exact synchronous skew forcing for two even subdivisions of a 13-vertex graph."""
EDGES = [(0,1),(0,8),(0,9),(0,10),(1,2),(1,4),(1,6),(1,11),(2,3),(2,12),(3,4),(3,5),(3,8),(3,10),(3,12),(4,9),(4,10),(5,7),(5,11),(6,8)]
def graph(r):
    n=13+4*r
    adj=[0]*n
    p=list(range(13,13+2*r)); q=list(range(13+2*r,n))
    edges=[e for e in EDGES if e not in [(0,8),(3,4)]]
    for path in ([0]+p+[8],[3]+q+[4]): edges.extend(zip(path,path[1:]))
    for u,v in edges: adj[u]|=1<<v;adj[v]|=1<<u
    return adj,p,q

def trace(adj,seed):
    blue=sum(1<<v for v in seed); full=(1<<len(adj))-1
    rounds=[]
    while blue!=full:
        targets=0
        for row in adj:
            white=row&~blue
            if white and white&(white-1)==0: targets|=white
        if not targets: return None
        rounds.append(frozenset(v for v in range(len(adj)) if targets>>v&1))
        blue|=targets
    return rounds

def slow_expected(p,q):
    blocks=[[5],[1],[8]]+[[v] for v in p[::2][::-1]]+[[10]]+[[v] for v in q[1::2][::-1]]+[[3],[2,12]]+[[v] for v in q[::2]]+[[4],[0]]+[[v] for v in p[1::2]]+[[6],[11],[7]]
    return list(map(frozenset,blocks))

if __name__=='__main__':
    for r in range(2,257):
        adj,p,q=graph(r)
        slow=trace(adj,[9]); fast=trace(adj,[0]); empty=trace(adj,[])
        assert empty is None
        assert slow==slow_expected(p,q),(r,slow)
        assert len(slow)==4*r+11
        assert len(fast)<=r+3,(r,len(fast))
    print('255 exact schedule checks passed, 2 <= r <= 256')
