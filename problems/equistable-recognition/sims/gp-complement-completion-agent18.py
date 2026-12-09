#!/usr/bin/env python3
"""Exact replay of complement completion, with old pair witnesses."""
from itertools import combinations
from pathlib import Path
import runpy
shared=runpy.run_path(str(Path(__file__).with_name('scec-robust-gates-agent18.py')))
Graph,bits,mask,Solver,mkbase=(shared[k] for k in ('Graph','bits','mask','Solver','mkbase'))

def complete(Q,k=5):
    H=Graph();n=len(Q.names);V=[[H.vertex(('clone',v,i)) for i in range(k)] for v in range(n)]
    for C in V:H.clique(C)
    for u,v in combinations(range(n),2):
        if Q.adj[u]>>v&1:
            for x in V[u]:
                for y in V[v]:H.edge(x,y)
    edge_vertices={}
    for u in range(n*k):
        for v in bits(H.adj[u]&~((1<<(u+1))-1)):
            if v>=n*k:continue
            s=H.vertex(('simplicial',u,v));H.edge(s,u);H.edge(s,v);edge_vertices[s]=(u,v)
    cs=[mask(x for v in bits(C) for x in V[v]) for C in Q.cliques()]
    cs += [mask([s,u,v]) for s,(u,v) in edge_vertices.items()]
    assert set(cs)==set(H.cliques())
    assert all(H.adj[s]==mask([u,v]) and H.adj[u]>>v&1 for s,(u,v) in edge_vertices.items())
    return H,V,edge_vertices,cs

def verify(Q):
    B=Solver(Q);n=len(Q.names);bad=next(((u,v) for u,v in combinations(range(n),2) if not Q.adj[u]>>v&1 and B.solve([u,v]) is None),None)
    H,V,E,cs=complete(Q);N=len(H.names);k=len(V[0]);count=0
    if bad:
        u,v=bad
        assert Solver(H).solve([V[u][0],V[v][0]]) is None
        return N,len(cs),0,False
    cache={}
    for u,v in combinations(range(N),2):
        if H.adj[u]>>v&1:continue
        old=[w for w in (u,v) if w<n*k];new=[w for w in (u,v) if w>=n*k]
        forbid={x for s in new for x in E[s]};required=tuple(sorted(w//k for w in old))
        if required not in cache:cache[required]=B.solve(required)
        sol=cache[required];assert sol is not None
        selected=[]
        for a in bits(sol):
            c=next((x for x in old if x//k==a),None)
            if c is None:c=next(x for x in V[a] if x not in forbid)
            assert c not in forbid;selected.append(c)
        S=mask(selected)
        S|=mask(s for s,(x,y) in E.items() if not (S>>x&1 or S>>y&1))
        assert S>>u&1 and S>>v&1
        assert all((S&C).bit_count()==1 for C in cs)
        count+=1
    return N,len(cs),count,True

if __name__=='__main__':
    tests=[]
    for n in range(1,4):
        P=list(combinations(range(n),2))
        for z in range(1<<len(P)):tests.append(mkbase(n,[e for i,e in enumerate(P) if z>>i&1]))
    tests+=[mkbase(n,[(i,(i+1)%n) for i in range(n)]) for n in (4,5,6)]
    tests+=[mkbase(n,[(i,i+1) for i in range(n-1)]) for n in (4,5,6)]
    tests += [mkbase(6,[(0,1),(0,2),(1,2),(0,3),(1,4),(2,5)])]
    total=0;ys=ns=0
    for Q in tests:
        z=verify(Q);print(len(Q.names),z,flush=True);total+=z[2];ys+=z[-1];ns+=not z[-1]
    print('PASS',len(tests),'graphs',ys,'YES',ns,'NO',total,'pair witnesses')
