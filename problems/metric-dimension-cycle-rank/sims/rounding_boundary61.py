#!/usr/bin/env python3
"""Exact replay of the marked-subtree boundary rule and single-free-edge theorem."""
from collections import Counter
from itertools import combinations
import random
from rounding_owners61 import bfs, graph


def check(edges,r,b,parents=None,rng=None):
    n=1+max(v for e in edges for v in e)
    adj=[set() for _ in range(n)]
    for u,v in edges: adj[u].add(v); adj[v].add(u)
    d=[bfs(adj,s) for s in range(n)]; h=d[r]
    if parents is None:
        parents={v:rng.choice(sorted(w for w in adj[v] if h[w]==h[v]-1)) for v in range(n) if v!=r}
    tree=[set() for _ in range(n)]; children=[set() for _ in range(n)]
    for v,p in parents.items():
        tree[v].add(p);tree[p].add(v);children[p].add(v)
    assert bfs(tree,r)==h
    cot=[adj[v]-tree[v] for v in range(n)]
    H={v for v in range(n) if cot[v]}; comps=[];loc={}; unseen=H.copy()
    while unseen:
        v=min(unseen); S=set(bfs(cot,v));unseen-=S
        for w in S:loc[w]=len(comps)
        comps.append(S)
    desc=[set(bfs(children,v)) for v in range(n)]
    rise=[{v for v in range(n) if d[x][v]==h[v]-h[x]} for x in range(n)]
    shield={v for v in H if any(h[w]==h[v] for w in cot[v])}
    pure={v for v in range(n) if all(h[w]<h[v] for w in adj[v])}
    free=[S for S in comps if b not in S and sum(len(cot[w]) for w in S)==2*(len(S)-1)]
    fixed={r,b}|set().union(*(S for S in comps if S not in free))
    stat=Counter(); boundary={}
    for s in range(n):
        if s==r:continue
        P=desc[s]; crosses=[(v,w) for v in P for w in cot[v] if w not in P]
        assert crosses, (s,edges,parents)
        k=min(min(h[v],h[w]) for v,w in crosses)
        earliest=[(v,w) for v,w in crosses if min(h[v],h[w])==k]
        horizontal=[v for v,w in earliest if h[v]==h[w]]
        outgoing=[v for v,w in earliest if h[v]<h[w]]
        if horizontal: V=set(horizontal);kind='horizontal'
        elif outgoing: V=set(outgoing);kind='outgoing'
        else: V={v for v,w in earliest};kind='incoming'
        boundary[s]=V;stat['support_'+kind]+=len(V)
        assert all(v in P for v in V)
    for x,y in combinations(range(n),2):
        delta=h[x]-h[y]
        if d[x][b]-d[y][b]!=delta:continue
        D={v for v in H if d[x][v]-d[y][v]!=delta}
        assert D
        if D&fixed or len({loc[v] for v in D})<len(D):continue
        stat['pairs']+=1
        if delta:
            if delta<0:x,y=y,x;delta=-delta
            owners={v for v in desc[x] if not children[v]}
            assert owners<=pure
        else:
            X,Y=rise[x],rise[y]
            if X&Y:
                j=min(h[w] for w in X&Y)
                owners={u for w in X&Y if h[w]==j for u in cot[w] if h[u]+1==j and ((u in X and parents[w] in Y) or (u in Y and parents[w] in X))}
            else:
                j=min(h[w] for w in (X|Y)&H)
                owners={v for v in (X|Y)&H if h[v]==j}
        assert owners and owners<=D
        for s,V in boundary.items():
            if d[x][s]-d[y][s]==delta:
                assert not owners&V,(edges,r,b,parents,x,y,s,V,owners,D)
                stat['boundary_checks']+=len(V)
        if len(D)==1:
            u=next(iter(D));S=comps[loc[u]]
            if len(S)==2:
                v=next(iter(S-{u}))
                if h[u]==h[v] or (h[u]>h[v] and u not in pure) or (h[u]<h[v] and v in pure):
                    raise AssertionError(('binary safe',edges,r,b,parents,x,y,u,v))
            if all(h[v]==h[u]+1 and v in pure and cot[v]=={u} for v in S-{u}):
                raise AssertionError(('binary star center safe',edges,r,b,parents,x,y,u,S))
            stat['unary']+=1
    if len(comps)==1:
        stat['connected_H']+=1
        if not free: holes=set()
        else:
            assert len(free)==1 and b not in H
            holes={min(boundary[b])}
        M=H-holes|{r,b}; codes={tuple(d[x][m]-h[x] for m in sorted(M)) for x in range(n)}
        assert len(codes)==n
        stat['connected_H_rounding']+=1
        if any(h[u]==h[v] for u in H for v in cot[u]):stat['connected_H_horizontal']+=1
        if any(h[u]<h[v] and v not in pure for u in H for v in cot[u]):stat['connected_H_nonterminal']+=1
    return stat

if __name__=='__main__':
    rng=random.Random(6106376); totals=Counter()
    for t in range(5000):
        E,n=graph(rng,t); r,b=rng.sample(range(n),2)
        totals.update(check(E,r,b,rng=rng))
    assert all(totals[k] for k in ('support_horizontal','support_outgoing','support_incoming','pairs','unary','connected_H_nonterminal','connected_H_horizontal'))
    print('5000 seeded ear graphs:',dict(totals))
    print('PASS: all marked-subtree boundary owners, connected cotree rounding, binary unary cases')
