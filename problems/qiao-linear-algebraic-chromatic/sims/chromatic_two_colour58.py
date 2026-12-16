#!/usr/bin/env python3
"""Exact prime-field regression for the two-colour isotropic-decomposition formula.

Enumerates every subspace in RREF and every complementary ordered pair.
Counts each pair by the set of allowable graph edges, then uses a superset
zeta transform to obtain the count for every labelled graph at once.
No external libraries. Default cases: all graphs, q=2 n<=5, q=3 n<=4,
q=5 n<=3. Counts are refined by dimension of the first summand.
"""
from itertools import combinations, product
from functools import lru_cache


def rank(rows, q, n):
    a = [list(r) for r in rows]
    r = 0
    for j in range(n):
        i = next((i for i in range(r, len(a)) if a[i][j]), None)
        if i is None:
            continue
        a[r], a[i] = a[i], a[r]
        v = pow(a[r][j], -1, q)
        a[r] = [(v * x) % q for x in a[r]]
        for k in range(r + 1, len(a)):
            v = a[k][j]
            if v:
                a[k] = [(x-v*y) % q for x, y in zip(a[k], a[r])]
        r += 1
    return r


def rref_spaces(n, k, q):
    for piv in combinations(range(n), k):
        positions = [(i,j) for i in range(k) for j in range(piv[i]+1,n)
                     if j not in piv]
        for values in product(range(q), repeat=len(positions)):
            a = [[0]*n for _ in range(k)]
            for i,j in enumerate(piv):
                a[i][j] = 1
            for (i,j),v in zip(positions, values):
                a[i][j] = v
            yield tuple(tuple(r) for r in a)


def allowable(a, edges, q):
    k = len(a)
    m = 0
    for bit,(i,j) in enumerate(edges):
        if all((a[r][i]*a[s][j]-a[s][i]*a[r][j]) % q == 0
               for r in range(k) for s in range(r)):
            m |= 1<<bit
    return m


@lru_cache(None)
def gaussian(n, k, q):
    if k < 0 or k > n:
        return 0
    if k == 0:
        return 1
    return gaussian(n-1,k,q) + q**(n-k)*gaussian(n-1,k-1,q)


def predicted(n, edges, mask, q):
    adj = [set() for _ in range(n)]
    for bit,(i,j) in enumerate(edges):
        if mask >> bit & 1:
            adj[i].add(j); adj[j].add(i)
    isolated = sum(not x for x in adj)
    colour = {}
    H = [1]
    for root in range(n):
        if not adj[root] or root in colour:
            continue
        colour[root] = 0
        queue = [root]
        for v in queue:
            for w in adj[v]:
                if w not in colour:
                    colour[w] = 1-colour[v]; queue.append(w)
                elif colour[w] == colour[v]:
                    return [0]*(n+1)
        h = len(queue)
        a = sum(colour[v] == 0 for v in queue)
        b = h-a
        factor = [0]*(h+1)
        if h == 2:
            factor[1] = q*(q+1)
        else:
            leaves = sum(len(adj[v]) == 1 for v in queue)
            factor[a] += q**leaves
            factor[b] += q**leaves
        new = [0]*(len(H)+h)
        for i,x in enumerate(H):
            for j,y in enumerate(factor):
                new[i+j] += x*y
        H = new
    h = n-isolated
    result = [0]*(n+1)
    for a,c in enumerate(H):
        for w in range(isolated+1):
            power = w*(isolated-w)+a*(isolated-w)+(h-a)*w
            result[a+w] += c*gaussian(isolated,w,q)*q**power
    return result


def test(n,q):
    edges = list(combinations(range(n),2))
    size = 1<<len(edges)
    spaces = [[(a,allowable(a,edges,q)) for a in rref_spaces(n,k,q)]
              for k in range(n+1)]
    counts = [[0]*size for _ in range(n+1)]
    complementary = 0
    for k in range(n+1):
        assert len(spaces[k]) == gaussian(n,k,q)
        for a,ma in spaces[k]:
            for b,mb in spaces[n-k]:
                if rank(a+b,q,n) == n:
                    counts[k][ma & mb] += 1
                    complementary += 1
        assert sum(counts[k]) == gaussian(n,k,q)*q**(k*(n-k))
        for bit in range(len(edges)):
            for mask in range(size):
                if not (mask >> bit & 1):
                    counts[k][mask] += counts[k][mask | (1<<bit)]
    for mask in range(size):
        actual = [counts[k][mask] for k in range(n+1)]
        expected = predicted(n,edges,mask,q)
        assert actual == expected, (q,n,mask,actual,expected)
    print(f'q={q}, n={n}: {size} graphs, {size*(n+1)} refined counts, '
          f'{complementary} complementary pairs: PASS',flush=True)
    return size*(n+1)


if __name__ == '__main__':
    total = sum(test(n,q) for q,maxn in [(2,5),(3,4),(5,3)]
                for n in range(maxn+1))
    print(f'Total {total} dimension-refined exact comparisons: PASS')
