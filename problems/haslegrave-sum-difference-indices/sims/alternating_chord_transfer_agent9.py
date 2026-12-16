#!/usr/bin/env python3
"""Exact diagnostics for alternating-chord transfer bound (Agent 9).

No numerical eigenvalues. The proof in alternating-chord-entropy-agent9.md
is analytic; this script checks degrees, integer squared walk bounds, and
host-backbone formulas on small finite instances.
"""
from collections import Counter
from itertools import combinations


def transfers(P):
    t = len(P)
    palette = set(P)
    S = [(a, b) for a in P for b in P if a != b]
    pos = {p: i for i, p in enumerate(S)}
    adj = [[[] for _ in S] for _ in range(2)]
    for i, (a, b) in enumerate(S):
        for c in P:
            if c != b:
                adj[int(a - b + c in palette)][i].append(pos[b, c])
    for mode in range(2):
        indeg = Counter(j for row in adj[mode] for j in row)
        for i, (a, b) in enumerate(S):
            closure = sum(c + a - b in palette for c in P) - 1
            expected = closure if mode else t - 1 - closure
            assert indeg[i] == len(adj[mode][i]) == expected
    return S, adj


def check_palette(P, steps=14):
    t = len(P)
    S, adj = transfers(P)
    cap = max(len(adj[0][i]) * len(adj[1][i]) for i in range(len(S)))
    assert cap <= (t - 1)**2 // 4
    endpoints = [sum(map(len, a)) for a in adj]
    total = 0
    for start in range(2):
        counts = [1] * len(S)
        for k in range(1, steps + 1):
            mode = (start + k - 1) % 2
            new = [0] * len(S)
            for i, row in enumerate(adj[mode]):
                for j in row:
                    new[j] += counts[i]
            counts = new
            words = sum(counts)
            # Exact square of the norm inequality, including zero degrees.
            assert words**2 <= endpoints[start] * endpoints[mode] * cap**(k - 1)
            total += 1
    return total


def check_host(s, N):
    assert 3 <= s <= N
    path = [(b, i) for i in range(N) for b in range(2)]
    host = {((0, i), (1, j)) for i in range(N) for j in range(N)
            if 0 <= i - j < s}
    def oriented(a, b):
        return (a, b) if a[0] == 0 else (b, a)
    spine = {oriented(a, b) for a, b in zip(path, path[1:])}
    forced_chords = set()
    for k in range(len(path) - 3):
        pair = oriented(path[k], path[k + 3])
        assert (pair in host) == (k % 2 == 1)
        if pair in host:
            forced_chords.add(pair)
    star = {e for e in host if e[0] == (0, s - 1)}
    assert len(host) == s*N - s*(s-1)//2
    assert len(spine) == 2*N - 1 and spine <= host
    assert len(forced_chords) == N - 2
    assert not spine & forced_chords
    assert len(star) == s
    forced = spine | forced_chords | star
    assert len(host - forced) >= (s - 3)*N - s*(s-1)//2 - s + 3


if __name__ == '__main__':
    palettes = checks = 0
    for t in range(3, 9):
        for tail in combinations(range(1, 12), t-1):
            checks += check_palette((0,)+tail)
            palettes += 1
    hosts = 0
    for s in range(3, 15):
        for N in range(s, s+10):
            check_host(s, N)
            hosts += 1
    print(f'PASS: {palettes} palettes, {checks} exact alternating-walk inequalities, {hosts} host checks')
