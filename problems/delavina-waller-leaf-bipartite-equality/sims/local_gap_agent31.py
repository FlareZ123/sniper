#!/usr/bin/env python3
"""Exact small-instance checks of the local-independence gap constructions."""
from itertools import combinations
from functools import lru_cache


def graph(p, sizes, cycles=0):
    adj = [0] * (p + 2 * sum(sizes) + 4 * cycles)
    def edge(u, v):
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    q = p
    for d in sizes:
        X, Y = range(q, q+d), range(q+d, q+2*d)
        for r in range(p):
            for x in X:
                edge(r, x)
        for a,b in combinations(Y, 2):
            edge(a,b)
        for i,x in enumerate(X):
            for j,y in enumerate(Y):
                if i != j:
                    edge(x,y)
        q += 2*d
    for _ in range(cycles):
        for r in range(p):
            edge(r,q); edge(r,q+3)
        for i in range(q,q+3):
            edge(i,i+1)
        q += 4
    return adj


def exact(adj, p):
    n=len(adj); full=(1<<n)-1
    def bits(m):
        while m:
            z=m&-m; m-=z; yield z.bit_length()-1
    def masks(k):
        for tup in combinations(range(n),k):
            yield sum(1<<v for v in tup)
    def connected(s):
        if not s: return False
        reached=s&-s; q=reached
        while q:
            z=q&-q; q-=z
            x=adj[z.bit_length()-1]&s&~reached
            reached|=x; q|=x
        return reached==s
    def dominates(s):
        d=s
        for v in bits(s): d|=adj[v]
        return d==full
    def bipartite(s):
        while s:
            a=s&-s; b=0; q=a
            while q:
                z=q&-q; q-=z
                v=z.bit_length()-1; w=adj[v]&s
                if z&a:
                    if w&a: return False
                    x=w&~b; b|=x; q|=x
                else:
                    if w&b: return False
                    x=w&~a; a|=x; q|=x
            s&=~(a|b)
        return True
    @lru_cache(None)
    def alpha(s):
        if not s: return 0
        z=s&-s; v=z.bit_length()-1; t=s^z
        return max(alpha(t),1+alpha(t&~adj[v]))
    mu=max(alpha(a) for a in adj)
    b=next(k for k in range(n,0,-1) if any(bipartite(s) for s in masks(k)))
    gamma=next(k for k in range(1,n+1) if any(dominates(s) and connected(s) for s in masks(k)))
    # For p-root multi-block examples, deleting all roots disconnects;
    # verify all smaller separators directly. No single-block kappa claim.
    kappa=None
    if not connected(full^((1<<p)-1)):
        kappa=next(k for k in range(p+1) if any(not connected(full^s) for s in masks(k)))
    return b,gamma,mu,kappa


def check(p,s,d,t):
    assert s+t>=1 and d>=3
    g=graph(p,[d]*s,t)
    predicted=(max(p+s*(d+1)+3*t, s*(d+1)+4*t),
               1+2*(s+t),max(d*s+2*t,p+1,d-1))
    got=exact(g,p)
    assert got[:3]==predicted, (p,s,d,t,got,predicted)
    if s+t>=2 and not t and d>=p: assert got[3]==p
    if s+t>=2 and t and p<=2: assert got[3]==p
    print((p,s,d,t),'order',len(g),'b,gamma,mu,kappa',got,flush=True)


if __name__=='__main__':
    cases=[(1,0,3,1),(1,0,3,2),(1,1,3,0),(1,1,3,1),
           (1,1,3,2),(1,2,3,0),(1,2,3,1),(2,0,3,2),
           (2,1,3,0),(2,1,3,1),(2,1,3,2),(2,2,3,0),
           (3,2,3,0),(4,2,4,0),(2,2,4,0)]
    for case in cases: check(*case)
    print('PASS',len(cases),'exact graphs')
