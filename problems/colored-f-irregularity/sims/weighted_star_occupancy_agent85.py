#!/usr/bin/env python3
"""Finite diagnostics of arbitrary nonnegative weighted-star occupancy selection.
Run beside multiparent_seed_agent85.py and hierarchical_seed_agent85.py.
These test exact copies and incidence, not the infinite-family proof.
"""
from collections import Counter
from itertools import product, combinations
from random import Random
from math import comb
from multiparent_seed_agent85 import Graph, maps, copies, autos
from hierarchical_seed_agent85 import hierarchical, signatures


def occupancy(S, Q, h):
    return tuple(sum(h[x] == t for x in S.colors if x != 0) for t in sorted(Q.colors) if t != 0)


def make_star(types, directed):
    G=Graph({0:0, **{i+1:c for i,(c,k,d) in enumerate(types)}}, directed)
    for i,(_,k,d) in enumerate(types,1):
        if directed and d<0:G.add(i,0,k)
        else:G.add(0,i,k)
    return G


def construct(S,Q,L,rng):
    r=len(S.colors)-1;k=len(Q.colors)-1
    P=[m for m,w in L.items() if w>0]
    t0=max(range(k),key=lambda j:max(m[j] for m in P))
    s=max(m[t0] for m in P)
    mstar=next(m for m in P if m[t0]==s)
    H=Graph({},Q.directed);pi={};expect=Counter();expected_sets=set();Ts=[];old_components=[];slots=[]
    def vertex(t):
        v=len(H.colors);H.colors[v]=Q.colors[t];pi[v]=t;return v
    def edge(c,v,t):
        if Q.directed and (t,0) in Q.edges:H.add(v,c,Q.edges[t,0])
        else:H.add(c,v,Q.edges[Q.key(0,t)])
    if s>=2:
        t=t0+1;b=r-s;n=1<<b
        allcenters=[];active=[]
        for i in range(n):
            # Modest explicit bipartite active-star hosts: exact bijection only.
            cs=[vertex(0) for _ in range(1+i%2)];ls=[vertex(t) for _ in range(s+(i%2))]
            allcenters.append(cs);old_components.append(set(cs+ls));temp=[]
            for j,c in enumerate(cs):
                adj=ls[:s] if j==0 else ls
                if len(cs)==1:adj=ls
                for v in adj:edge(c,v,t)
                for subset in combinations(adj,s):temp.append((c,subset))
            active.append(temp);Ts.append(len(temp))
        slottypes=[j+1 for j,m in enumerate(mstar) if j!=t0 for _ in range(m)]
        slot_by_comp=[[] for i in range(n)]
        for j,t in enumerate(slottypes,1):
            for begin in range(0,n,1<<j):
                v=vertex(t);block=range(begin,begin+(1<<j));slots.append((v,tuple(block)))
                for i in block:
                    slot_by_comp[i].append(v)
                    for c in allcenters[i]:edge(c,v,t)
        for i,temp in enumerate(active):
            for c,ls in temp:
                leafs=tuple(ls)+tuple(slot_by_comp[i]);vv=frozenset((c,*leafs));ee=frozenset(H.key(v,c) if Q.directed and (pi[v],0) in Q.edges else H.key(c,v) for v in leafs)
                expected_sets.add((vv,ee));expect.update({v:L[mstar] for v in vv})
    else:
        # Single center, 1 or 2 choices per selected leaf fiber.
        c=vertex(0);leafs=[]
        for j,m in enumerate(mstar,1):
            if not m:continue
            ls=[vertex(j) for _ in range(1+(j%2))];leafs.append(ls)
            for v in ls:edge(c,v,j)
        for ls in product(*leafs):
            vv=frozenset((c,*ls));ee=frozenset(H.key(v,c) if Q.directed and (pi[v],0) in Q.edges else H.key(c,v) for v in ls)
            expected_sets.add((vv,ee));expect.update({v:L[mstar] for v in vv})
    actual=Counter();actual_sets=set();zero=0
    for key,f in copies(S,H).items():
        m=occupancy(S,Q,{x:pi[y] for x,y in f.items()})
        w=L.get(m,0)
        if w:actual_sets.add(key);actual.update({v:w for v in key[0]})
        else:zero+=1
    assert actual_sets==expected_sets and actual==expect and len(actual)==len(H.colors)
    for v,block in slots: assert actual[v]==L[mstar]*sum(Ts[i] for i in block)
    return len(H.colors),len(actual_sets),zero,s


