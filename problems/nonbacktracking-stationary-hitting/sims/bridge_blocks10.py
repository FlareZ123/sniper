"""Exact rational diagnostics for Agent 10 bridge/block bounds."""
import networkx as nx
import sympy as sp
from fractions import Fraction as F


def local(H, alpha, degree, target, modified=False):
    vs = [v for v in H if v != target]
    idx = {v: i for i,v in enumerate(vs)}
    L = sp.zeros(len(vs))
    ports = {}
    for u,v in H.edges:
        R = 1-F(1,degree[u])-F(1,degree[v])
        if modified and target in (u,v):
            R += F(1,degree[target])
        c = 1/R
        if u != target:
            L[idx[u],idx[u]] += c
        if v != target:
            L[idx[v],idx[v]] += c
        if target not in (u,v):
            L[idx[u],idx[v]] -= c
            L[idx[v],idx[u]] -= c
        else:
            ports[u if v==target else v] = c
    rhs = sp.Matrix([alpha[v] for v in vs])
    f = L.inv()*rhs
    energy = F((rhs.T*f)[0])
    p = {v: F(f[idx[v]])*c for v,c in ports.items()}
    assert all(x>=0 for x in p.values())
    assert sum(p.values()) == 1-alpha[target]
    return energy,p


def decomposition(G, blocks, direct=False):
    degree = dict(G.degree()); D = min(degree.values()); N = sum(degree.values())
    pi = {v:F(d,N) for v,d in degree.items()}
    C = sum((1-pi[v])**2/degree[v] for v in G)
    S = J = cross = F(0)
    B = len(list(nx.bridges(G)))
    for vertices in blocks:
        H = G.subgraph(vertices).copy(); s = len(H)
        if s == 1:
            continue
        G0 = G.copy(); G0.remove_edges_from(H.edges)
        alpha = {v:sum(pi[w] for w in nx.node_connected_component(G0,v)) for v in H}
        assert sum(alpha.values()) == 1
        A = sum(x*x for x in alpha.values())
        ideal_sq = F(s-1,s)+2*A/s-F(2,s*s)
        HJ = Hcross = F(0); err = [F(0),F(0)]
        for v in H:
            p = local(H,alpha,degree,v)[1]; pp = local(H,alpha,degree,v,True)[1]
            HJ += sum(t*t for t in p.values()); Hcross += sum(p[u]*pp[u] for u in p)
            for k,ports in enumerate((p,pp)):
                err[k] += sum((ports.get(u,0)-(1+alpha[u]-alpha[v])/s)**2 for u in H if u!=v)
        assert HJ <= s-1
        h = max(s-1-d for _,d in H.degree())
        if 2*h < s:
            eta = (1+F(1,D*(D-2)))*F(s,s-2*h)-1
            assert all(t<=2*eta for t in err)
            excess = HJ-ideal_sq-2*eta
            assert excess<=0 or excess*excess<=16*eta/s
        cross += Hcross; J += HJ
        if s==2:
            x = next(iter(alpha.values()))
            assert Hcross == x*x+(1-x)**2
            S += Hcross
    gap = cross-C
    assert gap >= 0 and gap <= J-C
    assert gap >= S-F(2*B,D)
    if direct:
        direct_gap = F(0)
        for v in G:
            E,p = local(G,pi,degree,v); Ep,pp = local(G,pi,degree,v,True)
            direct_gap += degree[v]*(Ep-E)-(1-pi[v])**2/degree[v]
            assert degree[v]*(Ep-E) == sum(p[u]*pp[u] for u in p)
        assert gap == direct_gap
    return gap,S


def clique_union(D, kind):
    G=nx.Graph()
    if kind=='windmill':
        G.add_edges_from([(0,1),(1,2),(2,0)])
        for u in range(3):
            V=[u]+list(range(3+u*D,3+(u+1)*D))
            G.add_edges_from(nx.complete_graph(V).edges)
    elif kind=='bridge_chain':
        for i in range(3):
            V=list(range(i*(D+1),(i+1)*(D+1)))
            G.add_edges_from(nx.complete_graph(V).edges)
            if i:
                G.add_edge(V[0],V[0]-1)
    elif kind=='mixed':
        G.add_edge(0,1)
        for u in [0,1]:
            for a in (2,2+2*D):
                V=[u]+list(range(a+u*D,a+(u+1)*D))
                G.add_edges_from(nx.complete_graph(V).edges)
    else:
        raise ValueError(kind)
    return G


def check(G,direct=False):
    n=len(G); D=min(dict(G.degree()).values())
    bridges=list(nx.bridges(G)); B=len(bridges)
    assert (D-1)*(B+1)<=n
    if B:
        assert n >= (D+1)*(B+1)-D*((B-1)//(D-1))
    blocks=list(nx.biconnected_components(G))
    gap,S=decomposition(G,blocks,direct)
    G0=G.copy(); G0.remove_edges_from(bridges)
    components=list(nx.connected_components(G0))
    g2,S2=decomposition(G,components+[set(e) for e in bridges])
    assert gap==g2 and S==S2
    is_clique=lambda V: G.subgraph(V).number_of_edges()==len(V)*(len(V)-1)//2
    if all(is_clique(V) for V in components):
        assert abs(gap-S)<=F(9*n,D*(D-1))
    if D>=8 and all(is_clique(V) for V in blocks):
        assert gap<=S+F(3,4)*(F(n-1,D)-F(D-1,D)*B)+F(17*n,D*D)
    return gap


if __name__=='__main__':
    count=0
    for G in nx.graph_atlas_g():
        if len(G)<4 or not nx.is_connected(G) or min(dict(G.degree()).values())<3:
            continue
        check(G,True); count+=1
    print('atlas full exact comparisons:',count,flush=True)
    for D in (3,8):
        for kind in ('windmill','bridge_chain','mixed'):
            G=clique_union(D,kind); gap=check(G,D==3)
            print('constructed',D,kind,'n',len(G),'gap',str(gap),flush=True)
    print('All exact diagnostics passed.')
