#!/usr/bin/env python3
"""Exact graph-atlas diagnostics and explicit all-order extremizer generators."""
from collections import defaultdict
from itertools import combinations
from math import comb
import networkx as nx


def class2_range(t, c):
    if t < 1 or not 0 <= c <= t or (t == 1 and c):
        return None
    n = 2*t+1
    d = t-c
    if c == 0:
        lo = n
    elif d >= 2:
        lo = n+1
    elif d == 1:
        lo = n+2+(c == 1)
    else:
        lo = n+3+(c == 2)
    hi = comb(n,2)-2*comb(t,2)+comb(c,2)
    return lo, hi


def class3_ranges(n, k):
    if n < 4:
        return []
    if n % 2 == 0:
        t=(n-2)//2
        r=class2_range(t,k-1)
        return [r] if r else []
    t=(n-3)//2
    ans=[]
    r=class2_range(t,k)
    if r:
        lo,hi=r
        ans.append((lo+2,hi+t+2))
    r=class2_range(t,k-1)
    if r:
        lo,hi=r
        ans.append((2*t+5 if k==1 else lo+2,hi+2*t+2))
    return ans


def inv(G):
    n=len(G)
    adj=[sum(1<<j for j in G[i]) for i in range(n)]
    alpha=-1;core=0;corona=0;d=-1;ker=0;diadem=0
    strict=True
    for mask in range(1<<n):
        neigh=0
        for i in range(n):
            if mask>>i&1:neigh|=adj[i]
        if neigh&mask:continue
        size=mask.bit_count();diff=size-neigh.bit_count()
        if mask and diff>=0:strict=False
        if size>alpha:alpha=size;core=corona=mask
        elif size==alpha:core&=mask;corona|=mask
        if diff>d:d=diff;ker=diadem=mask
        elif diff==d:ker&=mask;diadem|=mask
    mu=len(nx.max_weight_matching(G,maxcardinality=True))
    return alpha,mu,d,core,corona,ker,diadem,strict


def class2_min(t,c):
    assert class2_range(t,c)
    n=2*t+1;d=t-c
    G=nx.Graph();G.add_nodes_from(range(n))
    C=list(range(c));R=list(range(c,2*c+1));H=list(range(2*c+1,n))
    if c==0:
        G.add_edges_from((i,(i+1)%n) for i in range(n))
        C=[];R=[0];H=list(range(1,n))
    elif d>=2:
        # Two odd cycles joined by an even path; C are odd path positions.
        for i in range(c):G.add_edges_from([(R[i],C[i]),(C[i],R[i+1])])
        for r,vertices in [(R[0],H[:2]),(R[-1],H[2:])]:
            cyc=[r]+vertices
            G.add_edges_from((cyc[j],cyc[(j+1)%len(cyc)]) for j in range(len(cyc)))
    elif d==1 and c==1:
        G.add_edges_from([(C[0],r) for r in R]+[(r,h) for r in R for h in H]+[(R[0],R[1]),tuple(H)])
    elif d==1:
        # R0 is a singleton incidence, R1...Rc are cycle edges of a multigraph on C.
        G.add_edge(R[0],C[0]);G.add_edge(*H)
        G.add_edges_from((R[0],h) for h in H)
        for i in range(c):
            G.add_edges_from([(R[i+1],C[i]),(R[i+1],C[(i+1)%c])])
        G.add_edge(R[1],R[2])
    elif c==2:
        G.add_edges_from((v,r) for v in C for r in R)
        G.add_edges_from(combinations(R,2))
    else:
        # Two edge-disjoint cycles sharing C0; length 2 and length c-1.
        for r in R[:2]:G.add_edges_from([(r,C[0]),(r,C[1])])
        cyc=[C[0]]+C[2:]
        assert len(cyc)==c-1
        for i,r in enumerate(R[2:]):
            G.add_edges_from([(r,cyc[i]),(r,cyc[(i+1)%len(cyc)])])
        G.add_edges_from([(R[0],R[1]),(R[2],R[3])])
    assert len(G.edges)==class2_range(t,c)[0]
    # The flexible part is bipartite in every displayed construction.
    F=G.subgraph(H)
    col=nx.bipartite.color(F)
    A={v for v in H if col[v]==0};B=set(H)-A
    assert len(A)==len(B)==d
    I=set(C)|A;J=set(C)|B
    assert len(I)==len(J)==t
    return G,I,J


def test_atlas():
    observed2=defaultdict(set);observed3=defaultdict(set)
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<3:continue
        a,m,d,C,U,K,D,strict=inv(G)
        if a+m==n-1 and n%2==1 and strict:
            observed2[n,C.bit_count()].add(len(G.edges))
        # Direct literal deletion counts, not a reuse of the proposed classification.
        if a+m<n:
            good=0
            for v in G:
                F=nx.convert_node_labels_to_integers(G.subgraph(set(G)-{v}))
                x,y,*_=inv(F)
                good+=x+y==n-1
            if good==a+m-C.bit_count()+K.bit_count():
                observed3[n,C.bit_count()].add(len(G.edges))
    for n in (3,5,7):
        for c in range(n//2+1):
            r=class2_range(n//2,c)
            pred=set(range(r[0],r[1]+1)) if r else set()
            assert observed2[n,c]==pred,(n,c,observed2[n,c],pred)
    for n in range(3,8):
        for k in range(n+1):
            pred={x for lo,hi in class3_ranges(n,k) for x in range(lo,hi+1)}
            assert observed3[n,k]==pred,(n,k,observed3[n,k],pred)
    print('All graph-atlas orders <=7: exact class (ii) and literal class (iii) spectra PASS')


def test_constructions():
    count=0
    # Full independent-set enumeration at every displayed edge count through n=13.
    for t in range(1,7):
        for c in range(t+1):
            if not class2_range(t,c):continue
            G,I,J=class2_min(t,c)
            missing=[(u,v) for u,v in combinations(G,2) if not G.has_edge(u,v)
                     and not ({u,v}<=I or {u,v}<=J)]
            for i in range(len(missing)+1):
                a,m,d,C,U,K,D,strict=inv(G)
                assert (a,m,d,C.bit_count(),strict)==(t,t,0,c,True),(t,c,i)
                count+=1
                if i<len(missing):G.add_edge(*missing[i])
            assert len(G.edges)==class2_range(t,c)[1]
    print(f'{count} literal class (ii) intermediate extremizer graphs PASS (n<=13)')

if __name__=='__main__':
    test_atlas();test_constructions()
