#!/usr/bin/env python3
"""Exact rank-profile replay. Imports the companion block-circuit checker."""
from itertools import combinations, product
from fractions import Fraction
import importlib.util
from pathlib import Path
import networkx as nx
base=Path(__file__).with_name('check-block-circuits-agent30.py')
spec=importlib.util.spec_from_file_location('base',base)
m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)

def partitions(seq):
    if not seq:
        yield [];return
    x=seq[0]
    for P in partitions(seq[1:]):
        yield [{x}]+[s.copy() for s in P]
        for i in range(len(P)):
            yield [s|{x} if i==j else s.copy() for j,s in enumerate(P)]

def exact_profiles(E,R):
    t=len(E);shared=[z for z,r in R.items() if sum(bool(a) for a in r)>1]
    out={}
    for mask in range(1<<len(shared)):
        T=frozenset(z for i,z in enumerate(shared) if mask>>i&1)
        M=[R[z] for z in T];rank=m.rank(M,t)
        if rank==t:continue
        if any(m.rank(M+[[int(j==i) for j in range(t)]],t)!=rank+1 for i in range(t)):continue
        if any(m.rank(M+[r],t)!=rank+1 for z,r in R.items() if z not in T):continue
        out[T]=t-rank
    return out

def predicted_profiles(E,rows):
    G=nx.Graph();G.add_nodes_from(range(len(E)))
    G.add_edges_from((i,j) for i,j in combinations(range(len(E)),2) if (E[i]^E[j]).bit_count()==2)
    choices=[]
    for C0 in nx.biconnected_components(G):
        C=sorted(C0); b=len(C); H=G.subgraph(C)
        R={z:{i for i in C if r[i]} for z,r in rows.items() if sum(bool(r[i]) for i in C)>=2}
        L=[]
        if H.number_of_edges()==b*(b-1)//2:
            centers=[z for z,S in R.items() if len(S)==b]
            if not centers:
                assert b==4 and len(R)==4
                L=[(frozenset(T),4-k) for k in range(3) for T in combinations(R,k)]
            else:
                z=min(centers); pairs={q:S for q,S in R.items() if q!=z}
                for P in partitions(C):
                    T=frozenset(q for q,S in pairs.items() if any(S<=A for A in P))
                    L.append((T,len(P)))
                    if len(P)>=2:L.append((T|{z},len(P)-1))
        elif b==4 and H.number_of_edges()==5:
            L=[(frozenset(T),4-k) for k in range(3) for T in combinations(R,k)]
            ports={i for i,d in H.degree() if d==3};sides=[]
            for i in set(C)-ports:
                group={q for q,S in R.items() if i in S};center=next(q for q in group if len(R[q])==3)
                sides.append((group,center))
            for (g,c),(h,d) in [sides,sides[::-1]]:
                for T in combinations(g,2):
                    for q in h:
                        if c not in T and q==d:continue
                        L.append((frozenset((*T,q)),1))
        elif b>=4 and all(d==2 for i,d in H.degree()):
            cyc=nx.cycle_basis(H)[0];edges=list(zip(cyc,cyc[1:]+cyc[:1]));opts=[[q for q,S in R.items() if S=={i,j}] for i,j in edges]
            def ratio(k,q):
                i,j=edges[k];return Fraction(-rows[q][i],rows[q][j])
            for ch in product(*opts):
                p=Fraction(1)
                for k,q in enumerate(ch):p*=ratio(k,q)
                if p==1:L.append((frozenset(ch),1))
            for k in range(1,b+1):
                for omit0 in combinations(range(b),k):
                    omit=set(omit0)
                    for ch in product(*(o if j not in omit else [None] for j,o in enumerate(opts))):
                        if k==1:
                            p=Fraction(1)
                            for j,q in enumerate(ch):
                                if q is not None:p*=ratio(j,q)
                            if any(p*ratio(omit0[0],q)==1 for q in opts[omit0[0]]):continue
                        L.append((frozenset(q for q in ch if q is not None),k))
        else:return None
        assert len({T for T,d in L})==len(L)
        choices.append(L)
    out={}
    for ch in product(*choices):
        T=frozenset().union(*(T for T,d in ch))
        out[T]=nx.number_connected_components(G)+sum(d-1 for T,d in ch)
    return out

if __name__=='__main__':
    for n in range(1,5):
        parity=[i for i in range(1<<n) if i.bit_count()%2==0]
        for w in [(1,)*n,tuple(range(1,n+1))]:
            tested=profiles=0;dims={}
            for mask in range(1,1<<len(parity)):
                E=[x for i,x in enumerate(parity) if mask>>i&1];R=m.rows_for(E,w)
                P=predicted_profiles(E,R)
                if P is None:continue
                A=exact_profiles(E,R);assert A==P,(n,w,E,A,P)
                tested+=1;profiles+=len(A)
                for d in A.values():dims[d]=dims.get(d,0)+1
            print(n,w,tested,profiles,sorted(dims.items()),flush=True)
