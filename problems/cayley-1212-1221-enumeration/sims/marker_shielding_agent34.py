#!/usr/bin/env python3
"""Literal ordered-triple diagnostic for saturated 1221 event words.

Enumerates every order of f_a,m_a,l_a preserving f_a<m_a<l_a,
with the maximum's two endpoints fixed outside. Parent labels are
computed from endpoints, not inferred from the shielding test.
"""
from collections import Counter
from math import factorial
import sys


def diagrams(n):
    pos = [[-1, -1, -1] for _ in range(n)]
    used = [0] * n
    def visit(i):
        if i == 3*n:
            yield pos
            return
        for a in range(n):
            c = used[a]
            if c < 3:
                pos[a][c] = i+1
                used[a] += 1
                yield from visit(i+1)
                used[a] -= 1
    yield from visit(0)


def check(pos):
    n = len(pos)
    allpos = pos + [[0, -1, 3*n+1]]
    # Strict containment is label-increasing, and p(a) is its minimum.
    parent = []
    for a, (f, m, l) in enumerate(pos):
        containers = [b for b, (g, _, h) in enumerate(allpos)
                      if g < f < l < h]
        if min(containers) < a:
            return False, False
        parent.append(min(containers))
    def descendant(a, b):
        while a < b:
            a = parent[a]
        return a == b
    shield = all(not (f < m < l) or descendant(a, b)
                 for b, (_, m, _) in enumerate(pos)
                 for a, (f, _, l) in enumerate(allpos[:parent[b]]))
    word = [n] + [-1]*(3*n) + [n]
    for a, (f, m, l) in enumerate(pos):
        word[f] = word[l] = a
        word[m] = parent[a]
    literal = True
    for a, (f, _, l) in enumerate(pos):
        if any(c > 1 for b, c in Counter(word[f+1:l]).items() if b > a):
            literal = False
            break
    assert shield == literal, (pos, parent, word)
    if shield:
        for b, (_, m, _) in enumerate(pos):
            witnesses = [a for a, (f, _, l) in enumerate(pos)
                         if a < parent[b] and f < m < l]
            assert max(witnesses, key=lambda a: pos[a][2]) == b
        for a, (f, m, l) in enumerate(pos):
            for b in range(a+1, n):
                g, h, j = pos[b]
                assert f > g or l < h
                assert l < j or f > h
    pair = all((f > g or l < h) and (l < j or f > h)
               for a, (f, _, l) in enumerate(pos)
               for g, h, j in pos[a+1:])
    return shield, pair


def main(max_k):
    expected = [1, 1, 8, 152, 4984]
    for k in range(1, max_k+1):
        n = k-1
        valid = pair_only = total = 0
        for pos in diagrams(n):
            s, p = check(pos)
            valid += s
            pair_only += p
            total += 1
        assert total == factorial(3*n)//6**n
        if k <= len(expected):
            assert valid == expected[k-1]
        print(f'k={k} diagrams={total} shield=literal={valid} '
              f'pair_with_increasing_containment={pair_only}', flush=True)
    print('PASS')

if __name__ == '__main__':
    main(int(sys.argv[1]) if len(sys.argv)>1 else 5)
