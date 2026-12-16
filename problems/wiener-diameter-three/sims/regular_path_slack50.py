"""Exact scalar and graph diagnostics for the diameter-three path-slack proof.
Requires Python 3 and networkx for the optional graph checks.
"""
from fractions import Fraction

def cost(n, p):
    a, r = divmod(n, p)
    return p*(n-1) + p*a*(a-1)//2 + r*a

def lower(n, d):
    den = 2*(d*d*(d-1)+1)
    return n*d + (n*(n-d)*d*(d-1)+den-1)//den

def moore(d):
    return 1+d+d*(d-1)+d*(d-1)**2

def scalar_checks():
    counts = []
    exceptions = []
    for d in range(2, 7):
        count = 0
        for n in range(2*d+2, moore(d)+1):
            if n*d % 2:
                continue
            count += 1
            if lower(n,d) < min(cost(n,d), cost(n,d+1)):
                exceptions.append((d,n))
        counts.append(count)
    assert counts == [2,8,44,48,174]
    assert exceptions == [(3,22)]
    return counts

def slack_check(G):
    import networkx as nx
    n = len(G)
    D = dict(nx.all_pairs_shortest_path_length(G))
    assert nx.is_connected(G) and max(max(v.values()) for v in D.values()) == 3
    ds = dict(G.degree())
    r = {u:sum(t==2 for t in D[u].values()) for u in G}
    ss = sum(r.values())
    M = {}; Z = {}; Y = {}
    for u in G:
        M[u] = sum(len(set(G[u]) & set(G[w]))-1 for w,t in D[u].items() if t==2)
        Z[u] = sum(D[v][w]==2 for v in G[u] for w,t in D[u].items() if t==2)
        Y[u] = sum(sum(D[v][w]==2 for v in G[u])-1 for w,t in D[u].items() if t==3)
    S = sum(M.values()) + sum(Z.values()) + sum(Y.values())
    assert min(M.values()) >= 0 and min(Z.values()) >= 0 and min(Y.values()) >= 0
    assert sum(ds.values()) + sum(ds[u]*r[u] for u in G) - n*(n-1) == S
    d = max(ds.values()); E=n*d-sum(ds.values())
    if d>=2:
        good=[u for u in G if ds[u]==d and all(ds[v]==d for v in G[u])]
        for u in good:
            assert Fraction(M[u]+Z[u]+Y[u]) >= 1-Fraction(r[u],d*(d-1))
        assert S >= n-(d+1)*E-Fraction(ss,d*(d-1))
    delta=sum(ds.values())+ss//2
    assert ss%2==0
    if E==0:
        assert delta>=min(cost(n,d), cost(n,d+1))
    if d>=11 and 4*E<=d:
        assert delta>=min(cost(n,p) for p in range(2,n//2+1))
    return E==0, d>=11 and 4*E<=d

def graph_checks():
    import networkx as nx
    import random
    checked=reg=near=0
    rng=random.Random(501209)
    graphs=list(nx.graph_atlas_g())
    # Broad range of degrees; only diameter-three graphs are applicable.
    for n in range(8,65,2):
        for d in range(2,min(n-1,18)):
            for i in range(2):
                G=nx.random_regular_graph(d,n,seed=rng.randrange(2**32))
                graphs.append(G)
                if d>=11:
                    H=G.copy()
                    H.remove_edges_from(rng.sample(list(H.edges()), min(d//8,len(H.edges()))))
                    graphs.append(H)
    for G in graphs:
        if len(G)<4 or not nx.is_connected(G) or nx.diameter(G)!=3:
            continue
        a,b=slack_check(G); checked+=1; reg+=a; near+=b
    print(f'graph checks: {checked}, regular {reg}, near-regular {near}')

if __name__=='__main__':
    print('scalar checks:',scalar_checks(),'one infeasible Moore exception')
    graph_checks()
    print('PASS')
