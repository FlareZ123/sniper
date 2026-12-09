#!/usr/bin/env python3
"""Independent actual ordinary-ZF tests for the two-leaf-corona reduction."""
from itertools import combinations
from random import Random
import networkx as nx

def independent_sets(H):
    V=list(H)
    for mask in range(1<<len(V)):
        I={V[i] for i in range(len(V)) if mask>>i&1}
        if all(not(u in I and v in I) for u,v in H.edges()):yield I

def corona(H):
    n=len(H);G=nx.Graph(H)
    for v in range(n):G.add_edges_from([(v,n+2*v),(v,n+2*v+1)])
    return G

def construct(H,h):
    G=corona(H);N=len(H);n=len(G);m=3*n
    M=set()
    for v in G:
        a,b,c=3*v,3*v+1,3*v+2
        M|={(a,a),(a,c),(c,a),(b,c),(c,b)}
    for u,v in G.edges():
        for a in (3*u,3*u+1):
            for b in (3*v,3*v+1):M|={(a,b),(b,a)}
    # Row and column equality-block dictionaries, indexed by actual incidence vertices.
    R={i:i for i in range(m)};C={i:i for i in range(m)};B=[]
    for i,j in sorted(M):
        prev=i
        for _ in range(h):
            cj=len(C);C[cj]=j;B.append((prev,cj))
            ri=len(R);R[ri]=i;B.append((ri,cj));prev=ri
        B.append((prev,j))
    r=len(R);c=len(C);assert r==c==m+h*len(M)
    X=nx.Graph();X.add_nodes_from(range(2*r+c))
    for i,j in B:X.add_edges_from([(2*i,2*r+j),(2*i+1,2*r+j)])
    return G,X,R,C,r

def closure(A,S):
    b=[False]*len(A)
    for v in S:b[v]=True
    w=[sum(not b[u] for u in row) for row in A]
    Q=[v for v in range(len(A)) if b[v] and w[v]==1];todo=len(A)-len(S)
    for v in Q:
        if w[v]!=1:continue
        u=next(u for u in A[v] if not b[u]);b[u]=True;todo-=1
        if not todo:return True
        if w[u]==1:Q.append(u)
        for z in A[u]:
            w[z]-=1
            if b[z] and w[z]==1:Q.append(z)
    return todo==0

def lift(I,J,N,R,C,r,rng):
    def cover(I):return set(range(3*N))-(I|{N+2*v+a for v in range(N) if v not in I for a in range(2)})
    seed={2*i+rng.randrange(2) for i in R}
    for v in cover(I):
        opts=[i for i,k in R.items() if k//3==v and k%3<2]
        i=rng.choice(opts);seed|={2*i,2*i+1}
    for v in cover(J):
        opts=[j for j,k in C.items() if k//3==v and k%3<2]
        seed.add(2*r+rng.choice(opts))
    return seed

def decode(S,H,G,R,C,r):
    assert all(2*i in S or 2*i+1 in S for i in R)
    a=[R[i] for i in R if 2*i in S and 2*i+1 in S]
    b=[C[j] for j in C if 2*r+j in S]
    out=[]
    for L in (a,b):
        assert all(i%3<2 for i in L)
        K={i//3 for i in L};assert len(K)==len(L)
        J=set(G)-K;assert all(not(u in J and v in J) for u,v in G.edges())
        assert all(any(u in J for u in G[v]) for v in K)
        I=J&set(H);N=len(H)
        assert J==I|{N+2*v+t for v in H if v not in I for t in range(2)}
        out.append(I)
    assert len(S)==r+2*len(H)+sum(map(len,out))
    return out

def main():
    rng=Random(35);graphs=seeds=deletions=0
    for H in nx.graph_atlas_g():
        if not 1<=len(H)<=3 or not nx.is_connected(H):continue
        H=nx.convert_node_labels_to_integers(H);I=list(independent_sets(H));alpha=max(map(len,I))
        for h in (0,1):
            G,X,R,C,r=construct(H,h);N=len(H);graphs+=1
            assert nx.is_connected(X) and nx.is_bipartite(X) and len(X)==3*r
            if h:assert min(dict(X.degree()).values())==2 and nx.is_biconnected(X) and max(nx.core_number(X).values())==2
            A=[tuple(X[v]) for v in range(len(X))]
            for i,j in [(set(),set()),(max(I,key=len),max(I,key=len))]+[(rng.choice(I),rng.choice(I)) for _ in range(3)]:
                S=lift(i,j,N,R,C,r,rng);assert closure(A,S)
                assert all(not closure(A,S-{v}) for v in S)
                assert decode(S,H,G,R,C,r)==[i,j]
                seeds+=1;deletions+=len(S)
            # Greedy-minimalize an arbitrary initial all-blue state; decode both sides.
            S=set(X);order=list(X);rng.shuffle(order)
            for v in order:
                if closure(A,S-{v}):S.remove(v)
            assert closure(A,S) and all(not closure(A,S-{v}) for v in S)
            i,j=decode(S,H,G,R,C,r);assert r+2*N<=len(S)<=r+2*N+2*alpha
            seeds+=1;deletions+=len(S)
    print('PASS',graphs,'actual bipartite graphs,',seeds,'minimal seeds,',deletions,'single-deletion checks')
if __name__=='__main__':main()
