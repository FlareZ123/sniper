#!/usr/bin/env python3
"""Exact certificate for the ternary aligned paired core at q=3, k=7.

F_81 = F_3[u]/(u^4+u^3+u^2+1); base-3 polynomial encoding.
No external packages. Checks the complete paired family by point incidence,
not just the reduced slope criterion. Does not claim an isolate completion.
"""
from collections import Counter
from itertools import product

q, d, k, A, B = 3, 4, 7, 81, 2187
MOD = (1, 0, 1, 1)
DIG = [tuple((a//(q**i)) % q for i in range(d)) for a in range(A)]

def encode(x):
    return sum((c % q)*q**i for i,c in enumerate(x))

def add(a,b):
    return encode(x+y for x,y in zip(DIG[a], DIG[b]))

def neg(a):
    return encode(-x for x in DIG[a])

def mul(a,b):
    t = [0]*(2*d-1)
    for i,x in enumerate(DIG[a]):
        for j,y in enumerate(DIG[b]):
            t[i+j] += x*y
    for k0 in range(2*d-2,d-1,-1):
        for i,c in enumerate(MOD):
            t[k0-d+i] -= t[k0]*c
    return encode(t[:d])

ADD = [[add(a,b) for b in range(A)] for a in range(A)]
MUL = [[mul(a,b) for b in range(A)] for a in range(A)]
NEG = [neg(a) for a in range(A)]
# A finite quotient with every nonzero multiplication permutation is a field.
assert all(len(set(MUL[a])) == A for a in range(1,A))

def pw(a,n):
    out = 1
    while n:
        if n & 1:
            out = MUL[out][a]
        a = MUL[a][a]
        n >>= 1
    return out

def trace(a):
    t = 0
    for i in range(d):
        t = ADD[t][pw(a,q**i)]
    assert 0 <= t < q
    return t

TR = [trace(a) for a in range(A)]
INV = [0]+[pw(a,A-2) for a in range(1,A)]
assert all(MUL[a][INV[a]] == 1 for a in range(1,A))
X = [a for a in range(A) if TR[a] == 0]
Z = [a for a in range(A) if a % q == 0]  # unique lift of a quotient class
assert len(X) == len(Z) == q**(d-1)
PI = [a-a%q for a in range(A)]
PSI = {z:ADD[z][NEG[TR[z]]] for z in Z}
assert set(PSI.values()) == set(X)
# u and c = 2*u^3 + u^2 + u in polynomial encoding.
u, c = 3, 66
THETA = ADD[u][NEG[pw(u,9)]]
assert THETA != 0 and pw(THETA,9) == NEG[THETA]
DELTA = [MUL[THETA][pw(w,9)] for w in range(A)]
assert len(set(DELTA)) == A
assert all(TR[MUL[w][DELTA[w]]] == 0 for w in range(A))

# F_a(w) = u*a^9*w^3 + c*a^27*w.
F = [[ADD[MUL[u][MUL[pw(a,9)][pw(w,3)]]][MUL[c][MUL[pw(a,27)][w]]] for w in range(A)] for a in range(A)]
# Verify nonzero trace slope, exact finite table, and every line permutation.
SLOPE = [TR[MUL[w][F[INV[w]][w]]] for w in range(1,A)]
assert all(s in (1,2) for s in SLOPE)
assert Counter(SLOPE) == {1:40,2:40}
for w in range(1,A):
    for z in Z:
        labels = [MUL[ADD[z][r]][INV[w]] for r in range(q)]
        assert {TR[MUL[w][F[a][w]]] for a in labels} == set(range(q))
print('nonzero trace slopes:', sorted(Counter(SLOPE).items()), 'line permutations:', (A-1)*len(Z))

# Coordinates (w,z,y,x) with z represented by PI and x in X.
# Directly count each actual nonzero ambient vector; the pair label of its
# first occurrence is stored to certify that no cross-pair collision occurs.
seen = {}
duplicated = set()
def insert(label, points):
    size=0
    for v in points:
        if v==(0,0,0,0): continue
        size+=1
        old = seen.get(v)
        if old is None:
            seen[v]=label
        else:
            assert old == label and v not in duplicated
            duplicated.add(v)
    assert size==B-1

for e in range(2):
    insert(-1, ((0,z,y,PSI[z] if e else 0) for z in Z for y in range(A)))
for a in range(A):
    for e in range(2):
        insert(a, ((w,PI[MUL[a][w]],ADD[ADD[F[a][w]][MUL[a][x]]][DELTA[w] if e else 0],x)
                    for w in range(A) for x in X))
expected = {(0,0,y,x) for y in range(A) for x in X if y or x}
assert duplicated == expected
assert sum(1 for v in duplicated if seen[v]==-1) == A-1
assert Counter(seen[v] for v in duplicated) == Counter({-1:A-1, **{a:q**(d-1)-1 for a in range(A)}})
assert len(seen) == (2*A+2)*(B-1)-(B-1)
print('paired spaces:', 2*A+2, 'distinct nonzero covered vectors:', len(seen),
      'double covered:', len(duplicated), 'one high pair and', A, 'low pairs')
print('required isolate count:', B-2*A, '(not constructed)')
