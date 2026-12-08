"""Random mixed-factor lift diagnostic. Requires NetworkX 3.6.1; no proof by testing."""
import random
import networkx as nx

def solve(factors, external):
    owner = {v: i for i, B in enumerate(factors) for v in B}
    tri = {i for i, B in enumerate(factors) if len(B) == 3}
    K = nx.MultiGraph()
    K.add_nodes_from(range(len(factors)))
    for a, b in external:
        K.add_edge(owner[a], owner[b])
    if list(nx.bridges(K)):
        return None
    F = nx.Graph()
    for i in range(len(factors)):
        F.add_nodes_from([("s", i, 0), ("s", i, 1)])
    edges = [(owner[a], owner[b]) for a, b in external] + [(i, i) for i in sorted(tri)]
    for e, (i, j) in enumerate(edges):
        p, q = ("p", e, 0), ("p", e, 1)
        F.add_edge(p, q, weight=0)
        for k, w in [(0, i), (1, j)]:
            for a in range(2):
                F.add_edge(("p", e, k), ("s", w, a), weight=int(e < len(external) and w in tri))
    M = nx.max_weight_matching(F, maxcardinality=True)
    assert 2 * len(M) == len(F)
    paired = {x: y for a, b in M for x, y in [(a, b), (b, a)]}
    S = set()
    incident = {v: e for e, (a, b) in enumerate(external) for v in (a, b)}
    for e, (a, b) in enumerate(external):
        if paired["p", e, 0] != ("p", e, 1):
            S.update((a, b))
    bad = {}
    for i, B in enumerate(factors):
        chosen = [j for j, v in enumerate(B) if v in S]
        if len(B) == 3:
            assert len(chosen) in (0, 2)
        else:
            assert len(chosen) == 2
            if (chosen[1] - chosen[0]) % 2 == 0:
                bad[i] = {incident[v]: v for v in B if v not in S}
    match = {}
    def augment(i, seen):
        for e, v in bad[i].items():
            if e in seen:
                continue
            seen.add(e)
            if e not in match or augment(match[e], seen):
                match[e] = i
                return True
        return False
    for i in bad:
        assert augment(i, set())
    for e, i in match.items():
        S.add(bad[i][e])
    G = nx.Graph()
    for B in factors:
        nx.add_cycle(G, B)
    G.add_edges_from(external)
    assert all(d == 3 for _, d in G.degree())
    assert all(d == 2 for _, d in G.subgraph(S).degree())
    assert 2 * len(S) >= len(G)
    return len(S), len(bad)

def main():
    rng = random.Random(621208)
    trials = loops = mixed = bad_count = 0
    sizes = []
    for k in range(240):
        t = 2 * rng.randrange(0, 8)
        s = rng.randrange(1, 13)
        B = []
        p = 0
        for l in [3] * t + [4] * s:
            B.append(list(range(p, p + l)))
            p += l
        forbidden = {frozenset((C[i], C[(i+1) % len(C)])) for C in B for i in range(len(C))}
        for attempt in range(1000):
            P = list(range(p))
            rng.shuffle(P)
            E = list(zip(P[::2], P[1::2]))
            if any(frozenset(e) in forbidden for e in E):
                continue
            r = solve(B, E)
            if r is not None:
                trials += 1
                mixed += int(t > 0)
                loops += sum(any(a in C and b in C for C in B) for a, b in E)
                bad_count += r[1]
                sizes.append(p)
                break
        else:
            raise RuntimeError("No accepted configuration in 1000 attempts")
    assert trials == 240
    print("trials, mixed, loops, bad squares, max order:", trials, mixed, loops, bad_count, max(sizes))

if __name__ == "__main__":
    main()
