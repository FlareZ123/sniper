#!/usr/bin/env python3
"""Independent exact finite checks of the prism lift reduction.

Enumerates every word in the row space, computes the true minimum bottleneck
via increasing-weight Gaussian elimination, and compares to literal MaxCut.
No external dependencies. These checks are illustrations, not the proof.
"""
from itertools import combinations
import random


def prism(n):
    assert n >= 4 and n % 2 == 0
    # old vertices 0..n-1 occupy one bipartition; new vertices n..2n-1.
    v = lambda i, layer: i + (n if (i + layer) % 2 else 0)
    H = set()
    for i in range(n):
        H.add(tuple(sorted((v(i, 0), v(i, 1)))))
        for layer in (0, 1):
            H.add(tuple(sorted((v(i, layer), v((i+1) % n, layer)))))
    assert len(H) == 3*n
    assert all(u >= n or v >= n for u,v in H)
    return sorted(H)


def matrix(n, G):
    H = prism(n)
    a = 1 << (2*n)
    cols = [a]
    for u,v in H:
        c = (1 << u) | (1 << v)
        cols.extend((c, c | a))
    for u,v in G:
        cols.append((1 << u) | (1 << v) | a)
    assert len(cols) == len(set(cols))
    assert all(c and c.bit_count() <= 3 for c in cols)
    # Delete one ordinary row: sum of all ordinary rows is zero.
    rows = [sum(1 << j for j,c in enumerate(cols) if (c >> i) & 1)
            for i in range(1,2*n+1)]
    return H, cols, rows


def maxcut(n, G):
    return max(sum(((x >> u) ^ (x >> v)) & 1 for u,v in G)
               for x in range(1 << n))


def lambda_exact(rows):
    code = [0]
    for r in rows:
        code += [r ^ x for x in code]
    assert len(set(code)) == len(code), 'expected full row rank'
    pivots = {}
    for x in sorted(code, key=int.bit_count):
        w = x.bit_count()
        while x:
            j = x.bit_length()-1
            if j not in pivots:
                pivots[j] = x
                if len(pivots) == len(rows):
                    return w
                break
            x ^= pivots[j]
    raise AssertionError('rank')


def check(n, G):
    H, cols, rows = matrix(n, G)
    C = maxcut(n, G)
    expected = 1 + len(H) + len(G) - C
    actual = lambda_exact(rows)
    assert actual == expected, (n,G,actual,expected)
    assert all(r.bit_count() <= 6+max((sum(i in e for e in G) for i in range(n)),default=0)
               for r in rows[:-1])
    assert rows[-1] & 1 and not any(r & 1 for r in rows[:-1])
    return actual


def main():
    pairs = list(combinations(range(4),2))
    hist = {}
    for mask in range(1 << len(pairs)):
        G = [e for i,e in enumerate(pairs) if (mask >> i)&1]
        v = check(4,G)
        hist[v] = hist.get(v,0)+1
    rng = random.Random(20261210)
    count = 0
    for n, tries in [(6,32),(8,12),(10,2)]:
        for _ in range(tries):
            # random relabelings of cycle+opposite-matching cubic graph
            p = list(range(n)); rng.shuffle(p)
            G = {tuple(sorted((p[i],p[(i+1)%n]))) for i in range(n)}
            G |= {tuple(sorted((p[i],p[i+n//2]))) for i in range(n//2)}
            assert len(G)*2 == 3*n
            check(n, sorted(G))
            count += 1
    print('PASS: all 64 simple graphs on four vertices; Lambda histogram', sorted(hist.items()))
    print('PASS:',count,'cubic instances on 6, 8, 10 vertices (full code-space greedy)')

if __name__ == '__main__':
    main()
