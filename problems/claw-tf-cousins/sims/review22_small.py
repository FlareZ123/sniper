"""Independent small-case corroboration of claw cover polarity classes."""
import networkx as nx

for n in (1, 3):
    L = 3*n
    G = nx.Graph()
    G.add_edges_from((m, (m+1) % (2*L)) for m in range(2*L))
    G.add_edges_from((2*L+a, m) for a in range(L) for m in (a, a+L))
    G.add_edges_from((2*L+a, 3*L+a % n) for a in range(L))
    D = nx.Graph()
    D.add_edges_from(((u,s), (v,1-s)) for u,v in G.edges for s in (0,1))
    A = list(nx.algorithms.isomorphism.GraphMatcher(D,D).isomorphisms_iter())
    P = [p for p in A if all(p[p[x]] == x and p[x][1] != x[1]
                             and not D.has_edge(x,p[x]) for x in D)]
    classes = []
    rest = {tuple(p[x] for x in D): p for p in P}
    while rest:
        p = next(iter(rest.values()))
        orbit = set()
        for a in A:
            ai = {v:k for k,v in a.items()}
            orbit.add(tuple(a[p[ai[x]]] for x in D))
        classes.append(len(orbit))
        for x in orbit:
            del rest[x]
    result = (len(A), len(P), sorted(classes))
    print(n, *result)
    assert result == {1:(240,11,[1,10]), 3:(72,11,[1,1,9])}[n]
