"""Literal deterministic common {1,3} mod 8 construction for pseudoforests.
Run with networkx installed. No enumeration assumption enters the proof.
"""
import networkx as nx
from itertools import product
from collections import deque

def elementary(G):
    """Independent pair of labels in C2^2; exact feasibility criterion."""
    H=G.copy()
    H.remove_edges_from([(u,v) for u,v in G.edges if (G.degree(u)-G.degree(v))%2])
    for C in nx.connected_components(G):
        Hc=H.subgraph(C)
        if not nx.is_bipartite(Hc): return False
        parts=list(nx.connected_components(Hc))
        if all(len(S)%2==0 for S in parts):
            if sum(sum(nx.bipartite.color(Hc.subgraph(S)).values()) for S in parts)%2:
                return False
    return True

def fixed_pair(G):
    """All components >=3 and pseudoforest; if elementary feasible,
    return literal edge->1/3 map. A tree needs no elementary promise."""
    labels={}
    def edge(u,v,b): labels[frozenset((u,v))]=1+2*b
    def options(v, children, incoming):
        m=len(children); d=G.degree(v)
        out={}
        # Only the first four k suffice for safe weights; the single-child
        # case explicitly checks the unique possible leaf edge.
        for k in range(min(m,3)+1):
            w=(d+2*(incoming+k))%8
            if w not in (1,3) or (m==1 and w!=1+2*k):
                out[w]=k
        return out
    def branch(v,p,b,forbid):
        # Stack avoids Python recursion for long paths. The parent sum
        # is forbidden; every nonleaf offers two safe possibilities.
        stack=[(v,p,b,forbid)]
        while stack:
            v,p,b,f=stack.pop()
            edge(v,p,b)
            ch=[u for u in G[v] if u!=p]
            if not ch:
                assert 1+2*b != f
                continue
            opts={w:k for w,k in options(v,ch,b).items() if w not in (1,3)}
            assert len(opts)>=2, (v,ch,b,opts)
            w,k=next((w,k) for w,k in opts.items() if w!=f)
            stack.extend((u,v,int(i<k),w) for i,u in enumerate(ch))
    for C in nx.connected_components(G):
        H=G.subgraph(C)
        assert len(C)>=3 and H.number_of_edges()<=len(C)
        if H.number_of_edges()==len(C)-1:
            r=next(v for v in C if G.degree(v)==1)
            v=next(iter(G[r]))
            branch(v,r,0,1)
            continue
        cyc=nx.cycle_basis(H)[0]; n=len(cyc)
        cycle_set=set(cyc)
        ch=[[u for u in G[v] if u not in cycle_set] for v in cyc]
        Z={i for i in range(n) if not ch[i]}
        aux=nx.Graph(); aux.add_nodes_from(range(n))
        for i in Z:
            if (i+1)%n in Z: aux.add_edge((i-1)%n,(i+1)%n)
        if not nx.is_bipartite(aux): return None
        b=nx.bipartite.color(aux)
        for i in range(n): edge(cyc[i],cyc[(i+1)%n],b[i])
        opts=[options(cyc[i],ch[i],b[(i-1)%n]+b[i]) for i in range(n)]
        # For a zero-attachment vertex the only count is zero, always even.
        weights={i:next(iter(opts[i])) for i in Z}
        odd={i for i in range(n) if len(ch[i])%2}
        A=nx.Graph();A.add_nodes_from(odd)
        A.add_edges_from((i,(i+1)%n) for i in odd if (i+1)%n in odd)
        for S in nx.connected_components(A):
            B=A.subgraph(S)
            if B.number_of_edges()==len(S):
                if len(S)%2: return None # elementary infeasible
                seq=list(range(n))
                # Unequal two-element lists: rotate to first vertex with
                # a residue absent from predecessor. Else alternate.
                start=next((i for i in seq if set(opts[i])-set(opts[(i-1)%n])),None)
                if start is None:
                    assert all(len(opts[i])>=2 for i in seq)
                    x,y=list(opts[0])[:2]
                    weights.update({i:(x,y)[i%2] for i in seq})
                    continue
                seq=[(start+i)%n for i in range(n)]
                weights[start]=next(iter(set(opts[start])-set(opts[(start-1)%n])))
                seq=seq[1:]
            else:
                start=next(i for i in S if B.degree(i)<=1)
                seq=list(nx.dfs_preorder_nodes(B,start))
            for i in seq:
                blocked={weights[j] for j in ((i-1)%n,(i+1)%n) if j in weights}
                weights[i]=next(w for w in opts[i] if w not in blocked)
        for i in range(n):
            if i not in weights:
                blocked={weights[j] for j in ((i-1)%n,(i+1)%n) if j in weights}
                weights[i]=next(w for w in opts[i] if w not in blocked)
        for i,v in enumerate(cyc):
            w=weights[i]; k=opts[i][w]
            for j,u in enumerate(ch[i]): branch(u,v,int(j<k),w)
    assert len(labels)==G.number_of_edges()
    return labels

def check(G, labels):
    w={v:sum(labels[frozenset((v,u))] for u in G[v])%8 for v in G}
    assert all(x in (1,3) for x in labels.values())
    assert all(w[u]!=w[v] for u,v in G.edges)
    return G.number_of_edges()

if __name__=='__main__':
    nt=nu=edges=0
    for n in range(3,14):
        for G in nx.nonisomorphic_trees(n):
            edges+=check(G,fixed_pair(G)); nt+=1
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G) or G.number_of_edges()!=len(G): continue
        if elementary(G):
            edges+=check(G,fixed_pair(G)); nu+=1
    # Unbounded proof's most restrictive odd attachment and zero-run
    # configurations, many cycles beyond atlas order.
    for n in range(3,7):
        for ms in product(range(4),repeat=n):
            G=nx.cycle_graph(n); v=n
            for i,m in enumerate(ms):
                for _ in range(m): G.add_edge(i,v);v+=1
            if elementary(G):
                edges+=check(G,fixed_pair(G)); nu+=1
    print(f'PASS trees={nt} unicyclic={nu} literal_edges={edges}')
