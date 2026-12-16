#!/usr/bin/env python3
"""Exact finite-field check of the proposed explicit primary decomposition of J_G^2.
No symbolic-power formula is used in the ordinary-product ranks.
Requires Python 3 and NetworkX; seed fixed. Finite diagnostics, not the proof.
"""
import itertools as it
import random
from collections import defaultdict
import networkx as nx

def box(d,k):
    if k<0 or k>sum(d): return
    if not d:
        if k==0: yield ()
        return
    for a in range(max(0,k-sum(d[1:])),min(d[0],k)+1):
        for b in box(d[1:],k-a): yield (a,)+b

def rank(rows,p):
    if p==2:
        piv={}
        for row in rows:
            r=0
            for i,v in row.items():
                if v%2: r ^= 1<<i
            while r:
                c=r.bit_length()-1
                if c in piv: r ^= piv[c]
                else: piv[c]=r; break
        return len(piv)
    piv={}
    for row in rows:
        r={i:v%p for i,v in row.items() if v%p}
        while r:
            c=max(r)
            if c not in piv:
                inv=pow(r[c],-1,p)
                piv[c]={i:(v*inv)%p for i,v in r.items()}
                break
            q=r[c]
            for i,v in piv[c].items():
                w=(r.get(i,0)-q*v)%p
                if w:r[i]=w
                else:r.pop(i,None)
    return len(piv)

def comps(g,U):
    return tuple(tuple(sorted(c)) for c in nx.connected_components(g.subgraph(U)))

def candidates(g):
    """Eligible U with cut-set complement in the neighborhood-cliqued graph."""
    for T in it.combinations(sorted(g),3):
        if not all(g.has_edge(a,b) for a,b in it.combinations(T,2)): continue
        O=set(g)-set(T)
        N=[set(g.neighbors(i))&O for i in T]
        H=g.subgraph(O).copy()
        for S in N:H.add_edges_from(it.combinations(S,2))
        elig=[]
        for r in range(3,len(O)+1):
            for U0 in it.combinations(sorted(O),r):
                U=set(U0)
                if not all(U&S for S in N):continue
                C=comps(H,U)
                if any(sum(bool(set(c)&S) for S in N)>1 for c in C):continue
                elig.append((U,C))
        # Verify the local cut-set test against the actual prime-inclusion order.
        for U,C in elig:
            cut=all(sum(bool(set(c)&set(H.neighbors(v))) for c in C)>=2
                    for v in O-U)
            minimal=not any(U<V and all(sum(bool(set(c)&set(e)) for c in C)<=1 for e in E)
                            for V,E in elig)
            assert cut==minimal,(list(g.edges),T,U,cut,minimal)
            if cut:
                groups=[]
                for c in C:
                    hits=[i for i,S in zip(T,N) if set(c)&S]
                    groups.append(c+tuple(hits))
                yield T,U,tuple(groups)

def check(g,d,k,Qs,ps=(2,3,5)):
    n=len(d); A=list(box(d,k)); ix={a:i for i,a in enumerate(A)}
    ordinary=[]
    for (u,v),(s,t) in it.combinations_with_replacement(g.edges,2):
        c=list(d)
        for j in (u,v,s,t):c[j]-=1
        if min(c)<0:continue
        for b in box(c,k-2):
            row=defaultdict(int)
            for h,l,w in ((v,t,1),(u,t,-1),(v,s,-1),(u,s,1)):
                a=list(b);a[h]+=1;a[l]+=1
                row[ix[tuple(a)]]+=w
            ordinary.append(row)
    dual=[]
    C=comps(g,{v for v in g if d[v]})
    def add_rows(C,weights=None,v=None,dy=0):
        rows=defaultdict(dict)
        for j,a in enumerate(A):
            w=1 if weights is None else weights(a)
            if not w:continue
            key=tuple(sum(a[i] for i in c)-(dy if v in c else 0) for c in C)
            rows[key][j]=w
        dual.extend(rows.values())
    add_rows(C)
    for v in g:
        if not d[v]:continue
        C=comps(g,{i for i in g if d[i]-(i==v)>0})
        add_rows(C,lambda a,v=v:a[v],v,1)
        add_rows(C,lambda a,v=v:d[v]-a[v],v,0)
    nsym=len(dual)
    for T,U,C in Qs:
        if any(d[v]>1 for v in T) or any(d[v] for v in set(g)-U-set(T)):continue
        add_rows(C)
    # Verify each dual row annihilates each ordinary product independently.
    for p in ps:
        ro=rank(ordinary,p)
        rd=rank(dual,p)
        assert ro+rd==len(A),(list(g.edges),d,k,p,ro,rd,len(A),Qs)
        assert all(sum(r.get(i,0)*v for i,v in o.items())%p==0
                   for o in ordinary for r in dual)
    return len(ps),len(A)-rank(ordinary,2)-rank(dual[:nsym],2)

def run():
    rng=random.Random(23120519)
    sectors=checks=positive=qcount=0
    def test(g,ds):
        nonlocal sectors,checks,positive,qcount
        Qs=list(candidates(g));qcount+=len(Qs)
        for d in ds:
            for k in range(sum(d)//2+1):
                m,b=check(g,d,k,Qs)
                sectors+=1;checks+=m;positive+=b>0
    for g in nx.graph_atlas_g():
        if len(g):test(g,[(1,)*len(g)])
    print("atlas",sectors,checks,positive,qcount,flush=True)
    # Net extensions: deliberately create conflicts and disappearing anchors,
    # disconnected pieces, multiple triangle centers, and nonunit capacities.
    for rep in range(100):
        n=6+rng.randrange(4)
        g=nx.Graph([(0,1),(1,2),(2,0),(0,3),(1,4),(2,5)])
        g.add_nodes_from(range(n))
        for u,v in it.combinations(range(n),2):
            if v>=6 and rng.random()<.30:g.add_edge(u,v)
        d=[1]*n
        for _ in range(2):d[rng.randrange(n)]=rng.randrange(3)
        test(g,[(1,)*n,tuple(d)])
    print("PASS",sectors,checks,positive,qcount,flush=True)

if __name__=="__main__":run()
