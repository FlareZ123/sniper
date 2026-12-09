#!/usr/bin/env python3
"""Direct replay of planar component repair and complete multipartite classification."""
import importlib.util
from pathlib import Path
_spec=importlib.util.spec_from_file_location('cographic',Path(__file__).with_name('cographic-hamiltonian-agent34.py'))
c=importlib.util.module_from_spec(_spec);_spec.loader.exec_module(c)
from itertools import combinations
import networkx as nx

def parts(n,m=1):
    if n==0:yield ()
    else:
        for a in range(m,n+1):
            for p in parts(n-a,a):yield (a,)+p

def multipartite(nmax=10):
    cnt=0;yes=0
    for n in range(4,nmax+1):
        for P in parts(n):
            if n-max(P)<3:continue
            v=sum(([i]*x for i,x in enumerate(P)),[])
            E=[(i,j) for i,j in combinations(range(n),2) if v[i]!=v[j]]
            expected=n<=5 or n==6 and max(P)==3
            ans=bool(c.classify(n,E)[0]);assert ans==expected,(P,ans)
            cnt+=1;yes+=ans
    print('multipartite PASS',cnt,'profiles',yes,'positive',flush=True)

def star_map(E,S,p):
    n=len(S);idx={frozenset(e):i for i,e in enumerate(E)}
    return [idx[frozenset((S[p(i)%n],S[(p(i)+1)%n]))] for i in range(n)]

def cross_rows(E1,E2,S1,S2,p):
    n=len(S1);j={v:i for i,v in enumerate(S1)};r=star_map(E2,S2,p)
    idx={frozenset(e):i for i,e in enumerate(E2)}
    ring={idx[frozenset((S2[i],S2[(i+1)%n]))] for i in range(n)}
    rows=[]
    for u,v in E1:
        cc=c.components(n,E2,ring-{r[j[u]],r[j[v]]});assert len(set(cc))==2
        cut=frozenset(i for i,(a,b) in enumerate(E2) if cc[a]!=cc[b]);rows.append(cut)
    return rows

def planar_repair():
    A=[(0,3),(0,5),(0,6),(1,2),(1,5),(1,6),(2,4),(2,6),(3,4),(3,5),(4,5),(4,6)]
    B=[(0,3),(0,4),(0,6),(1,3),(1,5),(1,6),(2,3),(2,4),(2,5),(3,5),(3,6),(4,6)]
    for E in (A,B):
        G=nx.Graph(E);assert nx.check_planarity(G)[0] and nx.node_connectivity(G)>=3
    assert c.classify(7,A)[0] is None
    assert c.classify(7,B)[0] is not None
    SA=(0,3,5,4,2,1,6);SB=(0,4,2,3,5,1,6)
    R=cross_rows(A,B,SA,SB,lambda i:i+3);T=cross_rows(B,A,SB,SA,lambda i:i-4)
    assert all((j in R[i])==(i in T[j]) for i in range(len(A)) for j in range(len(B)))
    assert c.flat_bonds(7,A)<=set(T) and c.flat_bonds(7,B)<=set(R)
    for E,F in ((A,T),(B,R)):
        for row in F:
            cc=c.components(7,E,set(range(len(E)))-row)
            assert all(cc[u]!=cc[v] for i,(u,v) in enumerate(E) if i in row)
    print('planar component repair PASS: 24 rows, 17 mandatory flat bonds',flush=True)
    print('cross rows A to B', [sorted(x) for x in R],flush=True)
    print('cross rows B to A', [sorted(x) for x in T],flush=True)

if __name__=='__main__':
    multipartite();planar_repair()
