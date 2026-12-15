#!/usr/bin/env python3
"""Finite diagnostics for marked terminal two-port replacement and auxiliary BFS parent switches."""
from collections import deque
from itertools import product
import random


def bfs(adj, r):
    d,p,q={r:0},{r:r},deque([r])
    while q:
        u=q.popleft()
        for v in sorted(adj[u]):
            if v not in d:
                d[v],p[v]=d[u]+1,u; q.append(v)
    return d,p


def metric(adj):
    return {u:bfs(adj,u)[0] for u in adj}


def graph(edges):
    a={}
    for u,v in edges:
        assert u!=v
        a.setdefault(u,set()).add(v); a.setdefault(v,set()).add(u)
    return a


def is_2conn(adj):
    if len(adj)<3:return False
    for w in adj:
        rest={u:adj[u]-{w} for u in adj if u!=w}
        if len(bfs(rest,next(iter(rest)))[0])!=len(rest):return False
    return True


def cotree(adj,p):
    return {u:{v for v in adj[u] if p[u]!=v and p[v]!=u} for u in adj}


def hole_conditions(H,M):
    return all(not H[u]-M for u in H if u not in M) and all(len(H[u]-M)<=1 for u in H)


def code_collision(d,r,M):
    codes={}
    for u in d:
        key=tuple(d[u][s]-d[r][u] for s in sorted(M))
        if key in codes:return codes[key],u
        codes[key]=u
    return None


def shields(adj,h):
    return {u for u in adj if any(h[u]==h[v] for v in adj[u])}


def pure_binary(adj,h,r,b):
    return {u for u in adj if len(adj[u])==2 and all(h[v]+1==h[u] for v in adj[u])}-{r,b}


def binary_certificate(adj,r,b,p,M,d=None):
    d=metric(adj) if d is None else d; h=d[r]; H=cotree(adj,p)
    if not hole_conditions(H,M):return None
    Sh=shields(adj,h)
    E={v for u in adj if u not in M|Sh for v in H[u] if h[v]==h[u]+1}
    if not E<=pure_binary(adj,h,r,b)&M:return None
    F={u:d[b][u]-h[u] for u in adj}
    for u in adj:
        if u in M:continue
        if any(h[v]+1==h[u] and F[u]>=F[v] for v in H[u]):
            if not any(d[u][s]+h[u]==h[s] for s in (M-E)|Sh):return None
    return E


def switched_certificate(adj,r,b,p,M,d=None):
    """New exact constructive criterion: choose marked-head BFS parents to remove offending rising edges."""
    d=metric(adj) if d is None else d; h=d[r]; H=cotree(adj,p)
    if not hole_conditions(H,M):return None
    Sh=shields(adj,h); E=set(); q=dict(p)
    for v in adj:
        U={u for u in adj[v]-M-Sh if h[u]+1==h[v]}
        if len(U)>1:
            if v not in pure_binary(adj,h,r,b)&M:return None
            E.add(v)
        elif U and v in M:
            q[v]=next(iter(U))
        elif U:
            assert q[v]==next(iter(U))
    # The theorem says this new tree satisfies the original binary criterion
    # iff the downward-contact/support condition holds for this E.
    F={u:d[b][u]-h[u] for u in adj}
    for u in adj:
        if u in M:continue
        if any(h[v]+1==h[u] and F[u]>=F[v] for v in H[u]):
            if not any(d[u][s]+h[u]==h[s] for s in (M-E)|Sh):return None
    assert binary_certificate(adj,r,b,q,M,d)==E
    return q,E


