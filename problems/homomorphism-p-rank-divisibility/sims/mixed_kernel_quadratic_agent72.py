"""Exact independent finite diagnostic for the singular-span constant table.
No finite-group census or unbounded group-theoretic proof is claimed.
"""
from itertools import combinations
from collections import Counter

def subspaces(w):
    spaces = {frozenset({0})}
    for v in range(1, 1 << w):
        spaces |= {U | frozenset(x ^ v for x in U)
                   for U in list(spaces) if v not in U}
    return spaces

def values(w, mask):
    pairs = list(combinations(range(w), 2))
    ans = []
    for x in range(1 << w):
        q = (x & mask).bit_count() % 2
        for i, (a, b) in enumerate(pairs):
            q ^= ((mask >> (w+i)) & 1)*((x >> a)&1)*((x >> b)&1)
        ans.append(q)
    return ans

expected = [
    {1:1}, {0:1,1:1}, {-1:3,0:4,1:1},
    {-2:28,0:36}, {-4:168,0:576,4:280},
]
for w in range(5):
    spaces = subspaces(w)
    weights = [(U, (-1)**r * 2**(r*(r-1)//2))
               for U in spaces for r in [len(U).bit_length()-1]]
    hist = Counter()
    for mask in range(1 << (w+w*(w-1)//2)):
        q = values(w, mask)
        hist[sum(c for U,c in weights if all(q[x]==0 for x in U))] += 1
    assert dict(hist) == expected[w], (w,hist)
    print(w,len(spaces),sum(hist.values()),sorted(hist.items()))
