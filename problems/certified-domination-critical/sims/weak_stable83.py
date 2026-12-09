"""Independent checks of Miotk P5.8 and parameterized extremal constructions.
No author checker imported. Python 3, NetworkX, SciPy (for optional larger tests).
"""
import itertools
import networkx as nx


def literal(G, cert=True):
    n = len(G)
    index = {v: i for i, v in enumerate(G)}
    nbr = [sum(1 << index[u] for u in G[v]) for v in G]
    allv = (1 << n) - 1
    for k in range(n + 1):
        for ids in itertools.combinations(range(n), k):
            X = sum(1 << i for i in ids)
            if all((nbr[i] & X) for i in range(n) if not X >> i & 1):
                if not cert or all((nbr[i] & (allv ^ X)).bit_count() != 1 for i in ids):
                    return k
    raise AssertionError('full vertex set must work')


def review_profile(G):
    if len(G) < 3:
        return len(G), {v: 1 for v in G}
    assert nx.is_connected(G)
    L = {v for v in G if G.degree(v) == 1}
    S = {next(iter(G[v])) for v in L}
    R = set(G) - S - L
    W = {s for s in S if len(set(G[s]) & L) == 1}
    U = {v for v in R if not set(G[v]) & S}
    F = {s: set(G[s]) & R for s in W}
    T = []
    for bits in range(1 << len(R)):
        X = {v for i, v in enumerate(R) if bits >> i & 1}
        if all(v in X or set(G[v]) & X for v in U):
            P = {s for s in W if F[s] <= X}
            T.append((X, P, len(X) + len(P)))
    m = min(f for X, P, f in T)
    opt = [(X, P) for X, P, f in T if f == m]
    drops = {s: int(any(s in P for X, P in opt)) for s in S}
    for v in R:
        drops[v] = int(v in U and any(
            v in X and not set(G[v]) & X and
            all(set(G[u]) & (S | (X - {v})) for u in G[v])
            for X, P in opt))
    for l in L:
        s = next(iter(G[l]))
        if s not in W:
            if len(set(G[s]) & L) >= 3:
                d = 0
            elif len(G) == 3:
                d = -1
            else:
                d = m - min(f + int((set(G[s]) & R) <= X) for X, P, f in T)
        elif G.degree(s) == 2:
            t = next(u for u in G[s] if u != l)
            if t in S:
                d = max(2 + m - f + int(t in P) for X, P, f in T)
            else:
                d = max(2 + m - f - int((set(G[t]) & R) <= X)
                        for X, P, f in T if t in X)
        else:
            Q = W & set(G[s])
            S0 = S - {s}
            U0 = {v for v in R if not (set(G[v]) & S0)}
            A = max(m - f + int(s in P) for X, P, f in T)
            B = [1 + m - f + int(s in P) + len(Q & P) for X, P, f in T
                 if all(v in X or set(G[v]) & X for v in U0)
                 and set(G[s]) & (S0 | X)]
            d = max([A] + B)
        drops[l] = d
    return len(S) + m, drops


def extremal(h, k, bip=False):
    """k>=3, h>=1; roots A, k weak supports, m local groups."""
    G = nx.Graph()
    A = [('a', j) for j in range(h)]
    G.add_nodes_from(A)
    for s in range(k):
        G.add_edge(('s', s), ('l', s))
        G.add_edges_from((('s', s), a) for a in A)
    m = k + h - (1 if bip else 2)
    for i in range(m):
        z = ('z', i)
        if bip:
            G.add_edge(z, ('b', 0))
        for j, a in enumerate(A):
            d = ('d', i, j)
            G.add_edge(a, d)
            G.add_edge(z, d)
            if not bip:
                G.add_edge(a, z)
    return G


def literal_milp(G, cert=True):
    # Independent literal 0-1 model. Every selected v has outside count
    # 0 or >=2. Auxiliary y_v is allowed to be 1 only in the latter case.
    import numpy as np
    from scipy.optimize import milp, Bounds, LinearConstraint
    from scipy.sparse import lil_matrix
    V = list(G); n = len(V); idx = {v: i for i, v in enumerate(V)}
    if not n:
        return 0
    m = 3*n if cert else n
    N = 2*n if cert else n
    M = lil_matrix((m, N)); lo = np.full(m, -np.inf); hi = np.full(m, np.inf)
    for i,v in enumerate(V):
        nb = [idx[u] for u in G[v]]; d = len(nb)
        M[i,i] = 1
        for j in nb: M[i,j] = 1
        lo[i] = 1
        if cert:
            # outside=d-sum(x_j); outside <= d*(1-x_i+y_i)
            # outside >= 2*y_i; y_i free when x_i=0 (choose 0).
            for j in nb:
                M[n+i,j] = -1; M[2*n+i,j] = 1
            M[n+i,i] = d; M[n+i,n+i] = -d; hi[n+i] = 0
            M[2*n+i,n+i] = 2; hi[2*n+i] = d
    c = np.r_[np.ones(n), np.zeros(N-n)]
    res = milp(c, integrality=np.ones(N), bounds=Bounds(0,1),
               constraints=LinearConstraint(M.tocsr(),lo,hi),
               options={'mip_rel_gap':0.0})
    assert res.success, res.message
    X = {v for v,i in idx.items() if res.x[i] > 0.5}
    assert all(v in X or set(G[v]) & X for v in G)
    assert not cert or all(len(set(G[v])-X) != 1 for v in X)
    assert abs(res.fun-len(X)) < 1e-6
    return len(X)


def main():
    graphs = marks = leaves = 0
    for G in nx.graph_atlas_g():
        if not len(G) or not nx.is_connected(G):
            continue
        c, ds = review_profile(G)
        assert c == literal(G)
        stable = all(d <= 0 for d in ds.values())
        for v in G:
            H = G.copy(); H.remove_node(v)
            d = c - literal(H)
            if G.degree(v) == 1 or len(G) < 3:
                assert d == ds[v], (G.edges(), v, d, ds[v])
                leaves += 1
            else:
                assert max(d,0) == ds[v], (G.edges(), v, d, ds[v])
            marks += 1
        if stable and len(G)>=3:
            g = literal(G, False)
            W = [v for v in G if sum(G.degree(u)==1 for u in G[v])==1]
            S = {v for v in G if any(G.degree(u)==1 for u in G[v])}
            h = min((sum(G.degree(u)>1 and u not in S for u in G[v]) for v in W),default=g)
            assert h>=1
            assert c <= max(g, 2*g-h-2-int(nx.is_bipartite(G)))
        graphs += 1
    print('atlas:',graphs,'connected graphs,', marks,'marked comparisons,', leaves,'exact leaf/small drops')
    fam = count = 0
    for bip,h,k in itertools.product((False,True),range(1,4),range(3,6)):
        G = extremal(h,k,bip)
        assert nx.is_connected(G) and nx.is_bipartite(G)==bip
        g = k+h+int(bip); c = 2*g-h-2-int(bip)
        assert literal_milp(G,False)==g and literal_milp(G)==c
        for v in G:
            H=G.copy(); H.remove_node(v)
            assert literal_milp(H)>=c, (bip,h,k,v)
            count += 1
        fam += 1
    print('extremal:',fam,'families,',count,'literal MILP deletion optima (corroboration only)')

if __name__ == '__main__': main()
