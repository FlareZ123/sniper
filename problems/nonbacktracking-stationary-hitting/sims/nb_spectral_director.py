import networkx as nx
import sympy as S


def check(g):
    n = len(g); d = next(iter(dict(g.degree()).values()))
    assert nx.is_connected(g) and d >= 3 and all(a == d for _, a in g.degree())
    A = S.Matrix(nx.to_numpy_array(g, nodelist=list(g), dtype=int).tolist())
    I = S.eye(n); J = S.ones(n)/n; L = d*I-A
    G = (L+J).inv()-J
    edges = [(i,j) for i in range(n) for j in range(i+1,n) if A[i,j]]
    nbr = [[j for j in range(n) if A[i,j]] for i in range(n)]
    mu = S.Rational(n-1,n*d); ratio = S.Rational(d-2,d-1)
    variance = sum((G[v,v]-G[u,v]-mu)**2 for v in range(n) for u in nbr[v])
    gap = 0
    for v in range(n):
        keep = [i for i in range(n) if i != v]
        W = A.copy()
        for u in nbr[v]: W[u,v] = W[v,u] = ratio
        Lplus = S.diag(*[sum(W[i,j] for j in range(n)) for i in range(n)])-W
        h = Lplus.extract(keep,keep).inv()*S.ones(n-1,1)/n
        gap += sum((G[v,v]-G[u,v]-mu)*(ratio*h[keep.index(u)]-mu) for u in nbr[v])
    assert 0 <= gap <= variance
    # Remove trivial eigenspaces; their columns are constant on each star.
    P = I-J
    if nx.is_bipartite(g):
        c = nx.bipartite.color(g); z = S.Matrix([(-1)**c[x] for x in g])
        P -= z*z.T/n
    girth = nx.girth(g)
    for k in range(1,girth-1):
        Q = sum((A**j/d**(j+1) for j in range(k+1)), S.zeros(n))
        E = (G-Q)*P
        assert all(len({Q[u,v] for u in nbr[v]}) == 1 for v in range(n))
        assert variance == sum((E[u,v]-sum(E[x,v] for x in nbr[v])/d)**2 for v in range(n) for u in nbr[v])
        assert variance <= S.trace(E.T*E)
        assert variance <= S.trace(E.T*L*E)
        # Exact matrix form of the spectral error, no floating eigenvalues.
        assert E == G*(A/d)**(k+1)*P
    return girth, gap, variance

if __name__ == '__main__':
    graphs = [g for g in nx.graph_atlas_g() if len(g) and nx.is_connected(g)
              and len(set(dict(g.degree()).values())) == 1 and min(dict(g.degree()).values()) >= 3]
    graphs += [nx.petersen_graph(), nx.cubical_graph(), nx.heawood_graph(), nx.dodecahedral_graph(),
               nx.complete_bipartite_graph(4,4), nx.circular_ladder_graph(5)]
    graphs += [nx.random_regular_graph(d, n, seed=100+n+d) for d,n in [(3,10),(4,10),(5,12),(6,12),(3,16)]]
    total=0; nonzero=0
    for g in graphs:
        if not nx.is_connected(g): continue
        girth,gap,var = check(g); total += 1; nonzero += int(bool(gap>0))
    print(f'PASS: {total} connected regular graphs; {nonzero} strictly positive gaps; exact rational modified networks and all 1<=k<=g-2.')
