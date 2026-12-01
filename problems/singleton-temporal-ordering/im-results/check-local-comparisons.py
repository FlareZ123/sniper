#!/usr/bin/env python3
"""Finite regression for local comparison orientation theorem (not proof)."""
from itertools import combinations, permutations
from collections import defaultdict

def timed_reach(n, E, order, directed):
    out = []
    for s in range(n):
        reached = {s}
        for i in order:
            x, y = E[i]
            if directed:
                if x in reached: reached.add(y)
            elif x in reached or y in reached:
                reached.update((x,y))
        out.append(frozenset(reached))
    return tuple(out)

def legal_pairs(E, directed):
    if directed:
        return [(i,j) for i,j in combinations(range(len(E)),2) if E[i][1] == E[j][0] or E[j][1] == E[i][0]]
    return [(i,j) for i,j in combinations(range(len(E)),2) if set(E[i]) & set(E[j])]

def topological(m, orient):
    out = [[] for _ in range(m)]
    indeg = [0]*m
    for a,b in orient: out[a].append(b); indeg[b] += 1
    stack = [i for i in range(m) if indeg[i] == 0]
    result = []
    while stack:
        x = stack.pop(); result.append(x)
        for y in out[x]:
            indeg[y] -= 1
            if indeg[y] == 0: stack.append(y)
    return result if len(result) == m else None

def compare_reach(n,E,orient,directed):
    arcs = defaultdict(list)
    for i,(u,v) in enumerate(E):
        arcs[u].append((i,v))
        if not directed: arcs[v].append((i,u))
    def walk(v,prev,seen,reached):
        for i,w in arcs[v]:
            if w not in seen and (prev is None or (prev,i) in orient):
                reached.add(w); walk(w,i,seen|{w},reached)
    out=[]
    for s in range(n):
        reached={s}; walk(s,None,{s},reached); out.append(frozenset(reached))
    return tuple(out)

def check(n,directed):
    all_edges = list(permutations(range(n),2) if directed else combinations(range(n),2))
    graphs=orientations=acyclic=orders=0
    for mask in range(1<<len(all_edges)):
        E = [e for i,e in enumerate(all_edges) if mask>>i&1]
        P=legal_pairs(E,directed); graphs+=1
        expected=set()
        for order in permutations(range(len(E))):
            expected.add(timed_reach(n,E,order,directed)); orders+=1
        got=set()
        for bitmask in range(1<<len(P)):
            O={p[::-1] if bitmask>>i&1 else p for i,p in enumerate(P)}; orientations+=1
            order=topological(len(E),O)
            if order is None: continue
            acyclic+=1
            R=compare_reach(n,E,O,directed)
            assert R==timed_reach(n,E,order,directed),(n,E,O,R,order)
            got.add(R)
        assert expected==got,(n,E,len(expected),len(got))
    return graphs,orientations,acyclic,orders

if __name__=='__main__':
    for n,d in [(1,False),(2,False),(3,False),(4,False),(1,True),(2,True),(3,True)]:
        print(n,d,check(n,d))
