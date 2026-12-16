"""Exact graph-atlas and explicit sharp-family checks for k-domination rigidity."""
import networkx as nx
from collections import Counter

def parameters(g,k):
    n=len(g)
    adj=[sum(1<<j for j in g[i]) for i in g]
    alpha=max(s.bit_count() for s in range(1<<n) if all(not(adj[i]&s) for i in g if s>>i&1))
    gamma=min(s.bit_count() for s in range(1<<n) if all((adj[i]&s).bit_count()>=k for i in g if not s>>i&1))
    return alpha,gamma

def main():
    checked=Counter();failures=[]
    for g in nx.graph_atlas_g():
        n=len(g)
        if n<3 or not nx.is_connected(g):continue
        d=dict(g.degree());delta=min(d.values());high={v for v in g if d[v]>delta}
        a1=sum(len(set(g[v])&high)==1 for v in g)
        for k in range(2,n):
            alpha,gamma=parameters(g,k)
            assert gamma<=k*alpha
            if delta<k:assert gamma<=k*alpha-1
            for v in g:
                Q=set(g[v])|{v}
                simplicial=all(g.has_edge(x,y) for x in Q for y in Q if x<y)
                private=sum(set(g[x])|{x}==Q for x in Q)
                if d[v]==k and not simplicial:assert gamma<=k*alpha-1
                if simplicial and len(Q)<=2*k-1 and private<k:
                    assert gamma<=k*alpha-1
                    checked['simplicial']+=1
                if gamma==k*alpha and d[v]==k and n>k+1:
                    assert simplicial and private==k
                    checked['degree_k_equality']+=1
            if delta+a1>=k and gamma>alpha*(delta+a1)-1:
                assert n==k+1 and delta==k
                checked['repaired_exceptions']+=1
                if k==2:failures.append((n,list(g.edges())))
            checked['graph_k']+=1
        checked['graphs']+=1
    assert failures==[(3,[(0,1),(0,2),(1,2)])]
    for k in range(2,7):
        for s in (k,k+1):
            g=nx.disjoint_union(nx.complete_graph(s),nx.complete_graph(k+1))
            for i in range(k-1,s):g.add_edge(i,s)
            if k<=5:assert parameters(g,k)==(2,2*k-1)
            checked['sharp_families']+=1
    print(dict(checked),'unique k=2 failure',failures)

if __name__=='__main__':main()
