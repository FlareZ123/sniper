"""Independent exact regression for hypergraph shields and girth-five bounds.
Requires networkx >=3. Uses integer bitsets; no numerical approximations.
"""
from itertools import combinations
import random
import networkx as nx

def bits(S):
    while S:
        x=S&-S;S-=x;yield x.bit_length()-1

def mask(S):return sum(1<<x for x in S)

def components(A,W):
    while W:
        C=0;fr=W&-W
        while fr:
            C|=fr;W&=~fr
            nb=0
            for v in bits(fr):nb|=A[v]
            fr=nb&W
        yield C

def close(A,S):
    V=(1<<len(A))-1
    while True:
        grow=0
        for C in components(A,V^S):
            for b in bits(S):
                R=A[b]&C
                if R and not R&(R-1):grow|=R
        if not grow:return S
        S|=grow

def rowclose(rows,x):
    P=1<<x
    while True:
        Q=0
        for H in rows:
            R=H&~P
            if R and not R&(R-1):Q|=R
        if not Q:return P
        P|=Q

def shield(A,C,B,x):
    rows=[A[b]&C for b in bits(B) if A[b]&C]
    assert all(H.bit_count()>=2 for H in rows)
    P=rowclose(rows,x);R=C&~P
    return (P.bit_count()-1==sum(not H&~P for H in rows) and bool(R)
        and len(list(components(A,R)))==1
        and all((A[p]&R).bit_count()>=2 for p in bits(P)))

def adjacency(G):return [mask(G[i]) for i in range(len(G))]

def subsets(S):
    T=S
    while True:
        yield T
        if not T:break
        T=(T-1)&S

def main():
    rng=random.Random(5101608);nc=nchecks=nhyper=0
    for m in range(2,5):
        C=(1<<(2*m+1))-1;z=2*m;B=mask(range(2*m+1,4*m+3))
        for rep in range(12):
            G=nx.complete_graph(2*m+1);G.add_nodes_from(bits(B))
            for i in range(m):
                G.add_edges_from((2*m+1+2*i,j) for j in (2*i,2*i+1))
                G.add_edges_from((2*m+2+2*i,j) for j in (2*i,2*i+1,z))
            for a,b in combinations(bits(B),2):
                if rng.randrange(3)==0:G.add_edge(a,b)
            A=adjacency(G);assert close(A,B)==B
            cls=[(T,close(A,T)) for T in subsets(B)]
            for x in bits(C):
                assert shield(A,C,B,x)
                nc+=1;nhyper+=x!=z
                for T,Z in cls:
                    assert close(A,T|1<<x)&~C==Z;nchecks+=1
    nseeds=nir=nextend=nlocal=nlineage=0
    for q in (2,3):
        P=[(1,a,b) for a in range(q) for b in range(q)]+[(0,1,a) for a in range(q)]+[(0,0,1)]
        n=len(P);G=nx.Graph();G.add_nodes_from(range(2*n))
        for i,p in enumerate(P):
            for j,l in enumerate(P):
                if sum(a*b for a,b in zip(p,l))%q==0:G.add_edge(i,n+j)
        k=q+1;assert set(dict(G.degree()).values())=={k}
        A=adjacency(G);V=(1<<len(A))-1;cache={}
        def cl(S):
            if S not in cache:cache[S]=close(A,S)
            return cache[S]
        def ir(S):return all(not cl(S^(1<<s))&(1<<s) for s in bits(S))
        for seed in combinations(G,k):
            S=mask(seed);Z=cl(S);nseeds+=1
            assert Z!=V
            for K in components(A,V^S):
                if K.bit_count()>1:
                    assert any(C.bit_count()>1 for C in components(A,K&~Z));nlineage+=1
            if not ir(S):continue
            nir+=1;ext=False
            for C in components(A,V^Z):
                D=mask(b for b in bits(Z) if A[b]&C)
                if D.bit_count()<k:
                    assert any(shield(A,C,Z,x) for x in bits(C));nlocal+=1
                for x in bits(C):
                    if ir(S|1<<x):ext=True;break
                if ext:break
            assert ext;nextend+=1
        print('plane',q,'seed sets',nseeds,'ir',nir,'extensions',nextend,flush=True)
    pieces=[nx.empty_graph(1),nx.path_graph(2),nx.path_graph(4),nx.cycle_graph(4),
            nx.cycle_graph(5),nx.complete_graph(3),nx.star_graph(4),nx.complete_bipartite_graph(2,3)]
    nd=nmax=nr=0
    for i,H in enumerate(pieces):
        for J in pieces[i:]:
            G=nx.disjoint_union(H,J);A=adjacency(G);V=(1<<len(G))-1
            cl=[close(A,S) for S in range(V+1)]
            ir=[all(not cl[S^(1<<s)]&(1<<s) for s in bits(S)) for S in range(V+1)]
            delta=min(dict(G.degree()).values());nd+=1
            for S in range(V+1):
                if not ir[S] or any(ir[S|1<<x] for x in bits(V^S)):continue
                assert S.bit_count()>=delta;nmax+=1
                for C in components(A,V^cl[S]):
                    D=mask(b for b in bits(cl[S]) if A[b]&C)
                    assert min(A[v].bit_count() for v in bits(C))<=D.bit_count()+1;nr+=1
    print('disconnected graphs',nd,'maximal sets',nmax,'residuals',nr)
    print('shield cases',nc,'non-tree packets',nhyper,'outside checks',nchecks)
    print('seeds',nseeds,'ir',nir,'extensions',nextend,'local',nlocal,'lineages',nlineage)

if __name__=='__main__':main()
