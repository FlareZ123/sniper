"""Exact diagnostics for the high-girth marked-deficit exchange theorem.
Python 3 + networkx. Not a premise of the analytic proof."""
import itertools
import random
import networkx as nx

SEED = 1201163

def check(g):
    g = nx.convert_node_labels_to_integers(g)
    n = len(g)
    mask = [(1 << v) | sum(1 << w for w in g[v]) for v in g]
    feasible = []
    for k in range(n, -1, -1):
        for choice in itertools.combinations(range(n), k):
            t = sum(1 << v for v in choice)
            if all((t & row).bit_count() <= 2 for row in mask):
                feasible.append(set(choice))
        if feasible:
            break
    beta = 0
    unions = [0] * (1 << n)
    for c in range(1, 1 << n):
        low = c & -c
        unions[c] = unions[c ^ low] | mask[low.bit_length()-1]
        beta = max(beta, unions[c].bit_count() - 3*c.bit_count())
    deficit = 2*(n-k)-g.number_of_edges()
    assert deficit <= beta
    for t in feasible:
        r = set(g)-t
        r0, r1, r2 = ({v for v in r if len(set(g[v]) & t)==i} for i in range(3))
        d0 = {v for v in r0 if len(set(g[v]) & r2)==1}
        u1 = {v for v in r1 if not (set(g[v]) & r2)}
        assert all(set(g[v]) & r2 for v in r0)
        c0 = {next(iter(set(g[v]) & r2)) for v in d0}
        witnesses = [set(g[v]) & t for v in c0]
        used = {}
        for v in u1:
            u = next(iter(set(g[v]) & t))
            mates = set(g[u]) & t
            assert len(mates)==1
            pair = frozenset({u, *mates})
            assert pair not in used or used[pair]==u
            used[pair] = u
        witness_sets = witnesses+list(used)
        assert sum(map(len,witness_sets))==len(set().union(*witness_sets))
        centers = c0 | set(used.values())
        union = set().union(*({v}|set(g[v]) for v in centers))
        assert len(union)-3*len(centers) >= len(d0)+len(u1)-len(used)
        assert deficit <= len(d0)+len(u1)-g.subgraph(t).number_of_edges()
    return len(feasible), deficit == beta, bool(d0 or u1)

def high_girth_random(n, rng):
    g=nx.empty_graph(n)
    pairs=list(itertools.combinations(range(n),2)); rng.shuffle(pairs)
    target=rng.randrange(0, 2*n+1)
    for u,v in pairs:
        if g.number_of_edges()>=target: break
        if not nx.has_path(g,u,v) or nx.shortest_path_length(g,u,v)>=6:
            g.add_edge(u,v)
    return g

def main():
    rng=random.Random(SEED)
    gs=[g for g in nx.graph_atlas_g() if len(g) and all(len(c)>=7 for c in nx.minimum_cycle_basis(g))]
    gs += [nx.star_graph(n) for n in range(1,16)]
    gs += [nx.cycle_graph(n) for n in range(7,17)]
    gs += [high_girth_random(rng.randint(7,15),rng) for _ in range(1200)]
    counts=[check(g) for g in gs]
    print(f'PASS graphs={len(gs)} maximum_sets={sum(c[0] for c in counts)} equality={sum(c[1] for c in counts)} nonempty_certificate_last_max={sum(c[2] for c in counts)} seed={SEED}')
if __name__=='__main__': main()
