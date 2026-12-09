"""Exact and random checks of the edge-wing deficiency extension rule."""
from itertools import combinations
from functools import lru_cache
from random import Random
from psd_edge_wings_agent3 import adjacency, wings, components, vertices, masks, closure, literal_forts, fort_ir


def deficiency_extension(n, edges, seed):
    """Returns a witness vertex, or None if no active component is deficient."""
    active = []
    for i, e in enumerate(edges):
        if seed & (7 << (n + 3*i)):
            active.append(e)
    h = adjacency(n, active)
    for k in components(h, (1 << n) - 1):
        count = (seed & k).bit_count()
        for i, (u, v) in enumerate(edges):
            if k & (1 << u):
                count += (seed & (7 << (n + 3*i))).bit_count()
        if count >= k.bit_count():
            continue
        for i, (u, v) in enumerate(edges):
            if seed & (7 << (n + 3*i)):
                continue
            if k & (1 << u):
                return n + 3*i + 1
            if k & (1 << v):
                return n + 3*i + 2
        return next(vertices(k))
    return None


def check(n, edges, candidates, literal=False):
    g = wings(n, edges)
    @lru_cache(None)
    def cl(s):
        return closure(g, s)
    def irr(s):
        return all(not cl(s ^ (1 << u)) & (1 << u) for u in vertices(s))
    forts = literal_forts(g) if literal else None
    extensions = 0
    for s in candidates:
        x = deficiency_extension(n, edges, s)
        if s.bit_count() < n:
            assert x is not None, (n, edges, s)
        if x is None or not irr(s):
            continue
        assert not s & (1 << x)
        assert irr(s | (1 << x)), (n, edges, s, x)
        if literal:
            assert fort_ir(forts, s)
            assert fort_ir(forts, s | (1 << x))
        extensions += 1
    return extensions


def replay():
    cores = exact = random_checks = literal = 0
    for n in range(1, 5):
        poss = list(combinations(range(n), 2))
        for m in range(len(poss)+1):
            for edges in combinations(poss, m):
                order = n+3*m
                use_literal = order <= 13
                end = min(order+1, n+2 if use_literal else n)
                count = check(n, edges, (s for k in range(end) for s in masks(order,k)), use_literal)
                exact += count
                if use_literal:
                    literal += count
                cores += 1
    rng = Random(168903)
    for trial in range(250):
        n = rng.randrange(5, 13)
        prob = rng.uniform(.12,.78)
        edges = [(u,v) for u,v in combinations(range(n),2) if rng.random()<prob]
        order = n+3*len(edges)
        candidates = [sum(1 << x for x in rng.sample(range(order), rng.randrange(min(order,n+2)+1)))
                      for _ in range(200)]
        random_checks += check(n, edges, candidates)
    print('PASS:', cores, 'exhaustive small cores;', exact, 'deficiency extensions;', literal,
          'literal-fort extensions;', random_checks, 'random deficiency extensions')


if __name__ == '__main__':
    replay()