def arithmetic(rng):
    tested=0
    for r in range(2,7):
        for k in range(1,5):
            states=[m for m in product(range(r+1),repeat=k) if sum(m)==r]
            for _ in range(25):
                P=[m for m in states if rng.random()<0.3] or [rng.choice(states)]
                t=max(range(k),key=lambda j:max(m[j] for m in P));s=max(m[t] for m in P)
                for chosen in P:
                    if chosen[t]!=s:continue
                    allowed=[m for m in P if all(m[j]<=chosen[j] for j in range(k) if j!=t)]
                    assert allowed==[chosen];tested+=1
    return tested


def main():
    rng=Random(851403303)
    tests=[]
    for i in range(40):
        r=rng.randrange(2,5);directed=i%3!=0
        # All-undirected cases use a distinct center color. Mixed directions and labels otherwise.
        types=[(rng.randrange(1,3),rng.randrange(2),rng.choice([-1,1]) if directed else 1) for _ in range(r)]
        S=make_star(types,directed);qtypes=types.copy()
        if i%4==0:qtypes.append(rng.choice(types))
        Q=make_star(qtypes,directed)
        Homs=list(maps(S,Q,False));assert all(h[0]==0 for h in Homs)
        states={occupancy(S,Q,h) for h in Homs};L={m:rng.randrange(5) for m in states}
        if not any(L.values()):L[next(iter(states))]=1
        if i%5==0:L={m:int(all(x<=1 for x in m)) for m in states}
        # Compare homomorphism precomposition orbits to occupancy classes exactly.
        A=autos(S);classes={}
        for h in Homs:
            m=occupancy(S,Q,h);orbit={tuple(h[a[u]] for u in S.colors) for a in A}
            assert all(occupancy(S,Q,dict(zip(S.colors,f)))==m for f in orbit)
            if m in classes:assert orbit==classes[m]
            classes[m]=orbit
        tests.append(construct(S,Q,L,rng))
    print('OCCUPANCY PASS',len(tests),'literal cases',sum(t[0] for t in tests),'vertices',sum(t[1] for t in tests),'positive copies',sum(t[2] for t in tests),'zero-weight copies',dict(Counter(t[3] for t in tests)))
    print('MAX-FIBER PASS',arithmetic(rng),'finite supports/maximizers')
    # Label-conflicting, genuinely noncore rooted DAGs with Q=S. Identity projection.
    cases=[]
    for dup in (2,3):
        # same-colored repeated out-star leaves; the last leaf has a different arc label to the common sink
        F=Graph(dict(enumerate([0]*(dup+3))),True);sink=dup+2
        for x in range(1,sink):F.add(0,x,0);F.add(x,sink,1 if x<sink-1 else 2)
        S=F.induced(range(sink));layers={sink:1}
        assert any(len(set(h.values()))<len(F.colors) for h in maps(F,F,False))
        cases.append(hierarchical(F,S,S,{x:x for x in S.colors},layers,rng))
        # Add a second sink and conflicting incidences; keep both labels distinct.
        F.colors[sink+1]=0
        for x in range(1,sink-1):F.add(x,sink+1,2)
        F.add(sink-1,sink+1,1)
        layers[sink+1]=1
        cases.append(hierarchical(F,S,S,{x:x for x in S.colors},layers,rng))
    # Multiple sources and sinks around a singleton central height.
    F=Graph({x:0 for x in range(7)},True)
    for e in [(0,2),(1,3),(2,4),(3,4),(4,5),(4,6)]:F.add(*e,0)
    S=F.induced([2,3,4,5,6]);cases.append(hierarchical(F,S,S,{x:x for x in S.colors},{0:1,1:1},rng))
    print('IDENTITY HIERARCHY PASS',len(cases),'cases',sum(x[0] for x in cases),'vertices',sum(x[1] for x in cases),'seed copies',sum(x[2] for x in cases),'literal extensions')

if __name__=='__main__':main()
