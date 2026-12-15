#!/usr/bin/env python3
"""Exact local condition for binary-sink/strict-contact rounding; finite checks only."""
from collections import deque
from itertools import product, combinations


def distances(adj, r):
    d, p, q = {r: 0}, {r: r}, deque([r])
    while q:
        u = q.popleft()
        for v in sorted(adj[u]):
            if v not in d:
                d[v], p[v] = d[u]+1, u
                q.append(v)
    return d, p


def graph_data(n, edges, r, b, parent=None):
    adj = [set() for _ in range(n)]
    for u,v in edges:
        assert 0 <= u < n and 0 <= v < n and u != v
        adj[u].add(v); adj[v].add(u)
    h,p = distances(adj,r)
    assert len(h)==n and r!=b and min(map(len,adj))>=2
    if parent is not None:
        p=parent
    assert p[r]==r and all(p[v] in adj[v] and h[p[v]]+1==h[v] for v in range(n) if v!=r)
    # Validate connectivity after deleting each vertex.
    for w in range(n):
        u = next(v for v in range(n) if v!=w)
        seen, q = {u}, deque([u])
        while q:
            for v in adj[q.popleft()]-seen-{w}:
                seen.add(v); q.append(v)
        assert len(seen)==n-1
    d = [distances(adj,v)[0] for v in range(n)]
    H = [set() for _ in range(n)]
    for u,v in edges:
        if p[u]!=v and p[v]!=u:
            H[u].add(v); H[v].add(u)
    F = [d[b][v]-h[v] for v in range(n)]
    shield = {v for v in range(n) if any(h[u]==h[v] for u in adj[v])}
    sinks = {v for v in range(n) if len(adj[v])==2 and all(h[u]+1==h[v] for u in adj[v])}-{r,b}
    seen=set(); comps=[]
    for u in range(n):
        if u in seen or not H[u]: continue
        c={u}; q=deque([u]); seen.add(u)
        while q:
            for v in H[q.popleft()]-seen:
                seen.add(v); c.add(v); q.append(v)
        if not c&{r,b} and sum(len(H[v]) for v in c)==2*(len(c)-1):
            comps.append(sorted(c))
    return h,p,d,H,F,shield,sinks,comps,{r,b}|{v for v in range(n) if H[v]}


def certify(data, holes):
    h,p,d,H,F,shield,sinks,comps,full = data
    holes=set(holes); M=full-holes
    # Smallest E required by condition (A).
    E={v for u in holes-shield for v in H[u] if h[v]==h[u]+1}
    if not E<=sinks&M: return None
    for u in holes:
        if any(h[v]+1==h[u] and F[u]>=F[v] for v in H[u]):
            if not any(d[u][t]+h[u]==h[t] for t in (M-E)|shield): return None
    return M,E


def collision(data, M):
    h,p,d,*_ = data
    code={}
    for v in range(len(h)):
        c=tuple(d[v][s]-h[v] for s in sorted(M))
        if c in code: return code[c],v
        code[c]=v
    return None


def check_instance(n, edges, r, b, parent=None):
    data=graph_data(n,edges,r,b,parent)
    h,p,d,H,F,shield,sinks,comps,full=data
    stats=[0,0,0,0,0]
    for holes in product(*comps):
        stats[0]+=1
        cert=certify(data,holes)
        if cert is None: continue
        M,E=cert; stats[1]+=1
        assert collision(data,M) is None,(n,edges,r,b,p,holes,M,E)
        strict=all(F[u]<F[v] for u in holes for v in H[u])
        if not strict: stats[2]+=1
        if E: stats[3]+=1
        if any(h[v]+1==h[u] and F[u]>=F[v] for u in holes for v in H[u]): stats[4]+=1
    return stats


def negative_control():
    edges=[(0,1),(0,5),(1,2),(1,6),(2,3),(3,4),(4,5),(5,6)]
    data=graph_data(7,edges,0,3,{0:0,1:0,5:0,2:1,6:1,4:5,3:2})
    h,p,d,H,F,shield,sinks,comps,full=data
    assert comps==[[5,6]] and F[5]==F[6]
    # tau(v) = minimum number of cotree edges in a shortest path from b.
    tau={3:0}
    for v in sorted(range(7),key=lambda v:d[3][v]):
        if v==3:continue
        tau[v]=min(tau[u]+int(u in H[v]) for u in range(7)
                   if (p[v]==u or p[u]==v or u in H[v]) and d[3][u]+1==d[3][v])
    assert tau[6]<tau[5]
    assert collision(data,full-{6})==(5,6)
    assert collision(data,full-{5}) is None
    assert certify(data,[6]) is None
    assert certify(data,[5]) is not None
    print('tau negative control:',F[5],tau[5],tau[6],collision(data,full-{6}))


def ear_graphs(seed=57, count=1500):
    import random
    rng=random.Random(seed)
    for _ in range(count):
        n=rng.randrange(3,8); E={(i,(i+1)%n) for i in range(n)}
        for _ in range(rng.randrange(0,6)):
            a,b=rng.sample(range(n),2)
            k=rng.randrange(0,4)
            if k:
                path=[a]+list(range(n,n+k))+[b]; n+=k
                E.update(zip(path,path[1:]))
            else: E.add((a,b))
        E=sorted({tuple(sorted(e)) for e in E})
        r,b=rng.sample(range(n),2)
        yield n,E,r,b


def main():
    negative_control()
    total=[0]*5
    for n,E,r,b in ear_graphs():
        for i,k in enumerate(check_instance(n,E,r,b)):total[i]+=k
    assert total[1]>0 and total[2]>0 and total[3]>0 and total[4]>0
    print('ear sample: all / certified / nonstrict / shared binary allowed / supported downward:',total)


if __name__=='__main__':main()
