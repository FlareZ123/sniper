#!/usr/bin/env python3
"""Exact census of parity supports in signed cubes (requires networkx)."""
from fractions import Fraction
from itertools import combinations, product
from math import gcd
import networkx as nx

def rank(rows, t):
    a = [list(r) for r in rows]
    k = 0
    for j in range(t):
        p = next((p for p in range(k,len(a)) if a[p][j]),None)
        if p is None: continue
        a[k],a[p]=a[p],a[k]
        for p in range(k+1,len(a)):
            if not a[p][j]: continue
            x,y=a[k][j],a[p][j]
            a[p]=[x*v-y*w for v,w in zip(a[p],a[k])]
            d=0
            for v in a[p]: d=gcd(d,v)
            if d>1: a[p]=[v//d for v in a[p]]
        k+=1
    return k

def rows_for(E,weights):
    rows={}
    for i,x in enumerate(E):
        for j,w in enumerate(weights):
            z=x^(1<<j)
            rows.setdefault(z,[0]*len(E))[i]=w*(-1)**((x & ((1<<j)-1)).bit_count())
    return rows

def exact(E, rows):
    t=len(E); shared=[z for z,r in rows.items() if sum(bool(a) for a in r)>1]
    out=set()
    for mask in range(1<<len(shared)):
        T=frozenset(z for i,z in enumerate(shared) if mask>>i&1)
        if len(T)<t-1: continue
        M=[rows[z] for z in T]
        if rank(M,t)!=t-1: continue
        if any(rank(M+[[int(j==i) for j in range(t)]],t)!=t for i in range(t)): continue
        if any(rank(M+[r],t)!=t for z,r in rows.items() if z not in T): continue
        out.add(T)
    return out

def predicted(E,rows):
    G=nx.Graph();G.add_nodes_from(range(len(E)))
    G.add_edges_from((i,j) for i,j in combinations(range(len(E)),2) if (E[i]^E[j]).bit_count()==2)
    if not nx.is_connected(G): return set()
    choices=[]
    for C0 in nx.biconnected_components(G):
        C=sorted(C0); b=len(C); H=G.subgraph(C)
        R={z:{i for i in C if r[i]} for z,r in rows.items() if sum(bool(r[i]) for i in C)>=2}
        if H.number_of_edges()==b*(b-1)//2:
            centers=[z for z,S in R.items() if len(S)==b]
            if not centers:
                assert b==4
                return set()
            z=min(centers); pairs={tuple(sorted(S)):q for q,S in R.items() if q!=z}
            assert len(pairs)==b*(b-1)//2
            L=[frozenset(pairs.values())]
            for m in range(1,1<<(b-1)):
                A={C[i+1] for i in range(b-1) if m>>i&1}
                L.append(frozenset([z]+[q for (i,j),q in pairs.items() if (i in A)==(j in A)]))
        elif b==4 and H.number_of_edges()==5:
            ports={i for i,d in H.degree() if d==3}
            sides=[]
            for i in set(C)-ports:
                group={q for q,S in R.items() if i in S}
                center=next(q for q in group if len(R[q])==3)
                sides.append((group,center))
            L=[]
            for (g,c),(h,d) in [sides,sides[::-1]]:
                for T in combinations(g,2):
                    for q in h:
                        if c not in T and q==d:continue
                        L.append(frozenset((*T,q)))
            assert len(L)==16 and len(set(L))==16
        elif b>=4 and all(d==2 for i,d in H.degree()):
            cyc=nx.cycle_basis(H)[0]; edges=list(zip(cyc,cyc[1:]+cyc[:1])); opts=[[q for q,S in R.items() if S=={i,j}] for i,j in edges]
            assert all(len(o)==2 for o in opts)
            def ratio(k,q):
                i,j=edges[k]; return Fraction(-rows[q][i],rows[q][j])
            L=[]; balanced=0
            for ch in product(*opts):
                p=Fraction(1)
                for k,q in enumerate(ch): p*=ratio(k,q)
                if p==1: L.append(frozenset(ch));balanced+=1
            for omit in range(b):
                for ch in product(*(o if k!=omit else [None] for k,o in enumerate(opts))):
                    p=Fraction(1)
                    for k,q in enumerate(ch):
                        if q is not None:p*=ratio(k,q)
                    if all(p*ratio(omit,q)!=1 for q in opts[omit]):L.append(frozenset(q for q in ch if q is not None))
            assert len(L)==balanced+b*(2**(b-1)-balanced)
        else: return None
        choices.append(L)
    return {frozenset().union(*C) for C in product(*choices)}

def main():
    for n in range(1,5):
        parity=[i for i in range(1<<n) if i.bit_count()%2==0]
        for weights in [(1,)*n,tuple(range(1,n+1))]:
            tested=circuits=0
            for mask in range(1,1<<len(parity)):
                E=[x for i,x in enumerate(parity) if mask>>i&1]; R=rows_for(E,weights)
                P=predicted(E,R)
                if P is None:continue
                A=exact(E,R)
                assert A==P,(n,weights,E,A,P)
                tested+=1;circuits+=len(A)
            print(n,weights,'supports',tested,'circuits',circuits,flush=True)
    E=[0,3,15,12]
    for w in [(1,1,1,1),(1,2,3,4),(1,2,4,8)]:
        R=rows_for(E,w);P=predicted(E,R);A=exact(E,R)
        assert P==A
        print('cycle',w,len(A),sorted(map(len,A)))
    E=[0,3,5,10]
    for w in [(1,1,1,1),(1,2,3,4),(1,2,4,8)]:
        R=rows_for(E,w);P=predicted(E,R);A=exact(E,R)
        assert P==A and len(A)==16 and all(len(T)==3 for T in A)
        print('diamond',w,len(A))
if __name__=='__main__':main()
