"""Literal graph checks for Agent 62's matching-star palette. Requires networkx."""
from collections import Counter
from itertools import permutations
from math import gcd
import random
import networkx as nx


def edge(u, v):
    return frozenset((u, v))


def match_edges(M):
    return {edge(u, v) for u, v in M}


def match_cover(M):
    return set().union(*M) if M else set()


def choose_red(H, part, M, rng):
    R = set()
    for c in H:
        if part[c] == 2:
            opts = [b for b in H[c] if part[b] == 1 and edge(b, c) not in M]
            if opts:
                R.add(edge(c, rng.choice(opts)))
    return R


def bad_direct(H, part, M, R, lengths):
    covered = match_cover(M)
    h = Counter(v for e in R for v in e)
    return {v for v in H if lengths[v] == 1 and v not in covered and
            ((part[v] == 0 and H.degree(v) != 1) or
             (part[v] == 1 and gcd(H.degree(v), h[v]) != 1) or
             (part[v] == 2 and not any(part[w] == 1 for w in H[v]) and H.degree(v) != 1))}


def literal(H, part, M, R, lengths):
    C = {edge(u, v): 2 if edge(u, v) in M else 1 if edge(u, v) in R else 0
         for u, v in H.edges}
    core = {v: Counter(C[edge(v, w)] for w in H[v]) for v in H}
    E = [(('h', u), ('h', v), col) for e, col in C.items() for u, v in [tuple(e)]]
    for v in H:
        g, r = core[v][2], core[v][1]
        if part[v] == 0:
            first = 0 if g else 2
        elif part[v] == 1:
            first = 2 if g else 0
        else:
            hasB = any(part[w] == 1 for w in H[v])
            first = 1 if not hasB else 2 if not g else 0 if r else 1
        cols = [first]
        if lengths[v] >= 2:
            cols.append(0 if g else 2)
        while len(cols) < lengths[v]:
            cols.append((cols[-2] + 1) % 3)
        last = ('h', v)
        for i, col in enumerate(cols):
            nxt = ('arm', v, i)
            E.append((last, nxt, col))
            last = nxt
    P = {}
    for u, v, col in E:
        P.setdefault(u, Counter())[col] += 1
        P.setdefault(v, Counter())[col] += 1
    bad = set()
    for u, v, _ in E:
        ds = [abs(P[u][i] - P[v][i]) for i in range(3)]
        if gcd(*ds) != 1:
            assert u[0] == 'h' and v[0] == 'arm' and v[2] == 0 and lengths[u[1]] == 1, (u, v, ds)
            bad.add(u[1])
        elif u[0] == v[0] == 'h' or not (u[0] == 'h' and lengths[u[1]] == 1):
            assert 1 in ds, (u, v, ds)
    assert bad == bad_direct(H, part, M, R, lengths), (bad, bad_direct(H, part, M, R, lengths))
    return len(E), bad


def weighted_required_matching(H, S, cost):
    K = H.copy()
    for u, v in K.edges:
        K[u][v]['w'] = sum(cost[x] for x in (u, v) if x in S)
    return match_edges(nx.max_weight_matching(K, weight='w'))


def all_matchings(H):
    V = set(H)
    def go(V):
        if not V:
            yield set()
            return
        v = min(V)
        yield from go(V - {v})
        for w in H[v]:
            if w in V:
                for M in go(V - {v, w}):
                    yield M | {edge(v, w)}
    return go(V)


