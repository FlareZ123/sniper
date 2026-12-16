#!/usr/bin/env python3
"""Exact scalar cutoff and all-path joint-budget diagnostic, no external packages."""
from collections import Counter
from functools import lru_cache
from math import comb, factorial


def edges(c):
    n = len(c)
    q = [0]
    for x in c:
        q.append(max(0, q[-1] + x - 1))
    q += list(range(q[-1] - 1, -1, -1))
    b = len(q) - 1
    endpoints = [0] * n
    for j in range(len(q)-1, 0, -1):
        if q[j] == 0:
            b = j
        if j <= n:
            endpoints[j-1] = b
    h = max((j for j, x in enumerate(c) if x == 1), default=-1)
    es = []
    for j in range(max(h, 0), n):
        if c[j]:
            end = endpoints[j]
            es.append((j, end-j-1, end > n, c[:j]+(c[j]-1,)+c[j+1:]))
    counts = Counter(d for _, d, _, _ in es)
    for j, d, ext, child in es:
        if ext and counts[d] > 1:
            assert c[j] == 2
        yield j, d, ext, counts[d] > 1, child


def cap(n, i):
    return min(i, (n-1)//2, (2*n-1-2*i)//3, (3*n-1)//4-i)


def bound(n, L):
    k = n-L
    out = 0
    rank = 1
    for i in range(min(n//2, k)+1):
        if i:
            rank *= min(i, L)
        a = cap(n, i)
        assert a >= 0
        out += comb(k+a, a)*comb(k, i)*rank
    return out


def path_budget(n):
    # For every exact pair (zeros, internal opens), retain largest
    # ambiguous-external-open count over ALL legal complete paths.
    @lru_cache(None)
    def dp(c):
        if not any(c):
            return {(0, 0): 0}
        ans = {}
        for j, d, ext, amb, child in edges(c):
            op = c[j] == 2
            for (L, i), a in dp(child).items():
                key = (L+(d == 0), i+(op and not ext))
                ans[key] = max(ans.get(key, -1), a+(ext and amb))
        return ans
    ans = dp((2,)*n)
    for (L, i), a in ans.items():
        assert i <= min(n//2, n-L)
        assert a <= cap(n, i), (n, L, i, a)
    return len(ans), dp.cache_info().currsize


def sharp(m):
    n = 3*m
    c = (2,)*n
    I = A = 0
    def pair(j):
        nonlocal c, I, A
        for _ in range(2):
            d, ext, amb, child = next((d,e,a,ch) for i,d,e,a,ch in edges(c) if i == j-1)
            I += c[j-1] == 2 and not ext
            A += ext and amb
            c = child
    for j in range(2*m, m, -1):
        pair(j)
    assert c == (2,)*m+(0,)*m+(2,)*m
    for r in range(m, 0, -1):
        pair(n-r+1)
        pair(r)
    assert not any(c) and I == A == m


def main():
    pairs = states = 0
    for n in range(1, 11):
        x,y = path_budget(n)
        pairs += x; states += y
    print('all-path joint budgets:', pairs, 'terminal parameter pairs,', states, 'states, PASS')
    for m in range(1, 51):
        sharp(m)
    print('sharp A=I construction: 50 orders, PASS')
    checks = 0
    for L, upper in [(3,86),(4,79)]:
        for n in range(73*L, upper*L):
            assert bound(n,L) <= factorial((n+1)//2), (n,L)
            checks += 1
    assert 120*40**5 <= 5**5*21**5
    assert 2175**2*5 < (76*64)**2
    assert 9**2*3*87**2 < (86*16)**2
    assert 128*87 < 79*9*16
    assert 4*87**3 < 81*32**3
    print('dense cutoff residual:', checks, 'exact factorial inequalities, PASS')

if __name__ == '__main__':
    main()
