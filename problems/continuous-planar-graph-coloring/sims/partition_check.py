#!/usr/bin/env python3
"""Finite diagnostics for the connected-dominating-partition theorem.
Needs Python/networkx and the separate exact metric validator cover_smt.py.
No finite tests are used as premises of the analytical rank proof.
"""
import collections,itertools,random,time
import networkx as nx
from cover_smt import validate,stacked,flip

def rank(n, edges, pseudo=False):
    p=list(range(n)); size=[1]*n; ec=[0]*n
    def root(a):
        while p[a]!=a:
            p[a]=p[p[a]]; a=p[a]
        return a
    for a,b in edges:
        a,b=root(a),root(b)
        if a!=b:
            if size[a]<size[b]:a,b=b,a
            p[b]=a;size[a]+=size[b];ec[a]+=ec[b]
        ec[a]+=1
    return sum(min(size[i]-(not pseudo),ec[i]) for i in range(n) if p[i]==i)

def matroid_partition(G,A):
    n=len(G); E={tuple(sorted(e)) for e in G.edges()}; S=[set(),set(),set()]
    side=lambda e: (e[0] in A)==(e[1] in A)
    def independent(j,F):
        if j==0 and any(not side(e) for e in F):return False
        if j==1 and any(side(e) for e in F):return False
        return rank(n,F,j==1)==len(F)
    for e in sorted(E):
        q=collections.deque([e]); pred={e:None}; end=None
        while q and end is None:
            x=q.popleft()
            for j in range(3):
                if x in S[j]:continue
                if independent(j,S[j]|{x}):end=(x,j);break
                for y in S[j]:
                    if y not in pred and independent(j,S[j]-{y}|{x}):
                        pred[y]=(x,j);q.append(y)
        if end is None:return None
        x,j=end;S[j].add(x)
        while pred[x] is not None:
            y,j=pred[x];S[j].remove(x);S[j].add(y);x=y
        assert sum(map(len,S))==len(set.union(*S)) and all(independent(j,F) for j,F in enumerate(S))
    for j in [0,1]:
        for e in sorted(S[2]):
            if independent(j,S[j]|{e}):S[j].add(e);S[2].remove(e)
    assert set.union(*S)==E and sum(map(len,S))==len(E)
    return S

def split_cross(G,A,X):
    n=len(G); B=set(G)-A; H=nx.Graph();H.add_nodes_from(G);H.add_edges_from(X)
    T=[[],[]];roots=[]
    for W in nx.connected_components(H):
        K=H.subgraph(W); cycles=nx.cycle_basis(K)
        if not cycles:
            root=min(W); roots.append(root)
            out=list((v,u) for u,v in nx.bfs_edges(K,root))
        else:
            assert len(cycles)==1;C=cycles[0];out=list(zip(C,C[1:]+C[:1]));seen=set(C);q=collections.deque(C)
            while q:
                u=q.popleft()
                for v in K[u]:
                    if v not in seen:seen.add(v);q.append(v);out.append((v,u))
        for u,v in out:T[1 if u in A else 0].append((u,v))
    return T,roots

def geometric_cover(G,A,P):
    n=len(G); R=2*(n+1); B=set(G)-A; I,X,F=P
    T,roots=split_cross(G,A,X)
    # The theorem covers cyclic components or a single tree component;
    # more than one cross-tree root requires additional root compatibility.
    if len(roots)>1:return None
    balls=[]
    for i,W in enumerate([A,B]):
        H=nx.Graph();H.add_nodes_from(G);H.add_edges_from(e for e in I if e[0] in W);H.add_edges_from(T[i])
        assert nx.is_forest(H)
        for C in nx.connected_components(H):
            K=H.subgraph(C)
            if len(C)==1:continue
            r=min(C & W);D=dict(nx.single_source_shortest_path_length(K,r))
            for v,u in ((v,u) for u,v in nx.bfs_edges(K,r)):
                t=1 if v not in W else n+1-D[v]
                balls.append((i,v,u,t))
    H=nx.Graph();H.add_nodes_from(G);H.add_edges_from(F);assert nx.is_forest(H)
    for C in nx.connected_components(H):
        K=H.subgraph(C);r=min(C);D=dict(nx.single_source_shortest_path_length(K,r))
        for u,v in nx.bfs_edges(K,r):balls.append((2,v,u,n+1-D[v]))
    for r in roots:balls.append((1 if r in A else 0,r,r,0))
    assert validate(G,balls,R)[0],validate(G,balls,R)
    return balls

def eligible(G,A):
    B=set(G)-A
    return bool(A and B and nx.is_connected(G.subgraph(A)) and nx.is_connected(G.subgraph(B)) and all(any((u in A)!=(v in A) for u in G[v]) for v in G))

def induced_rank_tests(G,A):
    E=list(G.edges());n=len(G);count=0
    for mask in range(1,1<<n):
        W={v for v in G if mask>>v&1};F=[e for e in E if e[0] in W and e[1] in W]
        if rank(n,F)!=len(W)-1:continue
        I=[e for e in F if (e[0] in A)==(e[1] in A)];X=[e for e in F if e not in I]
        assert len(F)<=rank(n,I)+rank(n,X,True)+rank(n,F),(G.edges(),A,W,F)
        count+=1
    return count

def partitions(G):
    n=len(G)
    for mask in range(1,1<<(n-1)):
        A={i for i in G if mask>>i&1}
        if eligible(G,A):yield A

if __name__=='__main__':
    s=time.monotonic(); graphs=parts=tests=covers=0
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G) or not nx.check_planarity(G)[0]:continue
        graphs+=1
        for A in partitions(G):
            parts+=1;tests+=induced_rank_tests(G,A)
            # Exact constructive test on all maximal planar graphs and first
            # partition on each other graph, not used as a proof of rank bound.
            if len(G.edges())==3*len(G)-6 or next(partitions(G))==A:
                P=matroid_partition(G,A);assert P is not None
                if geometric_cover(G,A,P) is not None:covers+=1
    print('atlas planar connected graphs',graphs,'eligible bipartitions',parts,'connected induced subsets',tests,'exact geometric covers',covers,'seconds',round(time.monotonic()-s,2),flush=True)
    for G in [nx.octahedral_graph(),nx.icosahedral_graph(),flip(stacked(20),42),flip(stacked(30),41)]:
        # Random search for a suitable connected dominating partition only;
        # theorem guarantees existence in 4-connected triangulations.
        rng=random.Random(1976);A=None
        for k in range(100000):
            C={v for v in G if rng.random()<.5}
            if eligible(G,C):A=C;break
        if A is None:print('no partition found in random sampling',len(G));continue
        P=matroid_partition(G,A);assert P is not None
        assert geometric_cover(G,A,P) is not None
        print('constructed',len(G),'vertices',len(G.edges()),'edges','sizes',list(map(len,P)),flush=True)
