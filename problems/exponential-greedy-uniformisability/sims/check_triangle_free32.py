#!/usr/bin/env python3
"""Exact labelled triangle-free non-bipartite census up to order 7.
Uses only the Python standard library. The labels 38 etc are conventional
NetworkX graph-atlas IDs, not a dependency: all representatives are literal,
and exhaustive coverage is proved by independent vertex-extension enumeration.
"""
from fractions import Fraction
from itertools import permutations
from collections import Counter

REPS = [
    (38, 5, [(0, 1), (0, 4), (1, 2), (2, 3), (3, 4)]),
    (104, 6, [(0, 1), (0, 4), (1, 2), (1, 5), (2, 3), (3, 4)]),
    (129, 6, [(0, 1), (0, 4), (0, 5), (1, 2), (2, 3), (3, 4), (3, 5)]),
    (334, 7, [(0, 1), (0, 2), (0, 4), (0, 5), (2, 3), (3, 6), (5, 6)]),
    (340, 7, [(0, 1), (0, 4), (1, 2), (2, 3), (2, 5), (4, 5), (5, 6)]),
    (342, 7, [(0, 2), (0, 5), (1, 2), (2, 3), (3, 6), (4, 5), (5, 6)]),
    (351, 7, [(0, 2), (0, 4), (0, 5), (1, 4), (2, 3), (3, 6), (5, 6)]),
    (353, 7, [(0, 1), (0, 6), (1, 2), (2, 3), (3, 4), (4, 5), (5, 6)]),
    (428, 7, [(0, 1), (1, 2), (1, 5), (1, 6), (2, 3), (3, 4), (4, 5), (4, 6)]),
    (440, 7, [(0, 4), (1, 2), (1, 5), (2, 3), (2, 4), (3, 6), (4, 5), (5, 6)]),
    (441, 7, [(0, 3), (0, 5), (0, 6), (1, 2), (1, 5), (2, 3), (2, 4), (4, 5)]),
    (445, 7, [(0, 1), (0, 4), (1, 2), (2, 3), (2, 5), (3, 6), (4, 5), (5, 6)]),
    (449, 7, [(0, 1), (0, 5), (0, 6), (1, 2), (2, 3), (3, 4), (3, 6), (4, 5)]),
    (558, 7, [(0, 2), (0, 5), (1, 2), (1, 5), (2, 3), (2, 4), (3, 6), (4, 5), (5, 6)]),
    (571, 7, [(0, 1), (0, 2), (0, 5), (0, 6), (1, 4), (2, 3), (3, 4), (3, 6), (4, 5)]),
    (573, 7, [(0, 1), (0, 3), (0, 6), (1, 2), (1, 4), (2, 3), (3, 5), (4, 5), (4, 6)]),
    (578, 7, [(0, 1), (0, 3), (0, 4), (1, 2), (2, 3), (2, 4), (3, 6), (4, 5), (5, 6)]),
    (730, 7, [(0, 1), (0, 5), (0, 6), (1, 2), (1, 4), (2, 3), (2, 5), (3, 4), (3, 6), (4, 5)]),
]

def edge_bit(i, j):
    i, j = sorted((i, j))
    assert i != j
    return 1 << (j * (j - 1) // 2 + i)

def mask_of(edges):
    return sum(edge_bit(i, j) for i, j in edges)

def neighbours(n, mask):
    A = [0] * n
    for j in range(n):
        for i in range(j):
            if mask & edge_bit(i, j):
                A[i] |= 1 << j
                A[j] |= 1 << i
    return A

def all_trianglefree(n):
    if n == 0:
        yield 0
        return
    for mask in all_trianglefree(n-1):
        A = neighbours(n-1, mask)
        for S in range(1 << (n-1)):
            if all(not (S >> i & 1 and A[i] & S) for i in range(n-1)):
                yield mask | (S << ((n-1)*(n-2)//2))

def connected_nonbipartite(A):
    color = {0:0}
    q = [0]
    conflict = False
    for u in q:
        for v in range(len(A)):
            if A[u] >> v & 1:
                if v not in color:
                    color[v] = 1-color[u]
                    q.append(v)
                elif color[v] == color[u]:
                    conflict = True
    return len(q) == len(A) and conflict

def equitable_partition(n, edges):
    A = neighbours(n, mask_of(edges))
    colors = [0]*n
    while True:
        signatures = [(colors[v], tuple(sum(bool(A[v] >> w & 1) and colors[w]==k
                                                for w in range(n))
                                         for k in range(max(colors)+1)))
                      for v in range(n)]
        keys = sorted(set(signatures))
        new = [keys.index(s) for s in signatures]
        if new == colors:
            break
        colors = new
    types = sorted({tuple(sorted((colors[i],colors[j]))) for i,j in edges})
    k = max(colors)+1
    # Per-original-vertex incidence counts per edge type. For a loop type,
    # each original edge still contributes 1 to each of its two endpoints.
    B = [[sum((i==v or j==v) and tuple(sorted((colors[i],colors[j])))==t
              for i,j in edges) for t in types] for v in range(n)]
    return colors, types, B

def rank(B):
    A = [[Fraction(x) for x in row] for row in B]
    k = 0
    for j in range(len(A[0])):
        piv = next((i for i in range(k,len(A)) if A[i][j]),None)
        if piv is None: continue
        A[k],A[piv]=A[piv],A[k]
        z=A[k][j]; A[k]=[x/z for x in A[k]]
        for i in range(k+1,len(A)):
            z=A[i][j]
            A[i]=[x-z*y for x,y in zip(A[i],A[k])]
        k+=1
    return k

def check():
    byn = Counter()
    certified = {}
    for n in range(1,8):
        masks=set()
        for idx,N,edges in REPS:
            if N!=n: continue
            m=mask_of(edges)
            A=neighbours(n,m)
            assert all(not A[u]&A[v] for u,v in edges)
            assert connected_nonbipartite(A)
            orbit={mask_of((p[u],p[v]) for u,v in edges) for p in permutations(range(n))}
            assert masks.isdisjoint(orbit)
            masks.update(orbit)
            colors, types, B=equitable_partition(n,edges)
            r=rank(B)
            if idx not in (445,573): assert r==len(types)
            else: assert r==len(types)-1
            certified[idx]=(colors,types,B)
            byn[n]+=1
            print(f'id {idx}: orbit {len(orbit)}, cells {len(set(colors))}, types {len(types)}, rank {r}')
        count=0
        for m in all_trianglefree(n):
            if connected_nonbipartite(neighbours(n,m)):
                assert m in masks,(n,m)
                count+=1
        assert count==len(masks)
        print(f'n={n}: exhaustive labelled {count}, isomorphism types {byn[n]}')
    for idx,perm in [(445,(0,4,5,6,1,2,3)),(573,(1,0,6,4,3,5,2))]:
        n,edges=next((n,e) for i,n,e in REPS if i==idx)
        assert mask_of(edges)==mask_of((perm[u],perm[v]) for u,v in edges)
        print(f'id {idx}: literal symmetry verified {perm}')
    print('PASS: all representatives, disjoint orbits, equitable ranks, obstruction symmetries')
    return certified

if __name__=='__main__':
    check()
