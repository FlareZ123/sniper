"""Exact small-graph checks for the reachability identity and bounds."""
from fractions import Fraction
from itertools import permutations, combinations
from functools import lru_cache
import networkx as nx

def polyjet(G):
    n = len(G)
    adj = [sum(1 << v for v in G[u]) for u in range(n)]
    independent = [True] * (1 << n)
    for mask in range(1, 1 << n):
        bit = mask & -mask
        u = bit.bit_length() - 1
        rest = mask ^ bit
        independent[mask] = independent[rest] and not (adj[u] & rest)
    @lru_cache(None)
    def stablepart(mask):
        if not mask:
            return [1]
        bit = mask & -mask
        ret = [0] * (mask.bit_count() + 1)
        z = mask
        while z:
            if z & bit and independent[z]:
                for j, a in enumerate(stablepart(mask ^ z)):
                    ret[j + 1] += a
            z = (z - 1) & mask
        return ret
    from math import factorial
    p = d = 0
    for k, s in enumerate(stablepart((1 << n) - 1)):
        a = (-1)**(n-k) * s * factorial(k)
        p += a
        d += a * sum((Fraction(1, j) for j in range(1, k+1)), Fraction())
    return p, d

def orientations(G):
    n = len(G)
    edges = list(G.edges())
    seen = set()
    for perm in permutations(range(n)):
        pos = [0] * n
        for i,v in enumerate(perm):
            pos[v] = i
        code = sum((pos[u] < pos[v]) << i for i,(u,v) in enumerate(edges))
        if code in seen:
            continue
        seen.add(code)
        pred = [1 << i for i in range(n)]
        for v in perm:
            for u in G[v]:
                if pos[u] < pos[v]:
                    pred[v] |= pred[u]
        yield sorted(x.bit_count() for x in pred)

def no_anticomplete(G,r):
    for A in combinations(G,r):
        excluded = set(A)
        for a in A:
            excluded.update(G[a])
        if len(G)-len(excluded) >= r:
            return False
    return True

def run():
    count = nor = gap_checks = 0
    for G in nx.graph_atlas_g():
        n = len(G)
        if not 1 <= n <= 6:
            continue
        D = n-1-min(dict(G.degree()).values())
        ors = list(orientations(G)); nor += len(ors)
        val, derivative = polyjet(G)
        assert val == len(ors)
        mu = derivative / val
        H = sum((Fraction(1,j) for j in range(1,n+1)), Fraction())
        reach = sum((sum((Fraction(1,j) for j in a), Fraction()) for a in ors), Fraction())/val
        assert mu == reach >= H
        for r in range(2,n+1):
            if not no_anticomplete(G,r):
                continue
            R = r*r+r-2
            for a in ors:
                for i,j in enumerate(a,1):
                    assert j >= i-R
            for K in range(1,n-D):
                exact = H + Fraction(R,K+1)
                ratio = Fraction(1)
                for k in range(1,K+1):
                    ratio *= Fraction(n-k+1,n-D-k+1)
                    exact += (ratio-1)/k
                assert mu <= exact
                gap_checks += 1
            break
        count += 1
    print(f'{count} atlas graphs, {nor} acyclic orientations; {gap_checks} exact additive bounds: PASS')

if __name__ == '__main__':
    run()
