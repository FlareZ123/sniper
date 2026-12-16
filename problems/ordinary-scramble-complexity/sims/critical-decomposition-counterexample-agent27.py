#!/usr/bin/env python3
"""Exact certificate for the 18-vertex critical-bag NO counterexample."""
from itertools import product
from collections import Counter

E = [(0,5),(0,10),(0,15),(1,7),(1,11),(1,15),(2,3),(2,8),(2,15),
     (3,8),(3,9),(4,10),(4,13),(4,16),(5,8),(5,9),(6,7),(6,11),
     (6,12),(7,14),(9,17),(10,12),(11,14),(12,13),(13,17),(14,16),(16,17)]
N = 18
U = (1 << N) - 1
A = [0] * N
for u,v in E:
    assert u != v and not (A[u] & (1 << v))
    A[u] |= 1 << v
    A[v] |= 1 << u
assert all(x.bit_count() == 3 for x in A)

def bits(s):
    while s:
        x = s & -s
        s -= x
        yield x.bit_length() - 1

def mask(t):
    return sum(1 << x for x in set(t))

def comps(s):
    while s:
        q = s & -s
        c = q
        while q:
            x = q & -q
            q -= x
            z = A[x.bit_length()-1] & s & ~c
            q |= z
            c |= z
        yield c
        s ^= c

def boundary(s):
    return sum((A[i] & ~s).bit_count() for i in bits(s))

assert list(comps(U)) == [U]
P = mask([0,2,3,5,8,9,15])
Q = P | (1 << 10)
R = mask([1,6,7,11,14,16])
T = mask([2,3,5,8])
W = mask([1,7,11,14])
assert [boundary(x) for x in [P,Q,R,T,W]] == [3,4,4,4,4]

# Check the analytic upper-bound proof. A small shore of capacity <5
# cannot contain an egg of an order-5 scramble; a forced component outside
# a cheap shore forbids every egg contained in that shore.
def forced(D, forbidden):
    C = list(comps(U ^ mask(D)))
    live = [c for c in C if not any(c & ~s == 0 for s in forbidden)]
    assert len(live) == 1
    return live[0]

c1 = forced([0,1,2,9], [T,1 << 15])
assert not c1 & P
c2 = forced([0,1,9,10], [P])
assert not c2 & Q
c3 = forced([0,1,6,16], [W])
assert not c3 & R
assert boundary(1 << 15) == boundary(1 << 13) == 3
assert all(any(c & ~s == 0 for s in [Q,R,1 << 13])
           for c in comps(U ^ mask([1,4,12,17])))

# Direct enumeration of unordered cuts and critical 5-sets.
critical = set()
hist = Counter()
for s in range(1,1 << (N-1)):
    x = [(i,j) for i in bits(s) for j in bits(A[i] & ~s)]
    if len(x) < 5:
        hist[len(x)] += 1
    if len(x) != 4:
        continue
    L = {i for i,j in x}
    R = {j for i,j in x}
    if len(L) == len(R) == 4:
        for i,(u,v) in enumerate(x):
            for t in product(*(e for j,e in enumerate(x) if j != i)):
                critical.add(mask((u,v,*t)))
    elif len(R) == 4:
        critical.update(mask((*R,u)) for u in L if sum(i==u for i,j in x)>1)
    elif len(L) == 4:
        critical.update(mask((*L,v)) for v in R if sum(j==v for i,j in x)>1)
assert hist == {3:22,4:47}
assert len(critical) == 128 and all(x.bit_count()==5 for x in critical)

# Fill by making each eliminated component's external neighborhood a clique.
def fill(S):
    R = [a & ~S for a in A]
    for c in comps(S):
        adj = 0
        for u in bits(c):
            adj |= A[u]
        adj &= ~S
        for v in bits(adj):
            R[v] |= adj ^ (1 << v)
    return R

def levels(allowed):
    L = {0}
    out = [1]
    for i in range(N):
        nxt = set()
        for S in L:
            R = fill(S)
            for v in bits(U ^ S):
                B = R[v] | (1 << v)
                if allowed(B):
                    nxt.add(S | (1 << v))
        L = nxt
        out.append(len(L))
        if not L:
            break
    return out

critical_counts = levels(lambda B:B.bit_count() < 5 or B in critical)
assert critical_counts == [1,18,153,779,2593,5850,9128,10061,8142,5097,2544,989,279,46,0]
assert sum(critical_counts) == 45680
width3_counts = levels(lambda B:B.bit_count() <= 4)
assert width3_counts == [1,18,129,482,1058,1524,1638,1429,1017,573,255,86,16,0]
S = 0
for v in [0,1,2,3,4,5,6,7,8,9,11,12,14,10,13,15,16,17]:
    assert not (S & (1 << v)) and fill(S)[v].bit_count() <= 4
    S |= 1 << v
assert S == U
print("PASS: four deletion contradiction, critical bags",len(critical),
      "cut histogram",dict(hist),"allowed levels",critical_counts,
      "width-three levels",width3_counts,"width-four order verified")
