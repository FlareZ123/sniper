#!/usr/bin/env python3
"""Direct regression for arbitrary subdivision-corona deletion formulas.
Requires subdivision_corona_agent35.py (literal bit-mask checker).
"""
from itertools import combinations, product
from collections import Counter
from subdivision_corona_agent35 import direct, connected, make


def predicted(n, core, t):
    d = [0] * n
    neighbors = [set() for _ in range(n)]
    for u,v in core:
        d[u] += 1
        d[v] += 1
        neighbors[u].add(v)
        neighbors[v].add(u)
    w = [d[v]-t[v]-1 for v in range(n)]
    subsets = [{v for v in range(n) if mask >> v & 1} for mask in range(1 << n)]
    f = [sum(w[v] for v in X)-sum(u in X and v in X for u,v in core) for X in subsets]
    A = max(f)
    m = sum(t)+len(core)
    av = [max(val for X,val in zip(subsets,f) if v in X) for v in range(n)]
    leaf_edge, core_edge, core_vertex = [],[],[]
    for v in range(n):
        if d[v] == 0:
            leaf_edge.append(t[v]+1)
        else:
            leaf_edge.append(A-av[v]-1)
        if t[v] >= 2:
            A2=max(val + (v in X) for X,val in zip(subsets,f))
            core_edge.append(1+A-A2)
        elif d[v] == 0:
            core_edge.append(2)
        elif d[v] == 1:
            u=next(iter(neighbors[v]))
            A2=max(val-2*(u in X) for X,val in zip(subsets,f) if v not in X)
            core_edge.append(1+A-A2)
        else:
            A2=max(val+(v in X) for X,val in zip(subsets,f) if v in X or neighbors[v]-X)
            core_edge.append(1+A-A2)
        Av=max(val for X,val in zip(subsets,f) if v not in X and neighbors[v] <= X)
        core_vertex.append(t[v]+A-Av+sum(d[u]==1 for u in neighbors[v]))
    internal={}
    for u,v in core:
        A2=max(val-int(u in X or v in X) for X,val in zip(subsets,f))
        internal[u,v]=(A-av[v]+int(d[v]==1),A-av[u]+int(d[u]==1),-1+A-A2)
    return m-A,leaf_edge,core_edge,core_vertex,internal,w


def check(n,core,t,cnt):
    N,edges,pend,inter=make(n,core,t)
    c,L,C,V,I,w=predicted(n,core,t)
    assert direct(N,edges)==c
    cnt['coronas']+=1
    evalues=[]
    vvalues=[]
    def edge(e,delta):
        got=direct(N,[f for f in edges if f!=e])-c
        assert got==delta,('edge',n,core,t,e,got,delta)
        cnt['edge_deletions']+=1
        evalues.append(got)
    def vertex(v,delta):
        got=direct(N,edges,v)-c
        assert got==delta,('vertex',n,core,t,v,got,delta)
        cnt['vertex_deletions']+=1
        vvalues.append(got)
    for v,a,l in pend:
        edge((v,a),C[v]); edge((a,l),L[v])
        vertex(a,C[v]-1); vertex(l,L[v]-1)
    for u,v,a in inter:
        x,y,z=I[u,v]
        edge((u,a),x); edge((v,a),y); vertex(a,z)
    for v in range(n):
        vertex(v,V[v])
    assert all(x>=0 for x in evalues)==all(x<0 for x in w)
    assert all(x>0 for x in evalues)==all(x<=-2 for x in w)
    assert all(x>=0 for x in vvalues)==(n==1)
    assert not all(x==0 for x in evalues)
    assert not all(x==0 for x in vvalues)


def main():
    cnt=Counter()
    for n in range(1,5):
        pairs=list(combinations(range(n),2))
        for mult in product(range(4 if n<=3 else 3),repeat=len(pairs)):
            core=[e for e,k in zip(pairs,mult) for _ in range(k)]
            if not connected(n,core): continue
            for t in product(range(1,4),repeat=n):
                if n+2*sum(t)+len(core)<=17:
                    check(n,core,t,cnt)
    print(dict(sorted(cnt.items())))
    print('PASS')

if __name__=='__main__': main()
