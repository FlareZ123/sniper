"""Exact diagnostics for the forest identity and even-regular gap. Requires NetworkX, SymPy."""
from fractions import Fraction as F
from itertools import combinations
import networkx as nx
import sympy as sp
from bridge_blocks10 import local


def tree_count(G):
    if len(G)==1:
        return 1
    L=sp.Matrix(nx.laplacian_matrix(G).toarray())
    return int(L[1:,1:].det())


def forest_count(G):
    """Count each unrooted two-forest once, by the side containing root."""
    vs=set(G); r=min(vs); other=sorted(vs-{r})
    total=0
    for k in range(len(other)):
        for A in combinations(other,k):
            S={r,*A}; T=vs-S
            if nx.is_connected(G.subgraph(S)) and nx.is_connected(G.subgraph(T)):
                total+=tree_count(G.subgraph(S))*tree_count(G.subgraph(T))
    return total


def cuts(G,T):
    out=[]
    for u,v in list(T.edges):
        T.remove_edge(u,v)
        S=nx.node_connected_component(T,u); k=nx.cut_size(G,S)
        out.append((k,min(len(S),len(G)-len(S))))
        T.add_edge(u,v)
    return out


def check(G,enumerate_trees=False):
    G=nx.convert_node_labels_to_integers(G); n=len(G)
    deg=dict(G.degree()); D=min(deg.values())
    L=sp.Matrix(nx.laplacian_matrix(G,nodelist=list(range(n))).toarray())
    K=sp.zeros(n); K[1:,1:]=L[1:,1:].inv()
    r=lambda u,v: F(K[u,u]+K[v,v]-2*K[u,v])
    w2=sum(r(u,v)**2 for u,v in G.edges)
    assert sum(r(u,v) for u,v in G.edges)==n-1
    Z=tree_count(G); Z2=forest_count(G); ratio=F(Z2,Z)
    J0=0
    for u,v in G.edges:
        p=F(K[v,v]-K[u,v]); q=F(K[u,u]-K[v,u])
        assert p>=0 and q>=0 and p+q==r(u,v)
        J0+=p*p+q*q
    assert 3*J0==w2+2*ratio
    pi={v:F(deg[v],2*G.number_of_edges()) for v in G}
    meanR=sum(pi[u]*pi[v]*r(u,v) for u in G for v in G)
    a=K*sp.Matrix(list(pi.values())); J=F(0)
    for u,v in G.edges:
        p=F(a[u]-a[v]+K[v,v]-K[u,v]); q=F(a[v]-a[u]+K[u,u]-K[v,u])
        assert p>=0 and q>=0 and p+q==r(u,v)
        J+=p*p+q*q
    assert J==J0-meanR
    if D>=3 and len(set(deg.values()))==1:
        d=D; ell=F(2,d+1)
        assert all(ell<=r(u,v)<=1 for u,v in G.edges)
        assert (d+1)*w2<=3*n-d-3
        gap=F(0)
        for v in G:
            E,p=local(G,pi,deg,v); Ep,pp=local(G,pi,deg,v,True)
            gap+=d*(Ep-E)-(1-pi[v])**2/d
        C=F(n,d)*(1-F(1,n))**2; B=J-C
        assert (1-F(1,d-2))*B<=gap<=B
    def check_cuts(T):
        ks=cuts(G,T)
        for k,t in ks:
            if t<=D: assert k>=t*(D+1-t)
            if len(set(deg.values()))==1 and D%2==0: assert k%2==0
        for K0 in range(1,(D-1)//2+1):
            N=sum(k<=K0 for k,_ in ks)
            assert (D-2*K0)*(D+1)*(N+1)<=D*n
            if 3*K0<=D: assert (D+1)*(N+1)<=2*n
        return sum(F(1,k) for k,_ in ks)
    check_cuts(nx.minimum_spanning_tree(G))
    if enumerate_trees:
        trees=list(nx.SpanningTreeIterator(G))
        assert len(trees)==Z
        assert sum(check_cuts(T) for T in trees)/Z==ratio
    return ratio


if __name__=='__main__':
    count=0; regular=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G) or min(dict(G.degree()).values())<3:
            continue
        check(G,len(G)<=5); count+=1
        regular+=len(set(dict(G.degree()).values()))==1
    print('atlas exact forest/port identities:',count,'regular gap checks:',regular,flush=True)
    for G in (nx.path_graph(5),nx.cycle_graph(6),nx.diamond_graph(),nx.house_graph(),nx.complete_bipartite_graph(3,3)):
        print('additional',len(G),G.number_of_edges(),'F2/Z',check(G,True),flush=True)
    print('All exact diagnostics passed.')
