#!/usr/bin/env python3
"""Exact order <= 14 graph-burning certificate by exhaustive rooted trees.
Every unrooted tree has a rooting; every rooted tree is uniquely the multiset
of its rooted child trees. Tuples encode this multiset canonically.
No external dependencies. Ball unions are exact integer bitsets.
"""
from functools import lru_cache

@lru_cache(None)
def rooted(n):
    if n == 1:
        return ((),)
    opts = sorted((t, k) for k in range(1, n) for t in rooted(k))
    ans = []
    def go(left, i, acc):
        if left == 0:
            ans.append(tuple(acc))
            return
        for j in range(i, len(opts)):
            t, k = opts[j]
            if k <= left:
                go(left-k, j, acc+[t])
    go(n-1, 0, [])
    return tuple(ans)

def graph(code):
    adj = [0]
    def expand(c, u):
        for child in c:
            v = len(adj)
            adj.append(1 << u)
            adj[u] |= 1 << v
            expand(child, v)
    expand(code, 0)
    return adj

def neighbors(adj, mask):
    out = 0
    while mask:
        low = mask & -mask
        mask ^= low
        out |= adj[low.bit_length()-1]
    return out

def check_four(adj):
    n = len(adj)
    full = (1 << n)-1
    balls = [[1 << v for v in range(n)]]
    for _ in range(3):
        balls.append([s | neighbors(adj, s) for s in balls[-1]])
    # The radius-zero center may cover the sole remaining vertex.
    for a in balls[3]:
        for b in balls[2]:
            missing = full & ~(a | b)
            if missing.bit_count() <= 1:
                return True
            for c in balls[1]:
                if (missing & ~c).bit_count() <= 1:
                    return True
    return False

if __name__ == '__main__':
    expected = [1,1,2,4,9,20,48,115,286,719,1842,4766,12486,32973]
    for n, count in enumerate(expected, 1):
        ts = rooted(n)
        assert len(ts) == len(set(ts)) == count
        assert all(len(graph(t)) == n and check_four(graph(t)) for t in ts)
        print(n, count, 'PASS', flush=True)
