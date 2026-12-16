#!/usr/bin/env python3
"""Exact test of the rooted edge-open packing formula (requires networkx)."""
import argparse
import itertools
from functools import lru_cache
import networkx as nx


def neighbors(G):
    n = len(G)
    assert set(G) == set(range(n))
    return tuple(sum(1 << v for v in G[u]) for u in range(n))


def bits(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length() - 1
        mask ^= b


@lru_cache(None)
def independent_sets(N):
    ans = [0]
    for i, adj in enumerate(N):
        ans.extend(x | (1 << i) for x in list(ans) if not (x & adj))
    return tuple(ans)


def alpha(N, mask):
    return max(x.bit_count() for x in independent_sets(N) if x & ~mask == 0)


def packings(N, mask=None):
    """Independent exact enumeration of endpoint sets inducing star forests.

    Isolates are allowed (they contribute no edges). Enumerate vertex subsets
    recursively, pruning whenever an edge joins two vertices of degree >= 2.
    """
    if mask is None:
        mask = (1 << len(N)) - 1
    # (selected, vertices of induced degree >= 1, degree >= 2, edge count)
    def visit(rest, S, D1, D2, e):
        if rest == 0:
            yield S, e, D1, D2
            return
        b = rest & -rest
        v = b.bit_length() - 1
        rest ^= b
        yield from visit(rest, S, D1, D2, e)
        X = N[v] & S
        d = X.bit_count()
        if d == 0:
            yield from visit(rest, S | b, D1, D2, e)
        elif d == 1:
            # The neighbor of v becomes degree >=2 iff it already had a
            # neighbor. It must not be adjacent to another degree>=2 vertex.
            u = X.bit_length() - 1
            if X & D1 and N[u] & D2:
                return
            yield from visit(rest, S | b, D1 | X | b,
                             D2 | (X & D1), e + 1)
        elif not X & D1:
            # v has degree >=2, so every neighbor must have been isolated.
            yield from visit(rest, S | b, D1 | X | b, D2 | b, e + d)
    return visit(mask, 0, 0, 0, 0)


@lru_cache(None)
def rho(N, mask=None):
    return max(e for _, e, _, _ in packings(N, mask))


def root_parameters(N, v):
    whole = (1 << len(N)) - 1
    b = 1 << v
    R = rho(N)
    A = rho(N, whole ^ b)
    D = rho(N, whole & ~(b | N[v]))
    # Formula for C using subsets of root-neighborhood.
    C = 0
    for T in independent_sets(N):
        if T & ~N[v]:
            continue
        forbidden = b | N[v]
        for t in bits(T):
            forbidden |= N[t]
        C = max(C, T.bit_count() + rho(N, whole & ~forbidden))
    # Independently check the orientation condition on every endpoint set.
    C2 = max(e for S, e, D1, D2 in packings(N)
             if S & b and not N[v] & D2)
    assert C == C2, (N, v, C, C2)
    return A, D, C, R


@lru_cache(None)
def F(N, s):
    inds = independent_sets(N)
    best = 0
    for I in inds:
        P = sum(1 << v for v in range(len(N))
                if (N[v] & I).bit_count() == 1)
        best = max(best, s * I.bit_count() + alpha(N, P))
    return best


def predicted(NG, params):
    A, D, C, R = params
    s = R - A
    n = len(NG)
    if D != A or C != R:
        return n * A + s * alpha(NG, (1 << n) - 1)
    return n * A + F(NG, s)


def product(NG, NH, root):
    m = len(NH)
    return tuple((NH[h] << (g*m)) |
                 (sum(1 << (j*m+root) for j in bits(NG[g])) if h == root else 0)
                 for g in range(len(NG)) for h in range(m))


def exact_direct(N):
    """Direct check (all subsets), for small graphs independent of DFS."""
    ans = 0
    for S in range(1 << len(N)):
        D = [((a & S).bit_count() if S >> i & 1 else 0) for i,a in enumerate(N)]
        big = sum(1 << i for i,d in enumerate(D) if d >= 2)
        if not any(N[i] & big for i in bits(big)):
            ans = max(ans, sum(D)//2)
    return ans


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--host', type=int, default=4)
    parser.add_argument('--fiber', type=int, default=4)
    args = parser.parse_args()
    atlas = [neighbors(G) for G in nx.graph_atlas_g()
             if 0 < len(G) <= max(args.host, args.fiber, 7)]
    hosts = [N for N in atlas if len(N) <= args.host]
    fibers = [N for N in atlas if len(N) <= args.fiber]
    # Validate direct induced-star forest enumerator, and both F reductions,
    # on every graph of order at most 7 in the atlas.
    for N in atlas:
        if len(N) > 7:
            continue
        assert rho(N) == exact_direct(N)
        assert F(N, 0) == rho(N)
        assert F(N, 1) == max(S.bit_count() for S,_,_,_ in packings(N))
        for s in (2, 3, 5):
            best = 0
            for S, e, D1, D2 in packings(N):
                if D2:
                    continue
                best = max(best, s*(S.bit_count()-e)+e)
            assert F(N, s) == best
    count = 0
    regimes = {}
    for NH in fibers:
        for v in range(len(NH)):
            params = root_parameters(NH, v)
            A,D,C,R = params
            regime = ('full',R-A) if D==A and C==R else ('reduced',R-A)
            for NG in hosts:
                want = predicted(NG, params)
                got = rho(product(NG, NH, v))
                assert want == got, (NG,NH,v,params,want,got)
                count += 1
                regimes[regime] = regimes.get(regime,0)+1
            rho.cache_clear()
    print(f'{count} exact rooted products, {len(hosts)} hosts, {len(fibers)} fiber graphs; all passed')
    print('regimes:',sorted(regimes.items()))


if __name__ == '__main__':
    main()
