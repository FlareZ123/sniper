#!/usr/bin/env python3
"""Exhaustively compare the proposed six-invariant spectrum to all graphs n<=6.
No external packages; optional max_n argument. Exponential in n.
"""
from itertools import combinations
import sys


def predicted(n):
    out = set()
    for alpha in range(n + 1):
        for k in range(alpha + 1):
            for d in (range(1, k + 1) if k else (0,)):
                a, r = alpha - k, n - 2*k + d
                if r < 2*a:
                    continue
                if a == 0:
                    pairs = [(0, 0)] if r == 0 else []
                elif a == 1:
                    pairs = [(0, r)]
                else:
                    pairs = [(b, c) for b in range(a+1) for c in range(a, r+1)
                             if b+c <= r and (c == a if b == a else b+c >= 2*a)]
                for b, c in pairs:
                    out.add((alpha, k, d, k+b, k+c))
    return out


def spectrum(n):
    edges = list(combinations(range(n), 2))
    full = (1 << n)-1
    count = 0
    all_tuples, connected_tuples = set(), set()
    for bits in range(1 << len(edges)):
        adj = [0]*n
        for i, (u, v) in enumerate(edges):
            if bits >> i & 1:
                adj[u] |= 1 << v
                adj[v] |= 1 << u
        independent = [False]*(1 << n)
        nbr = [0]*(1 << n)
        independent[0] = True
        alpha = d = corona = 0
        core = kernel = 0
        for s in range(1, 1 << n):
            lo = s & -s
            t = s ^ lo
            u = lo.bit_length()-1
            nbr[s] = nbr[t] | adj[u]
            independent[s] = independent[t] and not (adj[u] & t)
            if not independent[s]:
                continue
            size = s.bit_count()
            if size > alpha:
                alpha, core, corona = size, s, s
            elif size == alpha:
                core &= s
                corona |= s
            diff = size - nbr[s].bit_count()
            if diff > d:
                d, kernel = diff, s
            elif diff == d:
                kernel &= s
        key = (alpha, kernel.bit_count(), d, core.bit_count(), corona.bit_count())
        all_tuples.add(key)
        if n:
            seen = 1
            while True:
                more = seen | nbr[seen]
                if more == seen:
                    break
                seen = more
            if seen == full:
                connected_tuples.add(key)
        count += 1
    return count, all_tuples, connected_tuples


if __name__ == '__main__':
    total = 0
    for n in range(int(sys.argv[1]) + 1 if len(sys.argv) > 1 else 7):
        expected = predicted(n)
        expected_conn = {x for x in expected if n and not (n > 1 and x[1] == x[2] > 0)}
        count, actual, actual_conn = spectrum(n)
        assert expected == actual, (n, expected-actual, actual-expected)
        assert expected_conn == actual_conn, (n, expected_conn-actual_conn, actual_conn-expected_conn)
        total += count
        print(f'n={n}: graphs={count}, spectra={len(actual)}, connected spectra={len(actual_conn)}')
    print(f'PASS: {total} labeled graphs; exact spectrum and connected spectrum agree.')
