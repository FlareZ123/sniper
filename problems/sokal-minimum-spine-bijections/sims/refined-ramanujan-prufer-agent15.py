#!/usr/bin/env python3
"""Independent Prüfer-tree census of Sokal (6.52), no author code imported."""
from collections import Counter
from heapq import heapify, heappop, heappush
from itertools import product
from math import factorial
import sys


def forest_poly(n):
    if n == 0:
        return Counter({(0, 0, ()): 1})
    ans = Counter()
    for code in product(range(n+1), repeat=n-1):
        deg = [1]*(n+1)
        for a in code:
            deg[a] += 1
        leaf = [a for a in range(n+1) if deg[a] == 1]
        heapify(leaf)
        adj = [[] for _ in range(n+1)]
        for a in code:
            b = heappop(leaf)
            adj[a].append(b); adj[b].append(a)
            deg[a] -= 1
            if deg[a] == 1:
                heappush(leaf,a)
        a,b = leaf
        adj[a].append(b); adj[b].append(a)
        parent = [-1]*(n+1); depth = [0]*(n+1); order = [0]
        for u in order:
            for w in adj[u]:
                if w != parent[u]:
                    parent[w] = u; depth[w] = depth[u]+1; order.append(w)
        mu = list(range(n+1))
        for w in reversed(order[1:]):
            mu[parent[w]] = min(mu[parent[w]],mu[w])
        edges = [(parent[w],w) for w in range(1,n+1) if parent[w] != 0]
        # L(v) counts roots of the safe-edge graph, rather than a prefix of tau.
        level = [0]*(n+1)
        for v in range(1,n+1):
            level[v] = sum(parent[w] < v or mu[w] < v for w in range(v,n+1))
        p = sum(u < mu[w] for u,w in edges)
        classes = tuple(sorted(level[mu[w]] + depth[mu[w]]-depth[w]
                               for u,w in edges if u > mu[w]))
        ans[(len(adj[0]),p,classes)] += 1
    return ans


def production_poly(n):
    f = Counter({(0,0,()):1})
    for _ in range(n):
        g = Counter()
        for (i,p0,c0),count in f.items():
            for j in range(1,i+2):
                for p in range(i-j+2):
                    h = i+1-j-p
                    mult = factorial(i)//(factorial(p)*factorial(j-1))
                    classes = tuple(sorted(c0+tuple(range(j,j+h))))
                    g[j,p0+p,classes] += count*mult
        f = g
    return f


def main():
    N = int(sys.argv[1]) if len(sys.argv)>1 else 7
    for n in range(N+1):
        a,b = forest_poly(n),production_poly(n)
        assert a == b, (n,a-b,b-a)
        count = 1 if n == 0 else (n+1)**(n-1)
        assert sum(a.values()) == count
        print(f'n={n}: forests={count}, distinct monomials={len(a)}, PASS',flush=True)

if __name__ == '__main__':
    main()
