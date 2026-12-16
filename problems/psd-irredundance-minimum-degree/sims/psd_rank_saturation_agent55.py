#!/usr/bin/env python3
"""Literal finite replay of rank-increasing orthogonal-flat saturation.
No external data; NetworkX required. Analytic proof does not depend on tests.
"""
from itertools import combinations
import networkx as nx


def bits(s):
    while s:
        x = s & -s
        yield x
        s ^= x


def literal(G):
    n = len(G); V = (1 << n) - 1
    nb = [sum(1 << v for v in G[u]) for u in range(n)]
    def H(S):
        Hs = V ^ S
        for x in bits(S): Hs &= ~nb[x.bit_length()-1]
        return Hs
    def comp(S, omit=()):
        adj = nb[:]
        for u,v in omit:
            adj[u] &= ~(1 << v); adj[v] &= ~(1 << u)
        out=[]
        while S:
            C = 0; todo = S & -S
            while todo:
                x = todo & -todo; todo ^= x
                if C & x: continue
                C |= x; todo |= adj[x.bit_length()-1] & S & ~C
            out.append(C); S ^= C
        return out
    core=[0]*(V+1); rank=[0]*(V+1)
    for S in range(1,V+1):
        target=0
        for C in comp(S):
            for b in bits(V^S):
                w=nb[b.bit_length()-1]&C
                if w and not w&(w-1): target=w; break
            if target: break
        core[S]=core[S^target] if target else S
        rank[S]=S.bit_count() if not core[S] else max(rank[S^b] for b in bits(S))
    # Local rank submodularity + cyclic-core equality certify the promised matroid.
    for S in range(V+1):
        outs=list(bits(V^S)); r=rank[S]
        if core[S] != sum(b for b in bits(S) if rank[S^b]==r): return None
        for b in outs:
            if not r<=rank[S|b]<=r+1: return None
        for b,c in combinations(outs,2):
            if rank[S|b]+rank[S|c]<r+rank[S|b|c]: return None
    if rank[V]==0 or any(rank[b]==0 for b in bits(V)): return None
    def cl(S): return S|sum(b for b in bits(V^S) if rank[S|b]==rank[S])
    def basis(S):
        B=0
        for b in bits(S):
            if rank[B|b]>rank[B]: B|=b
        return B
    def saturate(A,X):
        a=rank[A]; W=A&~X; q=a-rank[W]; F=cl(W); R=H(A)
        assert rank[R]==rank[V]-a
        assert not F&R and rank[F|R]==rank[F]+rank[R]
        assert not H(A)&A and cl(F|R)&cl(A)==F
        A|=F; W=A&~X
        L=cl(F|R); mixed=L&~(F|R)
        if not mixed: return A,False
        z=mixed&-mixed; B=basis(W)|basis(R)
        E=z|sum(b for b in bits(B) if rank[(B^b)|z]==rank[B])
        assert E&W and E&R and core[E]==E
        assert all(rank[E^b]==(E^b).bit_count() for b in bits(E))
        A2=A|E; W2=A2&~X
        assert core[A2]==A2 and len(comp(A2))==1
        assert rank[A2]>a and rank[A2]-rank[W2]==q
        assert (W2^core[W2]).bit_count()<=(W^core[W]).bit_count()
        return A2,True
    line_rich=all(any(rank[b|z]==2 and rank[c|z]==2 for z in bits(cl(b|c)&~(b|c))) for b,c in combinations(bits(V),2) if rank[b|c]==2)
    counts=[0,0,0,0,0,0,0,0,0]
    # New assertions are specifically rank-ascent and split-flat conditions.
    # All singleton and 2-edge fixed-support witnesses in these small inputs.
    edges=list(G.edges())
    for I in [(e,) for e in edges]+list(combinations(edges,2)):
        X=sum(1<<v for v in {v for e in I for v in e}); t=X.bit_count()-len(I)
        for W in range(V+1):
            if W&X: continue
            A=W|X
            if core[A]!=A or len(comp(A))!=1 or len(comp(A,I))!=1: continue
            if rank[A]-rank[W]<t: continue
            counts[0]+=1; counts[1]+=len(I)==1
            A0=A; q=rank[A]-rank[W]; oldcyc=core[W]==W
            while True:
                A,inc=saturate(A,X)
                if not inc: break
                counts[2]+=1
                assert len(comp(A,I))==1
            F=cl(A&~X); R=H(A)
            assert cl(F|R)==F|R and rank[A]-rank[A&~X]==q
            assert core[A]==A and len(comp(A,I))==1
            if line_rich and F: assert not R
            counts[6]+=len(I)==1 and bool(R)
            counts[7]+=line_rich and bool(F)
            counts[8]+=len(I)==1 and rank[A]>rank[A0]
            if oldcyc: assert core[A&~X]==A&~X
            counts[3]+=rank[A]>rank[A0]
            counts[4]+=bool(R)
            counts[5]+=oldcyc and len(I)==1
    return counts


def main():
    # Existing published positive bases, plus targeted full binary projective spaces
    # and small complete/cycle graphs. These are new mechanism checks, not a census.
    graphs=[nx.from_graph6_bytes(s) for s in [b'H`^PHyG',b'J@~OHz?Ge@?',b'EtXO',b'Dl{']]
    graphs += [nx.complete_graph(5),nx.cycle_graph(6),nx.complete_bipartite_graph(3,3)]
    # F_2 projective rank 3, nonorthogonality, test literal matroidality.
    G=nx.Graph(); G.add_nodes_from(range(7))
    G.add_edges_from((i,j) for i,j in combinations(range(7),2) if (((i+1)&(j+1)).bit_count()%2))
    graphs.append(G)
    # Inflate a nonabsolute point in the full binary geometry (preserve rank).
    Q=G.copy(); Q.add_node(7); Q.add_edges_from((7,x) for x in [0,*G[0]])
    graphs.append(Q)
    total=[0]*9; positives=0
    for G in graphs:
        c=literal(G)
        if c is None: print('not promised',len(G)); continue
        positives+=1; total=[a+b for a,b in zip(total,c)]
        print(len(G),G.number_of_edges(),c)
    print('PASS positive graphs',positives,'fixed-support witnesses, singleton witnesses, ascent steps, improved witnesses, nonspanning outputs, cyclic-W singleton inputs, nonspanning singleton outputs, line-rich nonempty-inactive outputs, improved singleton witnesses',total)

if __name__=='__main__': main()
