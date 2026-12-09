"""Additional robust-four cases. NetworkX; independent-transversal backtracking is diagnostic."""
from random import Random
import networkx as nx
from boundary_marker_palette import palette4
from math import gcd

def order_path_cycle(H):
    start=next((v for v in H if H.degree(v)==1),next(iter(H)))
    seq=[start];seen={start}
    while True:
        nxt=next((v for v in H[seq[-1]] if v not in seen),None)
        if nxt is None:break
        seq.append(nxt);seen.add(nxt)
    assert len(seq)==len(H)
    return seq

def interior_paths(G):
    H={v for v in G if G.degree(v)==4};A={v for v in H if set(G[v])<=H};B=H-A
    P=[];jobs=[]
    for C in nx.connected_components(G.subgraph(A)):
        K=G.subgraph(C);assert len(K)>=2 and max(dict(K.degree()).values())<=2
        seq=order_path_cycle(K);n=len(seq)
        twos=0 if n%3==0 else 1 if n%3==2 else 2
        for i in range(twos):jobs.append(tuple(seq[2*i:2*i+2]))
        for i in range(2*twos,n,3):P.append(tuple(seq[i:i+3]))
    T=nx.Graph();left=[('j',i) for i in range(len(jobs))];T.add_nodes_from(left)
    for j,(u,v) in enumerate(jobs):
        for w in (set(G[u])|set(G[v]))&B:T.add_edge(('j',j),('b',w))
    match=nx.bipartite.maximum_matching(T,top_nodes=left)
    for j,(u,v) in enumerate(jobs):
        _,w=match['j',j]
        if G.has_edge(v,w):P.append((u,v,w))
        else:assert G.has_edge(u,w);P.append((v,u,w))
    assert A<={v for p in P for v in p}
    return P

def path_blocks(seq,omit):
    out=[];run=[]
    for v in seq:
        if v in omit:
            assert len(run)%3==0
            out.extend(tuple(run[i:i+3]) for i in range(0,len(run),3));run=[]
        else:run.append(v)
    assert len(run)%3==0
    out.extend(tuple(run[i:i+3]) for i in range(0,len(run),3))
    return out

def hamiltonian_paths(G,C):
    n=len(C);assert n>=6 and n==len(G) and all(G.degree(v)==4 for v in G)
    assert all(G.has_edge(C[i],C[(i+1)%n]) for i in range(n))
    if n%3==0:return path_blocks(C,set())
    if n%3==1:return path_blocks(C,{C[0]})
    for i in range(n):
        rot=C[i:]+C[:i]
        for j in range(1,n,3):
            if not G.has_edge(rot[0],rot[j]):return path_blocks(rot,{rot[0],rot[j]})
    if n==8:
        if not G.has_edge(C[0],C[2]):idx=[(4,5,1),(6,7,3)]
        else:assert not G.has_edge(C[0],C[3]);idx=[(4,5,1),(7,6,2)]
    elif n==11:
        assert not G.has_edge(C[0],C[2]);idx=[(5,1,8),(4,3,7),(9,10,6)]
    else:raise AssertionError('five possible nonadjacent partners')
    P=[tuple(C[i] for i in p) for p in idx]
    assert all(G.has_edge(a,b) and G.has_edge(b,c) for a,b,c in P)
    return P

def factor_paths(G,cycles):
    groups=[];blocks=[]
    for C in cycles:
        n=len(C)
        if n%3==0:blocks.append((C,None))
        elif n%3==1:
            j=len(groups);groups.append(list(C));blocks.append((C,j))
        else:
            assert n>=26
            for S in (C[:13],C[13:]):
                j=len(groups);groups.append(S[:-1:3]);blocks.append((S,j))
    assert all(len(S)>=4 for S in groups)
    F={frozenset((C[i],C[(i+1)%len(C)])) for C in cycles for i in range(len(C))}
    assert len(F)==len(G)
    def dfs(rem,chosen):
        if not rem:return chosen
        opts={j:[v for v in groups[j] if all(not G.has_edge(v,w) for w in chosen.values())] for j in rem}
        j=min(rem,key=lambda j:len(opts[j]))
        for v in opts[j]:
            r=dfs(rem-{j},{**chosen,j:v})
            if r is not None:return r
        return None
    X=dfs(set(range(len(groups))),{});assert X is not None
    P=[]
    for C,j in blocks:
        if j is None:P.extend(path_blocks(C,set()))
        elif len(C)%3==1 and len(groups[j])==len(C):
            i=C.index(X[j]);P.extend(path_blocks(C[i:]+C[:i],{X[j]}))
        else:P.extend(path_blocks(C,{X[j]}))
    return P

def k5_palette(G):
    V=list(G);cs=(1,1,1,1,1,1,2,1,3,4)
    from itertools import combinations
    return {frozenset((V[a],V[b])):c for (a,b),c in zip(combinations(range(5),2),cs)}

def regular_graph(rng,n,cycles):
    G=nx.Graph();G.add_nodes_from(range(n))
    for C in cycles:G.add_edges_from((C[i],C[(i+1)%len(C)]) for i in range(len(C)))
    for _ in range(10000):
        Q=list(G);rng.shuffle(Q);es=[(Q[i],Q[(i+1)%n]) for i in range(n)]
        if all(not G.has_edge(*e) for e in es):G.add_edges_from(es);return G
    raise AssertionError('sampling failed')

def interior_cycle_graph(rng,n):
    G=nx.cycle_graph(n);B=list(range(n,2*n));G.add_nodes_from(B)
    perm=list(range(n));rng.shuffle(perm)
    for i in range(n):G.add_edge(i,B[i]);G.add_edge(i,B[(i+1)%n])
    for b in B:G.add_edge(b,len(G));G.add_edge(b,len(G))
    return G

def test():
    rng=Random(341210);total=edges=0
    G=nx.complete_graph(5);p=k5_palette(G);cnt=[[0]*4 for _ in G]
    for (u,v) in G.edges:
        c=p[frozenset((u,v))];cnt[u][c-1]+=1;cnt[v][c-1]+=1
    assert all(gcd(*(a-b for a,b in zip(cnt[u],cnt[v])))==1 for u,v in G.edges)
    for n in range(6,51):
        C=list(range(n))
        for _ in range(20):
            G=regular_graph(rng,n,[C]);palette4(G,rng,hamiltonian_paths(G,C));total+=1;edges+=G.number_of_edges()
    print('Hamiltonian regular',total,edges,flush=True)
    total=edges=0
    for n in range(3,41):
        for _ in range(8):
            G=interior_cycle_graph(rng,n);palette4(G,rng,interior_paths(G));total+=1;edges+=G.number_of_edges()
    print('interior cycles',total,edges,flush=True)
    total=edges=0
    for lens in ([4,4,4,6],[4,7,9,26],[26,29],[3,4,7,26,32],[4]*10,[26]*3):
        cycles=[];i=0
        for m in lens:cycles.append(list(range(i,i+m)));i+=m
        for _ in range(30):
            G=regular_graph(rng,i,cycles);palette4(G,rng,factor_paths(G,cycles));total+=1;edges+=G.number_of_edges()
    print('two-factor',total,edges,flush=True)
if __name__=='__main__':test()
