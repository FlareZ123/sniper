#!/usr/bin/env python3
import itertools
import networkx as nx

def core(r):
    g=nx.MultiGraph(); P=[('p',i) for i in range(4)]
    g.add_edges_from(itertools.combinations(P,2)); d=r-4
    for i,p in enumerate(P):
        if d==0: continue
        a,b=('a',i),('b',i)
        if d%2==0:
            g.add_edges_from([(p,a)]*(d//2)+[(p,b)]*(d//2)+[(a,b)]*(r-d//2))
        else:
            c=('c',i)
            g.add_edges_from([(p,a)]*d+[(a,b)]*((r-d)//2)+[(a,c)]*((r-d)//2)+[(b,c)]*((r+d)//2))
    assert nx.is_connected(g) and all(g.degree(v)==r-(v in P) for v in g)
    return g,P

def check(r):
    B,P=core(r); pairings=[[(0,i)]+[tuple(j for j in (1,2,3) if j!=i)] for i in (1,2,3)]
    Q=nx.Graph(); slots={v:[] for v in B}; free={v:(v,None,0) for v in P}
    for a,b,k in B.edges(keys=True):
        x,y=(a,b,k),(b,a,k); slots[a].append(x); slots[b].append(y); Q.add_edge(x,y)
    for v in P: slots[v].append(free[v])
    for v in B: Q.add_edges_from(itertools.combinations(slots[v],2)); assert len(slots[v])==r
    G=[]
    for pp in pairings:
        R=Q.copy();R.add_edges_from((free[P[a]],free[P[b]]) for a,b in pp)
        assert nx.is_connected(R) and all(R.degree(v)==r for v in R)
        for v in R:
            H=R.subgraph(R[v]); cs=list(nx.connected_components(H)); assert sorted(map(len,cs))==[1,r-1] and all(H.subgraph(c).number_of_edges()==len(c)*(len(c)-1)//2 for c in cs)
        G.append(R)
    def f(v,p):
        if v is None:return None
        return (v[0],p[v[1]])
    def morph(p,R,S):
        def m(x):return (f(x[0],p),f(x[1],p),x[2])
        assert {frozenset((m(x),m(y))) for x,y in R.edges}=={frozenset(e) for e in S.edges}
        return m
    for i,RR in zip((1,2,3),G):
        p=list(range(4));p[1],p[i]=p[i],p[1];m=morph(p,G[0],RR)
        assert m(free[P[1]])==free[P[i]] and m(free[P[0]])==free[P[0]]
    arc=(free[P[1]],free[P[0]]); orbit=set()
    for p in itertools.permutations(range(4)):
        if {frozenset((p[a],p[b])) for a,b in pairings[0]}=={frozenset(e) for e in pairings[0]}:
            m=morph(p,G[0],G[0]);orbit.add(tuple(map(m,arc)))
    assert len(orbit)==4
    print(r,len(G[0]),'3 repairs, 4 oriented marked arcs PASS')

if __name__=='__main__':
    for r in range(4,11):check(r)