def compress(adj,r,b,p,M,regions):
    """Replace disjoint fully marked rising-boundary regions by internal shortest port paths."""
    d=metric(adj); h=d[r]; U=set().union(*regions) if regions else set()
    assert sum(map(len,regions))==len(U) and U<=M-{r,b}
    outside=set(adj)-U
    new={u:adj[u]&outside for u in outside}; q={u:p[u] for u in outside}; paths=[]
    for S in regions:
        ports=set().union(*(adj[u]-S for u in S))
        assert len(ports)==2 and ports<=outside
        a,c=sorted(ports)
        assert all(h[v]+1==h[u] for u in S for v in adj[u]-S)
        H={u:adj[u]&(S|ports) for u in S|ports}; H[a].discard(c); H[c].discard(a)
        dh,ph=bfs(H,a); assert len(dh)==len(H)
        P=[c]
        while P[-1]!=a:P.append(ph[P[-1]])
        P=P[::-1]; L=len(P)-1; assert L>=abs(h[a]-h[c])+2
        for v in P[1:-1]:new[v]=set()
        for x,y in zip(P,P[1:]):new[x].add(y); new[y].add(x)
        # Both boundary edges can be tree edges except L=2.
        for k in range(1,L):
            v=P[k]; left=h[a]+k; right=h[c]+L-k
            q[v]=P[k-1] if left<=right else P[k+1]
        if L>2:
            q[P[1]]=a; q[P[-2]]=c
        paths.append(P)
    assert set(q)==set(new)
    assert is_2conn(new)
    D=metric(new)
    assert all(D[x][y]==d[x][y] for x in new for y in new)
    assert all(q[x] in new[x] and h[q[x]]+1==h[x] for x in new if x!=r)
    assert hole_conditions(cotree(new,q),M&set(new))
    return new,q,M&set(new),paths


def component_states(adj,p,r,b):
    H=cotree(adj,p); seen=set(); free=[]
    for u in H:
        if not H[u] or u in seen:continue
        S={u};Q=deque([u]);seen.add(u)
        while Q:
            for v in H[Q.popleft()]-seen:S.add(v);seen.add(v);Q.append(v)
        if not S&{r,b} and sum(len(H[v]) for v in S)==2*(len(S)-1):free.append(sorted(S))
    full={r,b}|{v for v in H if H[v]}
    for holes in product(*free):yield full-set(holes)


def explicit():
    # Outer cycle 0-1-3-4-5-2-0; marked module 6,7,8,
    # ports 1,2. Hole 2 has rising edges to nonterminal 6,7.
    a=graph([(0,1),(1,3),(3,4),(4,5),(5,2),(2,0),
             (1,6),(2,6),(1,7),(2,7),(6,8),(7,8)])
    p={0:0,1:0,2:0,3:1,4:3,5:2,6:1,7:1,8:6};r=0;b=4
    M={0,4,5,6,7,8}; assert M in list(component_states(a,p,r,b))
    assert is_2conn(a) and binary_certificate(a,r,b,p,M) is None
    assert switched_certificate(a,r,b,p,M) is None
    red,q,m,paths=compress(a,r,b,p,M,[{6,7,8}])
    assert binary_certificate(red,r,b,q,m)=={6}
    assert code_collision(metric(a),r,M) is None
    print('strict contraction example',paths,'marks',sorted(M))


def random_switches(count=1500):
    rng=random.Random(257)
    stats=[0,0,0,0]; example=None
    for _ in range(count):
        n=rng.randrange(3,8);edges={(i,(i+1)%n) for i in range(n)}
        for j in range(rng.randrange(6)):
            a,c=rng.sample(range(n),2);k=rng.randrange(4)
            if k:
                P=[a]+list(range(n,n+k))+[c];n+=k;edges.update(zip(P,P[1:]))
            else:edges.add((a,c))
        adj=graph(edges);r,b=rng.sample(range(n),2);d=metric(adj);p=bfs(adj,r)[1]
        for M in component_states(adj,p,r,b):
            stats[0]+=1
            old=binary_certificate(adj,r,b,p,M,d)
            new=switched_certificate(adj,r,b,p,M,d)
            if old is not None:stats[1]+=1;assert new is not None
            if new is not None:
                stats[2]+=1;assert code_collision(d,r,M) is None
                if old is None:
                    stats[3]+=1
                    if example is None:example=(n,sorted(tuple(sorted(e)) for e in edges),r,b,p,sorted(M),new)
    assert stats[3]>0
    print('switch sample all/old/new/new-only:',stats,'first new-only:',example)


if __name__=='__main__':
    explicit();random_switches()