def strict_family(n):
    A = [('a', i) for i in range(n)]
    B = [('b', i) for i in range(n)]
    C = [('c', i, j, k) for i in range(n) for j in range(n) for k in range(2)]
    c0 = ('c0',)
    H = nx.Graph()
    H.add_nodes_from(A+B+C+[c0])
    H.add_edges_from((A[0], b) for b in B)
    H.add_edges_from((a, B[0]) for a in A)
    H.add_edges_from((c0, v) for v in A+B)
    for c in C:
        _, i, j, _ = c
        H.add_edge(c, A[i]); H.add_edge(c, B[j])
    part = {v: p for p, vs in enumerate((A, B, C+[c0])) for v in vs}
    M = {edge(A[i], ('c', i, i, 0)) for i in range(n)} | {edge(B[i], ('c', i, i, 1)) for i in range(n)}
    # Old star condition: no permutation admits a matching covering complement of star
    # while avoiding its unique edge to the chosen partner.
    for star, partner, other in permutations(range(3)):
        K = H.copy()
        for v in H:
            if part[v] == star:
                opts = [w for w in H[v] if part[w] == partner]
                assert opts
                if len(opts) == 1:
                    K.remove_edge(v, opts[0])
        S = {v for v in H if part[v] != star}
        T = weighted_required_matching(K, S, dict.fromkeys(H, 1))
        assert not S <= match_cover(T)
    return H, part, M


def main():
    rng = random.Random(621208)
    cases = feasible = edges = 0
    for _ in range(6000):
        n = rng.randrange(1, 21)
        part = {v: rng.randrange(3) for v in range(n)}
        H = nx.Graph(); H.add_nodes_from(part)
        p = rng.random()
        H.add_edges_from((u, v) for u in H for v in H if u < v and part[u] != part[v] and rng.random() < p)
        K = H.copy()
        for u, v in K.edges:
            K[u][v]['w'] = rng.randrange(-3, 5)
        M = match_edges(nx.max_weight_matching(K, weight='w'))
        R = choose_red(H, part, M, rng)
        lengths = {v: rng.randrange(1, 6) for v in H}
        count, bad = literal(H, part, M, R, lengths)
        cases += 1; edges += count; feasible += not bad
        for v in bad:
            lengths[v] = 2
        count, bad = literal(H, part, M, R, lengths)
        assert not bad
        edges += count
    opt = 0
    for _ in range(1000):
        n = rng.randrange(1, 10)
        part = {v: rng.randrange(3) for v in range(n)}
        H = nx.Graph(); H.add_nodes_from(part)
        H.add_edges_from((u, v) for u in H for v in H if u < v and part[u] != part[v] and rng.random() < .5)
        # Unique B neighbor (or none) per C: exact matching resource.
        for c in H:
            if part[c] == 2:
                opts = [b for b in H[c] if part[b] == 1]
                for b in opts[1:]: H.remove_edge(c,b)
        lengths = {v: rng.randrange(1, 4) for v in H}
        cost = {v: rng.randrange(1, 10) for v in H}
        S = {v for v in H if lengths[v] == 1 and
             ((part[v] == 0 and H.degree(v) != 1) or
              (part[v] == 1 and gcd(H.degree(v), sum(part[w] == 2 for w in H[v])) != 1) or
              (part[v] == 2 and not any(part[w] == 1 for w in H[v]) and H.degree(v) != 1))}
        def loss(M):
            return sum(cost[v] for v in S-match_cover(M))
        M = weighted_required_matching(H, S, cost)
        assert loss(M) == min(loss(T) for T in all_matchings(H))
        R = choose_red(H, part, M, rng)
        assert bad_direct(H, part, M, R, lengths) == S-match_cover(M)
        for v in S-match_cover(M): lengths[v] = 2
        count, bad = literal(H, part, M, R, lengths)
        assert not bad
        edges += count; opt += 1
    strict = 0
    for n in range(4, 17):
        H, part, M = strict_family(n)
        R = choose_red(H, part, M, rng)
        count, bad = literal(H, part, M, R, dict.fromkeys(H, 1))
        assert not bad
        edges += count; strict += 1
    print(f'PASS {cases} random support cases ({feasible} initially feasible), {opt} exact weighted matching optima, {strict} strict-family instances, {edges} literal edge comparisons')

if __name__ == '__main__':
    main()
