"""Independent literal forcing checks and core count cross-check."""
from functools import lru_cache
from collections import Counter
import networkx as nx
from forest_core_census_agent39 import table


def mz_literal(G):
    n=len(G)
    if n==0: return 0
    nodes=list(G); idx={v:i for i,v in enumerate(nodes)}
    a=[sum(1<<idx[u] for u in G[v]) for v in nodes]
    @lru_cache(None)
    def succeeds(w):
        if not w:return True
        for i in range(n):
            if w>>i&1:continue
            v=a[i]&w
            if v and not (v&(v-1)):
                return succeeds(w^v)
        return False
    return max(w.bit_count() for w in range(1<<n) if succeeds(w))


def check(G):
    @lru_cache(None)
    def delta(u,v):
        return int(sum(delta(w,u)==0 for w in G[u] if w!=v)>=2)
    q={u:sum(delta(v,u)==0 for v in G[u]) for u in G}
    minimal=all(q.values())
    if minimal:
        L={u for u in G if q[u]==1}
        M={u for u in G if q[u]==2}
        H=set(G)-L-M
        S=nx.Graph();S.add_nodes_from(L|M)
        for u,v in G.edges:
            if delta(u,v)==delta(v,u)==0:S.add_edge(u,v)
            elif u in L or v in L:assert (u in L and v in H) or (v in L and u in H)
        assert all(S.degree(u)==1 for u in L)
        assert all(S.degree(u)==2 for u in M)
        assert all(sum(v in L for v in G[u])>=3 for u in H)
        t=len(M)+len(L)//2+2*len(H)
        assert 2*t-len(G)==len(M)+3*len(H)
        return minimal,t
    return minimal,None


def literal_test(G):
    pred,t=check(G)
    z=mz_literal(G)
    ds=[]
    for v in G:
        H=G.copy();H.remove_node(v);ds.append(mz_literal(H))
    assert pred==all(x<z for x in ds),(G.edges,z,ds,pred)
    if pred:assert t==z
    return pred,z,2*z-len(G)


if __name__=='__main__':
    stats=Counter();count=deletions=0
    for n in range(1,13):
        gs=[nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)
        for G in gs:
            count+=1;deletions+=n
            pred,t,d=literal_test(G)
            if pred:stats[t,d]+=1
    print('PASS trees',count,'literal deletions',deletions,'minimal',sum(stats.values()))
    fs=Counter();count=deletions=0
    for G in nx.graph_atlas_g():
        if len(G) and not nx.is_forest(G):continue
        count+=1;deletions+=len(G)
        pred,t,d=literal_test(G)
        if pred:fs[t,d]+=1
    print('PASS atlas forests',count,'literal deletions',deletions,'minimal',sum(fs.values()))
    C,F=table(8,20)
    tree_checks=forest_checks=0
    for d in range(9):
        for t in range(21):
            n=2*t-d
            if 1<=n<=12:
                assert C[d][t]==stats[t,d],(t,d,C[d][t],stats[t,d]);tree_checks+=1
            if 0<=n<=7:
                assert F[d][t]==fs[t,d],(t,d,F[d][t],fs[t,d]);forest_checks+=1
    print('PASS coefficient checks',tree_checks,forest_checks)
