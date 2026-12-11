"""Independent exact regression for the mod-four parity-support count and cactus theorem.
Dependency: networkx. No random tests or floating-point arithmetic.
"""
from collections import Counter
from itertools import product
import networkx as nx


def literal_counts(G):
    n=len(G); E=list(G.edges()); out=Counter()
    for labs in product((1,2,3), repeat=len(E)):
        t=[0]*n
        for (u,v),x in zip(E,labs): t[u]=(t[u]+x)%4; t[v]=(t[v]+x)%4
        out[tuple(t)]+=1
    return out


def support_counts(G):
    n=len(G); E=list(G.edges()); out=Counter(); deg=dict(G.degree())
    for mask in range(1<<len(E)):
        F=nx.Graph(); F.add_nodes_from(G); F.add_edges_from(e for i,e in enumerate(E) if mask>>i&1)
        comps=list(nx.connected_components(F)); d=dict(F.degree())
        rank=F.number_of_edges()-n+len(comps)
        # For a component sum of residuals (target-2 deg_G+deg_F) must be 0 mod 4.
        req=[(2*sum(deg[v] for v in C)-sum(d[v] for v in C))%4 for C in comps]
        for b in product((0,1), repeat=n):
            target=tuple(d[v]%2+2*b[v] for v in range(n))
            if all(sum(target[v] for v in C)%4==z for C,z in zip(comps,req)):
                out[target]+=1<<rank
    return out


def make_core(r,L,bouquet):
    H=nx.Graph(); H.add_node(0); blocks=[]; nxt=1; attach=0
    initial=min((r-1)//2,L) if bouquet else 1
    for i in range(L):
        if i<initial: attach=0
        a,b=nxt,nxt+1; nxt+=2
        cyc=[(attach,a),(a,b),(b,attach)]
        H.add_edges_from(cyc); blocks.append(cyc)
        attach=b
    assert all(0<d<r and d%2==0 for _,d in H.degree())
    for cyc in blocks: assert any(H.degree(v)==2 for e in cyc for v in e)
    return H


def balloon(r):
    n=r+2; G=nx.complete_graph(n)
    seq=[(2*i)%n for i in range(n)]
    missing=[(0,seq[1]),(0,seq[-1])]
    missing.extend((seq[i],seq[i+1]) for i in range(2,n-1,2))
    G.remove_edges_from(missing)
    assert G.degree(0)==r-1 and all(G.degree(v)==r for v in range(1,n))
    one=[(i,(i+1)%n) for i in range(n)]; three=[(i,(i+3)%n) for i in range(n)]
    assert all(G.has_edge(*e) for e in one+three)
    assert not {frozenset(e) for e in one}&{frozenset(e) for e in three}
    near=[(i,i+1) for i in range(1,n,2)]
    return G,one,three,near


def cactus_test(r,L,bouquet):
    H=make_core(r,L,bouquet); core=set(H); G=H.copy(); F=H.copy(); S=nx.Graph(); S.add_nodes_from(H)
    B,one,three,near=balloon(r); N=len(B); port=len(H); bridges=[]
    for v in H:
        for j in range(r-H.degree(v)):
            G.add_edges_from((port+a,port+b) for a,b in B.edges()); G.add_edge(v,port); bridges.append(frozenset((v,port)))
            F.add_edges_from((port+a,port+b) for a,b in one)
            if j==0:
                S.add_edge(v,port); S.add_edges_from((port+a,port+b) for a,b in near)
            else: S.add_edges_from((port+a,port+b) for a,b in one+three)
            port+=N
    assert set(G)==set(F)==set(S)
    assert all(d==r for _,d in G.degree())
    assert nx.is_connected(G)
    assert {frozenset(e) for e in nx.bridges(G)}==set(bridges)
    assert all(d%2==0 for _,d in F.degree())
    assert all(d%3==1 for _,d in S.degree())
    assert all(G.has_edge(*e) for e in S.edges())
    assert all(G.has_edge(*e) for e in F.edges())
    comps=list(nx.connected_components(F)); ranks=[F.subgraph(C).number_of_edges()-len(C)+1 for C in comps]
    assert ranks.count(L)>=1 and sorted(ranks)==sorted([L]+[1]*len(bridges))
    # Construct literal zero labeling for odd L using tree elimination.
    if L%2:
        demand={v:(F.degree(v)//2-r)%2 for v in G}; neg=set()
        for C in comps:
            root=min(C); T=nx.bfs_tree(F,root)
            for v in list(T)[1:][::-1]:
                if demand[v]:
                    u=next(T.predecessors(v)); neg.add(frozenset((u,v))); demand[u]^=1
            assert demand[root]==0
        for v in G:
            sm=sum(3 if frozenset((v,u)) in neg else 1 if F.has_edge(v,u) else 2 for u in G[v])
            assert sm%4==0
    return len(G)


def main():
    graphs=targets=0
    for G in nx.graph_atlas_g():
        if len(G)>5 or G.number_of_edges()>10: continue
        a=literal_counts(G); b=support_counts(G)
        assert a==b, (len(G),list(G.edges()),a-b,b-a)
        graphs+=1; targets+=4**len(G)
    print(f'PASS: exact full target histograms on {graphs} graph-atlas graphs, {targets} target vectors')
    cases=mx=0
    for r in range(5,18,2):
        for L in range(1,10):
            for bouquet in (False,True):
                mx=max(mx,cactus_test(r,L,bouquet)); cases+=1
    print(f'PASS: {cases} cactus-balloon regularity, bridge, factor, and applicable zero-label certificates; max order {mx}')

if __name__=='__main__': main()
