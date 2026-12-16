"""Exhaustive small graph checks for the strong WOWII 177 bound and construction."""
import itertools
import random
from collections import Counter
import networkx as nx


def construct(G, A):
    B = set(G) - A
    comps = list(map(set, nx.connected_components(G.subgraph(B))))
    m = len(comps)
    cid = {v: i for i, C in enumerate(comps) for v in C}
    s = sorted(G.degree(v) for v in A)[1]
    hi = {v for v in A if G.degree(v) >= s}
    a0 = max(hi, key=lambda a: len({cid[v] for v in G[a]}))
    tau = nx.graph_clique_number(nx.complement(G.subgraph(B))) if hasattr(nx, 'graph_clique_number') else max(map(len,nx.find_cliques(nx.complement(G.subgraph(B)))))
    T = nx.Graph()
    joined = set()
    K = set()
    def fill():
        for i in sorted(joined):
            C = comps[i]
            while not C <= set(T):
                u,v = next((u,v) for u in C & set(T) for v in G[u] if v in C and v not in T)
                T.add_edge(u,v)
    def attach(a, start):
        K.add(a)
        T.add_edge(start,a)
        for i in sorted({cid[v] for v in G[a]} - joined):
            v = next(v for v in G[a] if cid[v] == i)
            T.add_edge(a,v)
            joined.add(i)
        fill()
    def finish():
        while len(joined)<m:
            a = next(a for a in A-K if {cid[v] for v in G[a]} & joined and {cid[v] for v in G[a]} - joined)
            u = next(v for v in G[a] if cid[v] in joined)
            attach(a,u)
    if s == 1:
        branch = 's=1'
        joined.add(0)
        T.add_node(next(iter(comps[0])))
        fill()
        finish()
        reserve=set()
    elif len({cid[v] for v in G[a0]}) >= 2 or tau>m:
        branch = 'star'
        K.add(a0)
        for v in G[a0]:
            T.add_edge(a0,v)
            joined.add(cid[v])
        fill()
        finish()
        leaves={v for v in B if T.degree(v)==1}
        assert len(leaves)>=s
        low = A-hi-K
        if low:
            v = next(iter(G[next(iter(low))]))
            leaves.discard(v)
        reserve=set(sorted(leaves)[:s-1])
        assert len(reserve)==s-1
    elif m==1:
        branch='clique'
        core=set()
        low=A-hi
        if low:core.add(next(iter(G[next(iter(low))])))
        core.update(sorted(B-core)[:len(B)-s+1-len(core)])
        T.add_nodes_from(core)
        u=next(iter(core))
        T.add_edges_from((u,v) for v in core-{u})
        for v in set(G)-core:T.add_edge(v,next(w for w in G[v] if w in core))
        assert nx.is_tree(T)
        return branch,sum(d==1 for _,d in T.degree()),tau,s
    else:
        branch='single exceptional connector'
        a=next(iter(A-hi))
        C=comps[cid[next(iter(G[a0]))]]
        u=next(v for v in G[a] if v in C)
        T.add_node(u)
        T.add_edges_from((u,v) for v in C-{u})
        joined.add(cid[u])
        attach(a,u)
        assert len(joined)==m
        leaves={v for v in B if T.degree(v)==1}
        assert len(leaves)>=s-1
        reserve=set(sorted(leaves)[:s-1])
    for a in A-K:
        T.add_edge(a,next(v for v in G[a] if v not in reserve))
    assert set(T)==set(G) and nx.is_tree(T)
    assert all(G.has_edge(u,v) for u,v in T.edges())
    return branch,sum(d==1 for _,d in T.degree()),tau,s


def verify(G, counts):
    G=nx.convert_node_labels_to_integers(G)
    n=len(G);N=[sum(1<<j for j in G[i]) for i in range(n)];full=(1<<n)-1
    independent=[False]*(1<<n);independent[0]=True
    alpha=[0]*(1<<n)
    for S in range(1,1<<n):
        v=S&-S;i=v.bit_length()-1
        independent[S]=independent[S^v] and not N[i]&S
        alpha[S]=max(alpha[S^v],1+alpha[S&~(v|N[i])])
    a=alpha[full]
    b=max(S.bit_count()+alpha[full^S] for S in range(1<<n) if independent[S])
    cd=n
    for S in range(1,1<<n):
        if S.bit_count()>=cd:continue
        q=S&-S;seen=q;dom=0
        while q:
            v=q&-q;q^=v;i=v.bit_length()-1;dom|=N[i];nb=N[i]&S&~seen;seen|=nb;q|=nb
        if seen==S and (dom|S)==full:cd=S.bit_count()
    L=n-cd if n>2 else 2
    sigma=sorted(d for _,d in G.degree())[1]
    assert L+b>=2*a+sigma,(list(G.edges()),L,b,a,sigma)
    for S in range(1<<n):
        if not independent[S] or S.bit_count()<2:continue
        A={i for i in range(n) if S>>i&1}
        branch,leaves,tau,s=construct(G,A)
        assert tau==alpha[full^S]
        assert L>=leaves>=len(A)-tau+s,(list(G.edges()),A,branch,L,leaves,tau,s)
        counts[branch]+=1


def main():
    counts=Counter();atlas=0
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G):continue
        verify(G,counts);atlas+=1
    print('atlas connected graphs:',atlas, 'independent-set constructions:',sum(counts.values()),dict(sorted(counts.items())),flush=True)
    rng=random.Random(177);counts=Counter();random_graphs=0
    for n in range(8,13):
        for k in range(16):
            G=nx.gnp_random_graph(n,0.12+0.07*k,seed=rng.randrange(2**32))
            if not nx.is_connected(G):
                parts=list(nx.connected_components(G))
                G.add_edges_from((min(A),min(B)) for A,B in zip(parts,parts[1:]))
            verify(G,counts);random_graphs+=1
    print('random connected graphs:',random_graphs,'independent-set constructions:',sum(counts.values()),dict(sorted(counts.items())),flush=True)
    counts=Counter()
    for s in range(3,6):
        for m in range(2,min(4,11//s)+1):
            G=nx.disjoint_union_all([nx.complete_graph(s) for i in range(m)])
            a0=s*m;a1=a0+1
            G.add_edges_from((a0,v) for v in range(s))
            G.add_edges_from((a1,i*s) for i in range(m))
            if m>=s:continue
            branch,L,tau,ss=construct(G,{a0,a1})
            assert branch=='single exceptional connector' and L>=2-tau+ss
            counts[branch]+=1
    print('explicit exceptional configurations:',sum(counts.values()),flush=True)
    print('PASS')

if __name__=='__main__':main()
