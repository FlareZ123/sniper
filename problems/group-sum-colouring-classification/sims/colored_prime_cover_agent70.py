#!/usr/bin/env python3
"""Exact structural diagnostics for the colored prime-cover lemma (stdlib)."""
from collections import Counter
from itertools import combinations, product
from random import Random


def adjacency(n, edges):
    a = [[] for _ in range(n)]
    for i, (u, v, c) in enumerate(edges):
        a[u].append((v, i, 1)); a[v].append((u, i, -1))
    return a


def connected(a, removed=()):
    removed = set(removed)
    start = next((i for i in range(len(a)) if i not in removed), None)
    if start is None:
        return True
    seen = {start}; q = [start]
    for u in q:
        for v, _, _ in a[u]:
            if v not in seen and v not in removed:
                seen.add(v); q.append(v)
    return len(seen) == len(a) - len(removed)


def girth(n, edges):
    a = adjacency(n, edges); best = n+1
    for i, (u, v, _) in enumerate(edges):
        d = {u: 0}; q = [u]
        for w in q:
            if d[w]+1 >= best: continue
            for z, j, _ in a[w]:
                if j == i or z in d: continue
                d[z] = d[w]+1; q.append(z)
        if v in d: best = min(best, d[v]+1)
    return best


def constraints(n, edges, D, limit):
    a = adjacency(n, edges); cs = set(); walks = 0
    def add(seq):
        k = Counter()
        for i, s in seq: k[i] += s
        k = tuple(sorted((i, v) for i, v in k.items() if v))
        assert k, 'edge-neutral short walk'
        if k[0][1] < 0: k = tuple((i, -v) for i,v in k)
        cs.add(k)
    for c, d in combinations(range(D), 2):
        used = set()
        for i, (u,v,col) in enumerate(edges):
            if col not in (c,d) or i in used: continue
            start = u; cur = v; prev = i; seq = [(i,1)]; used.add(i)
            while cur != start:
                z,j,s = next((z,j,s) for z,j,s in a[cur]
                             if j != prev and edges[j][2] in (c,d))
                seq.append((j,s)); used.add(j); prev,cur=j,z
            add(seq)
    colored = len(cs)
    def dfs(start, cur, seq):
        nonlocal walks
        if len(seq) >= 2 and cur == start and seq[-1][0] != seq[0][0]:
            add(seq); walks += 1
        if len(seq)+1 >= limit: return
        for v,j,s in a[cur]:
            if j != seq[-1][0]: dfs(start,v,seq+[(j,s)])
    if limit > 2:
        for u in range(n):
            for v,j,s in a[u]: dfs(u,v,[(j,s)])
    return cs, colored, walks


def voltage(edges, cs, p):
    bylast = [[] for _ in edges]; v = []
    for c in cs: bylast[c[-1][0]].append(c)
    for i, rows in enumerate(bylast):
        bad = set()
        for c in rows:
            a = c[-1][1] % p
            b = sum(x*v[j] for j,x in c[:-1]) % p
            if a: bad.add(-b*pow(a,-1,p)%p)
            elif not b: raise ValueError('zero final coefficient')
        try: v.append(next(x for x in range(p) if x not in bad))
        except StopIteration: raise ValueError('no greedy voltage')
    assert all(sum(x*v[j] for j,x in c)%p for c in cs)
    return v


def lift(n, edges, p, v):
    return [(u*p+i, w*p+(i+x)%p, c) for (u,w,c),x in zip(edges,v)
            for i in range(p)]


def at_least_edge_conn(n, edges, D):
    """All root-terminal cuts by integral augmenting paths, parallel aware."""
    cap = [Counter() for _ in range(n)]
    for u,v,_ in edges: cap[u][v]+=1; cap[v][u]+=1
    for t in range(1,n):
        res = [c.copy() for c in cap]; f = 0
        while f < D:
            par = {0: -1}; q = [0]
            for u in q:
                if t in par: break
                for v,c in res[u].items():
                    if c>0 and v not in par: par[v]=u; q.append(v)
            if t not in par: return False
            v=t
            while v:
                u=par[v]; res[u][v]-=1; res[v][u]+=1; v=u
            f+=1
    return True


def random_base(s,D,rng):
    edges=[]
    for c in range(D):
        pp=list(range(s)); rng.shuffle(pp)
        edges += [(u,s+pp[u],c) for u in range(s)]
    return edges


def main():
    rng=Random(7020261206); bases=lifts=walks=colored=0
    sharp=0
    for s,D,p,limit,trials in [(1,3,7,6,1),(2,3,13,6,4),
        (3,3,17,6,4),(4,3,19,6,4),(3,4,31,6,3),
        (3,5,43,6,2),(4,6,7,2,2),(3,7,11,2,2)]:
        for _ in range(trials):
            while True:
                e=random_base(s,D,rng); n=2*s
                if connected(adjacency(n,e)): break
            b=girth(n,e); cs,c,w=constraints(n,e,D,min(3*b,limit))
            v=voltage(e,cs,p); le=lift(n,e,p,v); N=n*p
            assert at_least_edge_conn(N,le,D)
            assert girth(N,le)>=min(3*b,limit)
            if D==3 and N<=80:
                a=adjacency(N,le)
                assert all(connected(a,T) for T in combinations(range(N),2))
            if s==1 and D==3:
                assert girth(N,le)==6; sharp+=1
            bases+=1; lifts+=1; walks+=w; colored+=c
    # Exhaust every voltage on the 3-edge dipole for small prime sheets.
    e=[(0,1,c) for c in range(3)]
    for p in (3,5,7):
        for v in product(range(p),repeat=3):
            if len(set(v))!=3: continue
            le=lift(2,e,p,v)
            assert at_least_edge_conn(2*p,le,3)
            assert girth(2*p,le)<=6
            lifts+=1
    print(f'PASS {bases} colored bases, {lifts} exact lift mincuts, '
          f'{walks} short walks, {colored} bichromatic cycles, {sharp} sharp triple-girth witness')

if __name__=='__main__': main()
