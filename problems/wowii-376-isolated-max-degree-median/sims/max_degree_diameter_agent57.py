#!/usr/bin/env python3
"""Independent diagnostic for the maximum-degree-isolate diameter bounds."""
from functools import lru_cache
import networkx as nx


def total_domination(g):
    root = next(iter(g))
    parent = {root: None}
    order = [root]
    for v in order:
        for w in g[v]:
            if w != parent[v]:
                parent[w] = v
                order.append(w)
    inf = len(g)+1
    dp = {}
    for v in reversed(order):
        children = [w for w in g[v] if parent[w] == v]
        for s in (0,1):
            # State whether any child is selected, preserving parent/own selection.
            f = [s,inf]
            for w in children:
                a,b = dp[w,0,s],dp[w,1,s]
                f = [f[0]+a,min(f[1]+a,f[0]+b,f[1]+b)]
                f = [min(inf,x) for x in f]
            dp[v,s,0] = f[1]
            dp[v,s,1] = min(f)
    return min(dp[root,s,0] for s in (0,1))


def data(g):
    delta=max(dict(g.degree()).values())
    q={v for v in g if g.degree(v)==delta and all(g.degree(w)<delta for w in g[v])}
    t=total_domination(g)
    return delta,q,t,nx.diameter(g)


def extremizer(delta,k):
    assert delta>=3 and k>=1
    g=nx.Graph()
    p=[]
    D=set();Q=set(); omitted=[]
    def vertex(kind):
        v=len(g);g.add_node(v)
        if kind in ('B','W','b','C'): D.add(v)
        if kind in ('B','O','C'): Q.add(v)
        if kind=='O': omitted.append(v)
        return v
    def append(kind):
        v=vertex(kind)
        if p:g.add_edge(p[-1],v)
        p.append(v)
        return v
    append('L');append('B');append('W');append('B')
    for _ in range(k-1):
        append('U')
        if delta==3:append('O')
        append('U');append('B');append('W');append('B')
    append('L')
    for v in omitted:
        b,c=vertex('b'),vertex('C')
        g.add_edges_from([(v,b),(b,c)])
    for v in sorted(Q):
        for _ in range(delta-g.degree(v)):
            g.add_edge(v,vertex('L'))
    assert nx.is_tree(g)
    assert all(any(w in D for w in g[v]) for v in g)
    actual_delta,actual_q,t,d=data(g)
    assert actual_delta==delta and actual_q==Q and t==len(D)==len(Q)+k
    assert d==len(p)-1==(6*k-2 if delta==3 else 5*k-1)
    return g


def main():
    nchecked=0; tight={3:0,4:0}; maxratio={}
    for n in range(3,17):
        for g in nx.nonisomorphic_trees(n):
            delta,q,t,d=data(g); k=t-len(q)
            if delta<3:continue
            b=6*k-2 if delta==3 else 5*k-1
            assert k>=1 and d<=b,(n,delta,len(q),t,d)
            nchecked+=1
            if d==b:tight[min(delta,4)]+=1
    print('nonisomorphic trees of order 3..16 with Delta>=3:',nchecked,'PASS; equality counts',tight)
    cases=0
    for delta in range(3,10):
        for k in range(1,21):
            extremizer(delta,k);cases+=1
    print('explicit sharp families:',cases,'PASS')

if __name__=='__main__':main()
