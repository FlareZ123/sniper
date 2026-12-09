#!/usr/bin/env python3
"""Exact certificate and diagnostics for the empty-core port construction."""
from collections import deque
from functools import lru_cache


def graph(k, s):
    assert k >= 3 and s >= 2
    ports = {(i,j): i*(k-1)+(j if j<i else j-1)
             for i in range(k) for j in range(k) if j!=i}
    q = k*(k-1)
    terminals = {(i,h,b):q+2*(i*s+h)+b for i in range(k)
                 for h in range(s) for b in range(2)}
    adj = [set() for _ in range(q+2*k*s)]
    def add(u,v):
        adj[u].add(v); adj[v].add(u)
    for i in range(k):
        p = [ports[i,j] for j in range(k) if j!=i]
        for h,u in enumerate(p):
            for v in p[h+1:]:add(u,v)
        for h in range(s):
            u,v=terminals[i,h,0],terminals[i,h,1]
            add(u,v)
            for w in p:add(u,w);add(v,w)
    for i in range(k):
        for j in range(i+1,k):add(ports[i,j],ports[j,i])
    return adj,ports,terminals


def distances(adj, v):
    dist=[-1]*len(adj);dist[v]=0;queue=deque([v])
    while queue:
        u=queue.popleft()
        for w in adj[u]:
            if dist[w]<0:dist[w]=dist[u]+1;queue.append(w)
    assert min(dist)>=0
    return dist


def exact_alpha(adj):
    masks=[sum(1<<w for w in a) for a in adj]
    @lru_cache(None)
    def solve(mask):
        if not mask:return 0
        u=max((i for i in range(len(adj)) if mask>>i&1),
              key=lambda i:(mask&masks[i]).bit_count())
        b=1<<u
        return max(solve(mask^b),1+solve(mask&~(masks[u]|b)))
    full=(1<<len(adj))-1
    a=solve(full)
    core=[v for v in range(len(adj)) if solve(full^(1<<v))<a]
    return a,core


def check(k,s):
    adj,p,a=graph(k,s)
    even=[];diam=0
    for v in range(len(adj)):
        d=distances(adj,v);diam=max(diam,max(d));even.append(sum(x%2==0 for x in d))
    assert diam==3
    assert set(even[v] for v in p.values())=={2*s+2*k-3}
    assert set(even[v] for v in a.values())=={2*s+k-2}
    assert max(even)==2*s+2*k-3
    # Two disjoint maximum independent sets: choose endpoint b of every private edge.
    for b in range(2):
        I={a[i,h,b] for i in range(k) for h in range(s)}
        assert len(I)==k*s and all(not (adj[v]&I) for v in I)
    # Partition into k blocks, each port clique complete to all its private matching edges.
    # Any independent set inside a block has at most s vertices.
    for i in range(k):
        P={p[i,j] for j in range(k) if j!=i}
        T={a[i,h,b] for h in range(s) for b in range(2)}
        assert all(P-{v} <= adj[v] and T<=adj[v] for v in P)
        for h in range(s):assert a[i,h,1] in adj[a[i,h,0]]
    if k==3 and s==4:
        assert exact_alpha(adj)==(12,[])
        print('30-vertex exact independent-set recurrence:',len(adj),sum(map(len,adj))//2,12,max(even),'core=0')
    return len(adj)


def main():
    total=vertices=0
    for k in range(3,13):
        for s in range(2,21):
            vertices+=check(k,s);total+=1
    print('port families:',total,'BFS roots:',vertices,'PASS')

if __name__=='__main__':main()
