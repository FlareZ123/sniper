"""Exact unrestricted f_wES(3)=5, reducing minimal counterexamples to <=6 vertices."""
from itertools import permutations, combinations
from math import comb

def hitmask(p, triples):
    return sum(1 << i for i,(a,b,c) in enumerate(triples)
               if p[a] < p[b] < p[c] or p[a] > p[b] > p[c])

# First order is natural; assigning values p[v] gives the second order.
triples = list(combinations(range(6),3))
hits = [hitmask(p, triples) for p in permutations(range(6))]
count = 0
for fam in combinations(range(len(triples)),4):
    mask = sum(1 << i for i in fam)
    assert any(not (mask & h) for h in hits), fam
    count += 1
assert count == comb(20,4) == 4845
print('all', count, 'four-edge families on six vertices avoidable')

# A five-edge witness on the classical threshold of five vertices.
cover = [(0,1,2),(0,1,3),(1,2,3),(1,3,4),(2,3,4)]
assert all(hitmask(p,cover) for p in permutations(range(5)))
print('all 120 orders covered by the five-edge witness')
