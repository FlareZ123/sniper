#!/usr/bin/env python3
"""Independent exact labelled-tree vs weighted excursion check, n <= 7.
No Mallows-Riordan recurrence and no author data used."""
from collections import Counter, defaultdict
from itertools import product
from heapq import heapify, heappop, heappush
from math import comb

def prufer_tree(N, code):
    degree = [1]*N
    for u in code:
        degree[u] += 1
    leaves = [u for u in range(N) if degree[u] == 1]
    heapify(leaves)
    adj = [[] for _ in range(N)]
    for u in code:
        v = heappop(leaves)
        adj[u].append(v); adj[v].append(u)
        degree[u] -= 1
        if degree[u] == 1:
            heappush(leaves,u)
    if N > 1:
        u,v = leaves
        adj[u].append(v); adj[v].append(u)
    return adj

def invcount(adj):
    s = [(0,-1,())]; ans = 0
    while s:
        u,p,anc = s.pop()
        ans += sum(v > u for v in anc)
        for v in adj[u]:
            if v != p:
                s.append((v,u,anc+(u,)))
    return ans

def trees(N):
    if N == 1: return Counter({0:1})
    return Counter(invcount(prufer_tree(N,c)) for c in product(range(N), repeat=N-2))

def excursions(n):
    dp = {(0,0):1}
    for j in range(1,n+1):
        nd = defaultdict(int)
        for (used,area),cnt in dp.items():
            for m in range(max(0,j-used),n-used+1):
                nd[used+m,area+used+m-j] += cnt*comb(n-used,m)
        dp = nd
    return Counter({area:cnt for (used,area),cnt in dp.items() if used == n})

if __name__ == '__main__':
    total = 0
    for n in range(8):
        a,b = trees(n+1),excursions(n)
        assert a == b, (n,a,b)
        total += sum(a.values())
        print(n+1, sum(a.values()), sorted(a.items()), flush=True)
    print('PASS',total,'trees, all coefficient equalities')
