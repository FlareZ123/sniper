#!/usr/bin/env python3
"""Exact certificate for the general fixed-BFS cotree obstruction-owner theorem."""
from collections import Counter, defaultdict, deque
from itertools import combinations
import random

def bfs(adj,s):
    ds={s:0}; q=deque([s])
    while q:
        v=q.popleft()
        for w in adj[v]:
            if w not in ds: ds[w]=ds[v]+1; q.append(w)
    return ds

def check(edges,r,b,parents=None,rng=None):
    n=1+max(v for e in edges for v in e)
    adj=[set() for _ in range(n)]
    for u,v in edges: adj[u].add(v); adj[v].add(u)
    d=[bfs(adj,s) for s in range(n)]; h=d[r]
    assert len(h)==n and min(map(len,adj))>=2
    if parents is None:
        parents={v:rng.choice(sorted(w for w in adj[v] if h[w]==h[v]-1)) for v in range(n) if v!=r}
    tree=[set() for _ in range(n)]; children=[set() for _ in range(n)]
    for v,p in parents.items():
        assert p in adj[v] and h[p]+1==h[v]
        tree[v].add(p);tree[p].add(v);children[p].add(v)
    assert bfs(tree,r)==h
    cot=[adj[v]-tree[v] for v in range(n)]
    H={v for v in range(n) if cot[v]}; loc={}; fixed={r,b}; opts=[]
    unseen=H.copy()
    while unseen:
        v=min(unseen); S=set(bfs(cot,v));unseen-=S
        if sum(len(cot[w]) for w in S)>=2*len(S) or S&fixed:fixed|=S
        else:
            for w in S:loc[w]=len(opts)
            opts.append(S)
    q={v:{w for w in cot[v] if h[w]+1==h[v]} for v in H}
    shield={v for v in H if any(h[w]==h[v] for w in cot[v])}
    pure={v for v in range(n) if all(h[w]<h[v] for w in adj[v])}
    rise=[{v for v in range(n) if d[x][v]==h[v]-h[x]} for x in range(n)]
    desc=[set(bfs(children,x)) for x in range(n)]
    bip=not shield; stats=Counter(); clauses=set(); pairs=set()
    for x,y in combinations(range(n),2):
        delta=h[x]-h[y]
        if d[x][b]-d[y][b]!=delta:continue
        diff={v:d[x][v]-d[y][v]-delta for v in range(n)}
        D={v for v in H if diff[v]}
        assert D
        if D&fixed or len({loc[v] for v in D})<len(D):continue
        clauses.add(frozenset(D));pairs.add((x,y));stats['relevant']+=1
        assert abs(delta)<=1 and (d[x][y]-delta)%2==0
        assert not any(diff[u]*diff[v]<0 for u,v in edges)
        if bip:
            for target,sign in [(x,-1),(y,1)]:
                S={v for v in range(n) if sign*diff[v]>0}
                if not S:continue
                bound={u for u in S if adj[u]-S}; assert bound
                ta={v:tree[v]&S for v in S};ds=bfs(ta,target)
                assert ds=={v:d[target][v] for v in S}
                db={u:bfs(ta,u) for u in bound}
                for v in S:
                    assert sign*diff[v]==2+min(db[u][v]+ds[u]-ds[v] for u in bound)
                stats['boundary']+=len(S)
        if delta:
            if delta<0:x,y=y,x
            X=rise[x];assert X==desc[x] and not X&shield and not X&fixed
            assert all(q[v] and v in D for v in X&H)
            for z in X&H:
                assert q[z]<=rise[y]
            leaves={z for z in X if not children[z]}
            assert leaves and leaves<=pure&D
            stats['unequal']+=1
            continue
        X,Y=rise[x],rise[y]
        if X&Y:
            j=min(h[w] for w in X&Y)
            assert not any(v in shield and h[v]<j for v in X|Y)
            owners=[]
            for w in X&Y:
                if h[w]!=j:continue
                p=parents[w]
                for u in q.get(w,set()):
                    if (u in X and p in Y) or (u in Y and p in X):
                        assert u in D and u not in shield
                        owners.append((u,w,p))
            assert owners
            for u,w,p in owners:
                assert (u in desc[x] and p in desc[y]) or (u in desc[y] and p in desc[x])
                assert not any(a in X|Y for a in q[w]-{u})
            stats['ordinary']+=1
            if any(w not in pure for u,w,p in owners):stats['ordinary_nonterminal']+=1
        else:
            assert X==desc[x] and Y==desc[y] and not (X|Y)&shield
            assert not (X|Y)&fixed
            assert (X|Y)&H
            j=min(h[z] for z in (X|Y)&H)
            for z in (X|Y)&H:
                assert q[z] and z in D
                if h[z]!=j:continue
                other=y if z in X else x
                assert other in parents and q[z]<=rise[parents[other]]
                assert all(d[other][w]==j-h[other]+1 for w in q[z])
                if z not in pure:stats['critical_nonterminal']+=1
            stats['critical_equal']+=1
    layers=defaultdict(list)
    for v in range(n):layers[h[v]].append(v)
    c=len(edges)-n+1; leaves=sum(not S for S in children)
    assert leaves<=2*c and max(map(len,layers.values()))<=leaves
    sparse=set()
    for x in range(n):
        for j in (h[x]-1,h[x],h[x]+1):
            for y in layers[j]:
                if x>=y:continue
                delta=h[x]-h[y]
                if d[x][b]-d[y][b]!=delta:continue
                D={v for v in H if d[x][v]-d[y][v]!=delta}
                if D and not D&fixed and len({loc[v] for v in D})==len(D):sparse.add((x,y))
    assert sparse==pairs
    return stats,opts,clauses

def graph(rng,t):
    n=rng.randrange(4,13);E={tuple(sorted((i,(i+1)%n))) for i in range(n)}
    for _ in range(rng.randrange(1,10)):
        u,v=rng.sample(range(n),2);m=rng.randrange(0,7)
        path=[u,*range(n,n+m),v];n+=m
        E.update(tuple(sorted(e)) for e in zip(path,path[1:]))
    return E,n

if __name__=='__main__':
    E={(0,1),(0,4),(0,9),(1,2),(1,5),(2,3),(3,6),(3,8),(4,10),(5,7),(6,7),(8,9),(9,10)}
    P={0:1,1:2,3:2,4:0,5:1,6:3,7:6,8:3,9:8,10:9}
    s,opts,clauses=check(E,2,5,P)
    assert opts==[{0,9},{4,10}]
    assert clauses=={frozenset((9,10)),frozenset((9,4))}
    print('11-vertex forced nonterminal-lower omission:',s,opts,clauses)
    rng=random.Random(6106375);tot=Counter()
    for t in range(5000):
        E,n=graph(rng,t);r,b=rng.sample(range(n),2)
        s,_,_=check(E,r,b,rng=rng);tot.update(s)
    assert all(tot[k]>0 for k in ('unequal','ordinary','ordinary_nonterminal','critical_equal','critical_nonterminal','boundary'))
    print('5000 seeded ear graphs:',dict(tot))
    print('PASS: owner classification, height/parity, boundary formula, sparse enumeration')
