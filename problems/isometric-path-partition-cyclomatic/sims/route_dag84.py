"""Required-edge shortest routes in a positive weighted multigraph.
Independent literal simple-path oracle; loops and parallel threads retain IDs.
"""
from random import Random
from math import inf
from heapq import heappop, heappush


def distances(n,E,s):
    g=[[] for _ in range(n)]
    for i,(u,v,w) in enumerate(E):
        g[u].append((v,w));g[v].append((u,w))
    d=[inf]*n;d[s]=0;q=[(0,s)]
    while q:
        x,u=heappop(q)
        if x!=d[u]:continue
        for v,w in g[u]:
            if x+w<d[v]:d[v]=x+w;heappush(q,(d[v],v))
    return d


def required_shortest_route(n,E,s,t,allowed,required):
    """Return edge IDs of a globally shortest s-t route in allowed edges
    containing every required edge; None iff no such route exists."""
    if not required<=allowed:return None
    a=distances(n,E,s);b=distances(n,E,t)
    if a[t]==inf:return None
    G=[[] for _ in range(n)];arc={}
    for i in allowed:
        u,v,w=E[i]
        if a[u]+w+b[v]!=a[t]:u,v=v,u
        if a[u]+w+b[v]==a[t]:
            assert a[v]==a[u]+w
            G[u].append((v,i));arc[i]=(u,v)
    if not required<=arc.keys():return None
    order=sorted(required,key=lambda i:(a[arc[i][0]],i))
    def segment(u,v):
        parent={u:None};Q=[u]
        for x in Q:
            if x==v:break
            for y,i in G[x]:
                if y not in parent:parent[y]=(x,i);Q.append(y)
        if v not in parent:return None
        out=[]
        while v!=u:v,i=parent[v];out.append(i)
        return out[::-1]
    cur=s;out=[]
    for i in order:
        u,v=arc[i];p=segment(cur,u)
        if p is None:return None
        out.extend(p);out.append(i);cur=v
    p=segment(cur,t)
    return None if p is None else out+p


def literal(n,E,s,t):
    g=[[] for _ in range(n)]
    for i,(u,v,w) in enumerate(E):
        g[u].append((v,w,i));g[v].append((u,w,i))
    opt=inf;paths=[]
    def dfs(u,vis,ids,d):
        nonlocal opt,paths
        if d>opt:return
        if u==t:
            if d<opt:opt=d;paths=[]
            paths.append(frozenset(ids));return
        for v,w,i in g[u]:
            if v not in vis:dfs(v,vis|{v},ids+[i],d+w)
    dfs(s,{s},[],0);return opt,paths


def test(n,E,rng):
    checks=0
    for s in range(n):
        for t in range(n):
            d,P=literal(n,E,s,t)
            for _ in range(10):
                A={i for i in range(len(E)) if rng.random()<.75}
                R={i for i in range(len(E)) if rng.random()<.20}
                if rng.random()<.75:R&=A
                expected=any(R<=p<=A for p in P)
                q=required_shortest_route(n,E,s,t,A,R)
                assert (q is not None)==expected,(n,E,s,t,A,R,P,q)
                if q is not None:
                    assert R<=set(q)<=A and len(set(q))==len(q)
                    u=s;seen={s};w=0
                    for i in q:
                        x,y,l=E[i];assert u in (x,y);u=y if u==x else x
                        assert u not in seen;seen.add(u);w+=l
                    assert u==t and w==d
                checks+=1
    return checks


if __name__=='__main__':
    rng=Random(840504);count=0
    for _ in range(400):
        n=rng.randrange(1,8);E=[]
        # Connected spanning tree, then parallel edges and loops; weights often tie.
        for v in range(1,n):E.append((v,rng.randrange(v),rng.randrange(1,5)))
        for j in range(rng.randrange(10)):
            E.append((rng.randrange(n),rng.randrange(n),rng.randrange(1,5)))
        count+=test(n,E,rng)
    print({'weighted_multigraphs':400,'route_constraint_checks':count})
    print('PASS: shortest-path DAG with assigned required/forbidden threads')
