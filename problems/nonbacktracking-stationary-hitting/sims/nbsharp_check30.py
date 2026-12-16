"""Exact rational check of the weighted-tree variance and sharp NBRW gap.
Requires networkx; no floating-point arithmetic. Python 3.10+.
"""
from fractions import Fraction as F
import networkx as nx


def inverse(a):
    n = len(a)
    t = [row[:] + [F(i == j) for j in range(n)] for i, row in enumerate(a)]
    for i in range(n):
        j = next(j for j in range(i, n) if t[j][i])
        t[i], t[j] = t[j], t[i]
        v = t[i][i]
        t[i] = [x / v for x in t[i]]
        for j in range(n):
            if i != j and t[j][i]:
                v = t[j][i]
                t[j] = [a-v*b for a,b in zip(t[j], t[i])]
    return [row[n:] for row in t]


def network(vertices, es, R):
    z = nx.Graph()
    z.add_nodes_from(vertices)
    z.add_edges_from(e for e, r in zip(es, R) if r == 0)
    assert nx.is_forest(z)
    idx = {v: i for i, c in enumerate(nx.connected_components(z)) for v in c}
    k = max(idx.values())+1
    L = [[F(0) for _ in range(k)] for _ in range(k)]
    for (u,v), r in zip(es, R):
        i,j = idx[u],idx[v]
        if i != j:
            c = 1/r
            L[i][i] += c
            L[j][j] += c
            L[i][j] -= c
            L[j][i] -= c
    M = inverse([row[:-1] for row in L[:-1]])
    M = [row+[F(0)] for row in M]+[[F(0)]*k]
    def voltage(b):
        rhs = [F(0)]*k
        for v in vertices:
            rhs[idx[v]] += b[v]
        return [sum(x*y for x,y in zip(row,rhs)) for row in M]
    def energy(b):
        f = voltage(b)
        return sum(b[v]*f[idx[v]] for v in vertices)
    def probabilities():
        return [F(1) if r == 0 else (M[idx[u]][idx[u]]+M[idx[v]][idx[v]]-2*M[idx[u]][idx[v]])/r for (u,v),r in zip(es,R)]
    return energy, probabilities


def check(g):
    n = len(g); N = 2*g.number_of_edges(); d = dict(g.degree())
    pi = {v:F(d[v],N) for v in g}; rho = {v:F(1,2)-F(1,d[v]) for v in g}
    es = list(g.edges()); R = [rho[u]+rho[v] for u,v in es]
    base, prob = network(g,es,R); p = prob()
    assert all(0 <= z <= 1 for z in p)
    assert sum(p) == n-1
    V = sum(z*(1-z) for z in p)
    assert V >= sum(rho.values())+F(1,3)
    for edges in nx.biconnected_component_edges(g):
        edges = list(edges)
        if len(edges) == 1: continue
        h = nx.Graph(edges); hd = dict(h.degree())
        _, f = network(h, edges, [rho[u]+rho[v] for u,v in edges]); ps = f()
        assert sum(z*(1-z) for z in ps) >= sum(F(1,2)-F(1,k) for k in hd.values())+F(1,3)
    delta = F(0)
    for v in g:
        b = {u:pi[u]-(u==v) for u in g}
        plus, _ = network(g,es,[r+(F(1,d[v]) if v in e else 0) for e,r in zip(es,R)])
        gamma = d[v]*(plus(b)-base(b))-(1-pi[v])**2/d[v]
        assert gamma >= 0
        delta += gamma
    assert delta <= F(n,2)-F(4,3)+F(2*n-1,N)
    return V-sum(rho.values()), delta


def main():
    count=0; best=None; best_ratio=F(0)
    for g in nx.graph_atlas_g():
        if len(g)<4 or min(dict(g.degree()).values())<2 or not nx.is_connected(g) or g.number_of_edges()==len(g):
            continue
        slack, gap = check(g)
        best=slack if best is None else min(best,slack)
        best_ratio=max(best_ratio,gap/len(g)); count+=1
    print('atlas graphs:',count,'minimum variance excess:',best,'maximum gap/n:',best_ratio)
    for n in [12,25,60,125]:
        q=max(k for k in range(n) if k**3<=n*n)
        g=nx.disjoint_union(nx.complete_graph(3),nx.complete_graph(q))
        nx.add_path(g,[0]+list(range(3+q,n))+[3]); assert len(g)==n
        slack,gap=check(g)
        print('lollipop n:',n,'variance excess:',slack,'gap/n:',gap/n)

if __name__=='__main__': main()
