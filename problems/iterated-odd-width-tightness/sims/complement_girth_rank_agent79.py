#!/usr/bin/env python3
"""Finite diagnostics for the complement-girth iterated rank theorem.
Requires Python 3 and NetworkX (graph atlas); no finite premise in proof.
Ranks are computed from elimination/introduction orders on induced subgraphs,
not from the claimed saturation recurrence.
"""
from functools import lru_cache
from collections import Counter
import networkx as nx


def vertices(S):
    while S:
        v = (S & -S).bit_length() - 1
        S &= S - 1
        yield v


def parameters(G, path=False):
    n = len(G)
    A = [sum(1 << j for j in G[i]) for i in range(n)]
    @lru_cache(None)
    def bags(S, rem):
        """All next bags; fill edges depend only on previously removed set."""
        E = S ^ rem
        if path:
            boundary = sum(1 << v for v in vertices(E) if A[v] & rem)
            return [(v, boundary | (1 << v)) for v in vertices(rem)]
        out = []
        for v in vertices(rem):
            N = A[v] & rem
            front = A[v] & E
            seen = front
            while front:
                u = (front & -front).bit_length() - 1
                front &= front - 1
                N |= A[u] & rem
                more = A[u] & E & ~seen
                seen |= more
                front |= more
            out.append((v, N | (1 << v)))
        return out
    @lru_cache(None)
    def R(S):
        if all((A[v] & S).bit_count() == S.bit_count() - 1 for v in vertices(S)):
            return 0
        for k in range(S.bit_count() // 2):
            @lru_cache(None)
            def rec(rem):
                return not rem or any(B != S and R(B) <= k and rec(rem ^ (1 << v))
                                      for v, B in bags(S, rem))
            if rec(S):
                return k + 1
        return S.bit_count() // 2
    S = (1 << n) - 1
    @lru_cache(None)
    def width(rem):
        if not rem:
            return -1
        return min(max(B.bit_count() - 1, width(rem ^ (1 << v)))
                   for v, B in bags(S, rem))
    return R(S), width(S)


def saturation(H):
    E = tuple(H.edges())
    @lru_cache(None)
    def rec(S):
        choices = [(u, v) for u, v in E if S >> u & 1 and S >> v & 1]
        return 0 if not choices else 1 + min(rec(S ^ (1 << u) ^ (1 << v)) for u, v in choices)
    return rec((1 << len(H)) - 1)


def girth_at_least_five(H):
    # Two distinct common neighbors give a 4-cycle, and adjacent vertices
    # with a common neighbor give a triangle (not just induced-cycle tests).
    for u in H:
        for v in H:
            if u >= v:
                continue
            c = len(set(H[u]) & set(H[v]))
            if c >= 2 or (c and H.has_edge(u, v)):
                return False
    return True


def has_P4(H):
    return any(len({a,b,c,d}) == 4 for b,c in H.edges()
               for a in H[b] if a != c for d in H[c] if d != b)


def main():
    counts = Counter(); near = Counter()
    for H in nx.graph_atlas_g():
        n = len(H)
        if n == 0:
            continue
        G = nx.complement(H)
        if girth_at_least_five(H):
            s = saturation(H)
            w = n-1 if H.number_of_edges() == 0 else n-3 if has_P4(H) else n-2
            assert parameters(G) == (s,w)
            assert parameters(G,True) == (s,w)
            counts[n] += 1
        if n % 2 and n >= 3:
            # Exact odd-order extremal classification: induced matching of
            # size k, or C5 plus matching, or C7 plus matching (in H).
            k = n//2
            def perfect_matching_subgraph(F):
                return all(d==1 for _,d in F.degree())
            has_G = any(perfect_matching_subgraph(H.subgraph(set(H)-{v})) for v in H)
            # C5/C7 are self-complement and complement of W3 respectively.
            cc = [H.subgraph(C) for C in nx.connected_components(H)]
            has_H = (k>=2 and sorted(len(C) for C in cc)==[2]*(k-2)+[5]
                     and all((len(C)==2 or all(d==2 for _,d in C.degree())) for C in cc))
            has_W = (k>=3 and sorted(len(C) for C in cc)==[2]*(k-3)+[7]
                     and all((len(C)==2 or all(d==2 for _,d in C.degree())) for C in cc))
            target = has_G or has_H or has_W
            assert (parameters(G)[0] == k) == target
            assert (parameters(G,True)[0] == k) == target
            if target: near[n]+=1
    print('girth>=5 atlas counts:', sorted(counts.items()), 'total',sum(counts.values()))
    print('odd-order extremizers:', sorted(near.items()))
    print('PASS: independent exact rank/width orders, saturation, odd extremal classification')

if __name__ == '__main__':
    main()
