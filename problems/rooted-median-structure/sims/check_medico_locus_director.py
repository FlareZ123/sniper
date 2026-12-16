"""Exact diagnostics for unrestricted medico closure and the three-gate formula.
Requires networkx. The analytic manuscript, not finite tests, proves the theorem.
"""
from itertools import combinations
import random
import networkx as nx


def check(g):
    g = nx.convert_node_labels_to_integers(g)
    n = len(g)
    d = dict(nx.all_pairs_shortest_path_length(g))
    med = {}
    for a in range(n):
        for b in range(a, n):
            for c in range(b, n):
                med[a, b, c] = tuple(z for z in range(n)
                    if d[a][z] + d[z][b] == d[a][b]
                    and d[a][z] + d[z][c] == d[a][c]
                    and d[b][z] + d[z][c] == d[b][c])
    def M(a, b, c):
        return med[tuple(sorted((a, b, c))) ]
    roots = [r for r in range(n) if all(len(M(r,x,y)) == 1
                for x,y in combinations(range(n),2))]
    checks = 0
    for a,b,c in combinations(roots,3):
        m, = M(a,b,c)
        assert m in roots, (g.edges(),roots,a,b,c,m)
        for x,y in combinations(range(n),2):
            ga, = M(a,x,y)
            gb, = M(b,x,y)
            gc, = M(c,x,y)
            target, = M(m,x,y)
            assert M(ga,gb,gc) == (target,), (g.edges(),a,b,c,x,y)
            checks += 1
    return bool(roots), bool(roots and any(len(M(a,b,c))!=1
                for a,b,c in combinations(range(n),3))), checks


def main():
    rng = random.Random(6108)
    cases = [g for g in nx.graph_atlas_g() if len(g) and nx.is_connected(g)
             and nx.is_bipartite(g)]
    # K2,t products exercise large non-partial-cube modular examples.
    cases += [nx.cartesian_product(nx.complete_bipartite_graph(2,t), nx.path_graph(k))
              for t in range(3,7) for k in range(2,5)]
    for _ in range(2000):
        n = rng.randrange(7,15)
        a = rng.randrange(2,n-1)
        g = nx.bipartite.random_graph(a,n-a,rng.random(),seed=rng.randrange(2**32))
        if nx.is_connected(g):
            cases.append(g)
    totals = [0,0,0]
    for g in cases:
        for i,k in enumerate(check(g)):
            totals[i] += k
    print(f'PASS graphs={len(cases)} rooted={totals[0]} nonmedian-rooted={totals[1]} three-gate-identities={totals[2]}')

if __name__ == '__main__':
    main()
