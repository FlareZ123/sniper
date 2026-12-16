#!/usr/bin/env python3
"""Independent exact private-fort checks for the ZIR Q9.2 review.

This program never computes zero-forcing closure.  It enumerates the defining
fort inequalities and uses private incidence directly.  Finite checks support
the analytic review; they are not an all-order lower-bound proof.
"""
from itertools import combinations
import json


def graph(n, edges):
    adj = [0] * n
    for u, v in edges:
        assert 0 <= u < n and 0 <= v < n and u != v
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    return adj


def fort_family(adj, disabled=0, avoid=0):
    n = len(adj)
    allv = (1 << n) - 1
    result = []
    for f in range(1, allv + 1):
        if f & avoid:
            continue
        outside = allv ^ f
        enabled = outside & ~disabled
        if all((adj[v] & f).bit_count() != 1
               for v in range(n) if enabled >> v & 1):
            result.append(f)
    return result


def private_masks(n, forts, excluded=0):
    out = []
    for s in range(1 << n):
        if s & excluded:
            continue
        private = 0
        for f in forts:
            overlap = f & s
            if overlap and not overlap & (overlap - 1):
                private |= overlap
        if private == s:
            out.append(s)
    return out


def profile(adj, root=0):
    bit = 1 << root
    aa = private_masks(len(adj), fort_family(adj, disabled=bit))
    bb = private_masks(len(adj), fort_family(adj, disabled=bit, avoid=bit),
                       excluded=bit)
    return max(map(int.bit_count, aa)), max(map(int.bit_count, bb))


def rooted_cycle_tail(n, cycle):
    if n == 1:
        return graph(1, [])
    # Cycle at vertices 0..cycle-1, tail from vertex 0 to root n-1.
    edges = [(i, (i + 1) % cycle) for i in range(cycle)]
    last = 0
    for v in range(cycle, n):
        edges.append((last, v))
        last = v
    return graph(n, edges), last


def main():
    # r=0, cycle vertices1..4; a,b,c=5,6,7.
    h = graph(8, [(0,1),(1,2),(2,3),(3,4),(4,0),
                  (0,5),(5,6),(6,7),(7,5)])
    forts = fort_family(h, disabled=1)
    seeds = private_masks(8, forts)
    maximum = max(map(int.bit_count, seeds))
    heavy = sorted(s for s in seeds if s.bit_count() == maximum)
    expected = sorted((1 << 2) | (1 << 3) | (1 << u) | (1 << v)
                      for u, v in combinations([5,6,7], 2))
    assert maximum == 4 and heavy == expected
    # Hitting every fort is equivalent to being zero forcing; check directly
    # that each heavy set meets every nonempty root-disabled fort.
    assert all(all(s & f for f in forts) for s in heavy)
    ordinary = private_masks(8, fort_family(h))
    assert max(map(int.bit_count, ordinary)) == 3

    # The eight fixed residue modules in Agent22's companion, checked using
    # forts instead of his closure recurrence. This is optional scope beyond
    # the complete original's simpler O(1) padding argument.
    rows = [(1,None,1,0),(3,3,2,1),(4,4,2,1),(5,3,3,2),
            (6,3,3,2),(7,5,3,2),(8,3,4,3),(10,3,5,4)]
    profiles = []
    for n, c, want_a, want_b in rows:
        adj, root = (graph(1, []),0) if n == 1 else rooted_cycle_tail(n,c)
        a, b = profile(adj,root)
        assert (a,b) == (want_a,want_b), (n,c,a,b)
        profiles.append(dict(n=n, cycle=c, a=a, b=b, cost=max(a,1+b)))

    # The two affine lower estimates meet at t=n/8, value3n/8.
    # Clear denominators independently for every integer remainder to show
    # the stronger rounded lower bound never loses the claimed ceiling.
    residue_minima = []
    for r in range(8):
        n = 8*8+r
        least = min(max((n+t+2)//3,(2*n-t+4)//5)
                    for t in range(n//2+1))
        assert least >= (3*n+7)//8
        residue_minima.append(least-3*8)

    print(json.dumps({"status":"PASS", "method":"private-fort enumeration",
                      "local_forts":len(forts),"local_maximum":maximum,
                      "local_heavy_masks":heavy,"ordinary_local_maximum":3,
                      "module_profiles":profiles,
                      "rounded_affine_residue_offsets":residue_minima},
                     indent=2))


if __name__ == "__main__":
    main()
