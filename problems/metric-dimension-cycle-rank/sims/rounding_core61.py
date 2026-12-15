#!/usr/bin/env python3
"""Exact certificates for coupled fixed-BFS cotree endpoint rounding (A61)."""
from collections import deque
from itertools import combinations, product

BASE = [(0,1),(0,5),(0,17),(1,2),(1,7),(1,9),(2,3),(2,8),
 (3,4),(3,6),(3,11),(3,18),(3,23),(4,5),(4,10),(4,14),
 (5,6),(5,12),(5,24),(7,14),(8,26),(9,10),(11,13),(11,15),
 (12,13),(15,16),(16,17),(17,20),(17,21),(18,19),(19,20),
 (21,22),(22,23),(24,25),(25,26)]
COT = [(1,2),(1,7),(1,9),(3,6),(8,26),(11,13),(15,16),(17,20),(17,21)]
R,B=4,14

def bfs(adj,s,exclude=-1):
    ds={s:0}; q=deque([s])
    while q:
        v=q.popleft()
        for w in adj[v]:
            if w!=exclude and w not in ds:
                ds[w]=ds[v]+1; q.append(w)
    return ds

def family(k):
    assert k>=2
    edges=set(BASE); cot=set(COT); tips=[20,21]; first=[18,23]
    for t in range(27,27+3*(k-2),3):
        edges.update((min(a,b),max(a,b)) for a,b in [(3,t),(t,t+1),(t+1,t+2),(t+2,17)])
        cot.add((17,t+2)); first.append(t);tips.append(t+2)
    n=27+3*(k-2);adj=[set() for _ in range(n)];tree=[set() for _ in range(n)]
    for u,v in edges:
        adj[u].add(v);adj[v].add(u)
        if (u,v) not in cot:tree[u].add(v);tree[v].add(u)
    d=[bfs(adj,s) for s in range(n)];h=d[R]
    assert len(edges-cot)==n-1 and bfs(tree,R)==h and len(h)==n
    for v in range(n):assert len(bfs(adj,0 if v else 1,v))==n-1
    opts=[(1,2,7,9),(3,6),(8,26),(11,13),(15,16),(17,*tips)]
    loc={v:i for i,S in enumerate(opts) for v in S}
    assert R not in loc and B not in loc
    for i,S in enumerate(opts):
        ca={v:set() for v in S}
        for u,v in cot:
            if u in ca:assert v in ca;ca[u].add(v);ca[v].add(u)
            elif v in ca:raise AssertionError('component crosses')
        assert len(bfs(ca,S[0]))==len(S) and sum(map(len,ca.values()))==2*(len(S)-1)
    assert set(loc)==set(v for e in cot for v in e)
    clauses={}; paircount=0
    for x,y in combinations(range(n),2):
        delta=h[x]-h[y]
        if d[x][B]-d[y][B]!=delta:continue
        diff={v:d[x][v]-d[y][v]-delta for v in range(n)}
        D=[v for v in loc if diff[v]]
        assert D
        if len({loc[v] for v in D})<len(D):continue
        c=frozenset(D);clauses.setdefault(c,(x,y));paircount+=1
        for sign,target in [(-1,x),(1,y)]:
            S={v for v in range(n) if sign*diff[v]>0}
            if S:
                assert target in S
                ta={v:tree[v]&S for v in S}
                assert bfs(ta,target)=={v:d[target][v] for v in S}
        assert not any(diff[u]*diff[v]<0 for u,v in edges)
    forced={frozenset((26,)),frozenset((13,)),frozenset((6,17))}
    for t in tips:forced|={frozenset((3,t)),frozenset((6,t))}
    assert forced<=set(clauses)
    for (x,y),s in [((3,6),{6,17})]+[((17,t),{3,t}) for t in tips]+[((6,a),{6,t}) for a,t in zip(first,tips)]:
        assert d[x][B]-h[x]==d[y][B]-h[y]
        assert {v for v in loc if d[x][v]-h[x]!=d[y][v]-h[y]}==s
    fixed={1,8,11,16}; removed={2,7,9,26,13,15}
    reduced={c-fixed for c in clauses if not c&removed}
    assert reduced==forced-{frozenset((26,)),frozenset((13,))}
    good=[]
    for a,z in product(opts[1],opts[5]):
        holes=fixed|{a,z};marks=({R,B}|set(loc))-holes
        collision=any(c<=holes for c in clauses)
        codes={tuple(d[x][v]-h[x] for v in sorted(marks)) for x in range(n)}
        assert collision==(len(codes)!=n)
        if not collision:good.append((a,z))
    assert good==[(3,17)]
    if k==2:
        assert len(clauses)==16
        allgood=[holes for holes in product(*opts) if not any(c<=set(holes) for c in clauses)]
        assert len(allgood)==7 and all(z[1]==3 and z[-1]==17 for z in allgood)
    return n,len(edges),len(clauses),paircount

if __name__=='__main__':
    for k in [2,3,4,8,16,32]:
        print('k, n, edges, clauses, relevant pairs:',k,*family(k))
    print('PASS: coupled core, exact DRS, sign-subtree certificate')
