#!/usr/bin/env python3
"""Independent exact reconstruction from A22's literal manuscript, not its checker."""
from fractions import Fraction as F
from collections import defaultdict
from itertools import combinations_with_replacement
from math import factorial

r = 17
children = [(0,1),(2,3),(4,5),(6,7),(8,9),(10,11),(12,13),(14,15),
            (17,18),(25,19),(20,21),(22,23),(24,16),(26,27),(28,29),(27,31)]
sets = [frozenset([i]) for i in range(r)]
for i,j in children:
    assert not sets[i] & sets[j]
    sets.append(sets[i] | sets[j])
assert len(set(sets)) == 33 and all(0 < len(s) < r for s in sets)
m = len(sets)
qrows = [[32,19,18],[32,19,17],[32,25],[31,26,21],[31,26,20],
         [30,29,23],[30,29,22],[30,28,16],[30,28,24]]
poly = defaultdict(F)

def add_sq(c, L, b, weight):
    terms = dict(L)
    assert c not in terms and weight > 0
    assert all(not sets[c] & sets[j] for j in terms)
    terms[c] = b
    indices = sorted(terms)
    assert len(indices) <= 4
    for i,j in combinations_with_replacement(indices,2):
        a = [0]*m
        for k in (c,i,j): a[k] += 1
        poly[tuple(a)] += weight*terms[i]*terms[j]*(1 if i == j else 2)

def load(eps):
    ans = [F(0)]*m
    for a,v in poly.items():
        if not v: continue
        for i,k in enumerate(a):
            if k:
                b = list(a); b[i] -= 1
                j,l = [j for j,t in enumerate(b) for _ in range(t)]
                M = F(len(sets[j] & sets[l])) + eps*(3 if j == l else 1)
                ans[i] += 2*k*(2*k-1)*v*M
    return ans

for c in range(r):
    row = qrows[c//2 if c < 16 else 8]
    own = sets[17+c//2] if c < 16 else sets[16]
    assert set.union(set(own),*(set(sets[j]) for j in row)) == set(range(r))
    assert sum(map(len,[own]+[sets[j] for j in row])) == r
    add_sq(c,{j:F(1) for j in row},-F(1) if c < 16 else -F(16,15),
           F(1) if c < 16 else F(19,20))
h = F(1,10**8); tau = F(1,10**5)
for j in reversed(range(r,m)):
    v = load(F(0))
    i,k = children[j-r]
    c = min(set(range(r))-sets[j]); T = -v[j]-tau
    assert T > 0
    add_sq(c,{i:F(1),k:F(1),j:-F(1)},-h,T/(4*h))
    assert load(F(0))[j] == -tau
v0 = load(F(0))
assert max(v0) < 0 and all(v == -tau for v in v0[r:])
assert min(v0[:r]) == -F(351991,300000)
assert max(v0[:r]) == -F(638939968351,12000000000000)
print("unperturbed min, max basis",min(v0[:r]),max(v0[:r]))
eps = eta = F(1,10**24)
for i,j,k in combinations_with_replacement(range(m),3):
    a = [0]*m
    for l in (i,j,k): a[l] += 1
    v = 6
    for l in set((i,j,k)): v //= factorial(a[l])
    poly[tuple(a)] += eta*v
v = load(eps)
assert max(v) < -F(1,200000)
for i in range(m):
    a = [0]*m; a[i] = 3
    poly[tuple(a)] -= v[i]/(30*(len(sets[i])+3*eps))
assert not any(load(eps))

def coeff(terms):
    a = [0]*m
    for i in terms: a[i] += 1
    return poly[tuple(a)]

B = [[30*coeff([i]*3) if i == j else 2*coeff([i,i,j])
      for j in range(m)] for i in range(m)]
assert all(B[i][j] for i in range(m) for j in range(m) if i != j)
# Row-addition pivot implementation, distinct from author's row swaps.
p = 11
assert all(v.denominator%p for row in B for v in row)
A = [[v.numerator*pow(v.denominator,-1,p)%p for v in row] for row in B]
det = 1
for i in range(m):
    if not A[i][i]:
        j = next(j for j in range(i+1,m) if A[j][i])
        A[i] = [(a+b)%p for a,b in zip(A[i],A[j])]
    u = A[i][i]
    det = det*u%p
    for j in range(i+1,m):
        a = A[j][i]*pow(u,-1,p)%p
        A[j] = [(x-a*y)%p for x,y in zip(A[j],A[i])]
assert det == 4
print("independent det mod11 =",det,"; strict annihilator, parity coefficients PASS")
