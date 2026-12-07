#!/usr/bin/env python3
"""Exact rational certificate for the 27-coordinate four-local SOS obstruction."""
from fractions import Fraction as F
from collections import defaultdict
from itertools import combinations_with_replacement

S = [{i} for i in range(10)] + [
    {0,1,2,3,4}, {0,1}, {2,3,4}, {3,4}, {5,6,7,8,9}, {5,6}, {7,8,9}, {8,9},
] + [{i} for i in range(1,10)]
ROWS = [
    (882, (0,11,12,14), (431,383,-966,-1000)),
    (758, (1,12,14,18), (43,-931,-973,1000)),
    (845, (2,13,14,19), (4,-980,-1000,993)),
    (1000, (3,11,14,20), (13,-904,-1000,968)),
    (1000, (4,11,14,21), (13,-904,-1000,968)),
    (922, (5,10,16,22), (43,-973,-931,1000)),
    (922, (6,10,16,23), (43,-973,-931,1000)),
    (849, (7,10,15,24), (39,-1000,-994,982)),
    (895, (8,10,15,25), (21,-968,-1000,969)),
    (895, (9,10,15,26), (21,-968,-1000,969)),
]
REL = [(10,(11,12)), (14,(15,16)), (12,(2,13)), (16,(7,17)),
       (11,(0,1)), (13,(3,4)), (15,(5,6)), (17,(8,9))] + [(17+i,(i,)) for i in range(1,10)]
N = len(S)
M = [[F(len(a & b)) for b in S] for a in S]
P = defaultdict(F)

def square(c, js, us, w):
    assert w > 0 and len(set((c,)+tuple(js))) <= 4
    for i, a in zip(js,us):
        for j, b in zip(js,us):
            P[tuple(sorted((c,i,j)))] += w*a*b

def loads(moment):
    out = [F(0)]*N
    for inds,p in P.items():
        for i in set(inds):
            k = inds.count(i)
            rest = list(inds); rest.remove(i)
            out[i] += 2*k*(2*k-1)*p*moment[rest[0]][rest[1]]
    return out

def projection(l):
    return [sum(l[j] for j in range(N) if a in S[j]) for a in range(10)]

for w, J, u in ROWS:
    square(J[0], J, u, F(w))
initial = projection(loads(M))
assert initial == [-88716076,-89084636,-77168002,-90503592,-90503592,
                   -108561380,-108561380,-72498010,-75650336,-75650336]
print('initial projected loads:', *initial)
h = F(1,10**8)
for j, kids in REL:
    assert set.union(*(S[k] for k in kids)) == S[j]
    assert sum(map(lambda k: len(S[k]), kids)) == len(S[j])
    d = min(set(range(10))-S[j])
    old = loads(M); T = -old[j]-1
    if T:
        sig = 1 if T > 0 else -1
        square(d, (d,j)+kids, (-h,-sig)+(sig,)*len(kids), abs(T)/(4*h))
    new = loads(M)
    expected = list(old); expected[j] += T
    for k in kids: expected[k] -= T
    expected[d] += F(15,2)*h*abs(T)
    assert new == expected
l = loads(M)
assert all(x < 0 for x in l) and all(x == -1 for x in l[10:])
print('transferred singleton load range:', min(l[:10]), max(l[:10]))
eps = F(1,10**30)
Q = [[M[i][j]+eps*(3 if i==j else 1) for j in range(N)] for i in range(N)]
# (sum t)^3, explicit ordered expansion.
for i in range(N):
    for j in range(N):
        for k in range(N):
            P[tuple(sorted((i,j,k)))] += eps
l = loads(Q)
assert all(x < -F(1,2) for x in l)
for i in range(N):
    P[(i,i,i)] += -l[i]/(30*Q[i][i])
assert loads(Q) == [0]*N
assert all(P[tuple(sorted((i,i,j)))] != 0 for i in range(N) for j in range(N) if i!=j)
B = [[(30 if i==j else 2)*P[tuple(sorted((i,i,j)))] for j in range(N)] for i in range(N)]

def detmod(B,p):
    A = [[(x.numerator % p)*pow(x.denominator,-1,p)%p for x in r] for r in B]
    det=1
    for j in range(len(A)):
        pivot = next((i for i in range(j,len(A)) if A[i][j]),None)
        if pivot is None: return 0
        if pivot != j:
            A[j], A[pivot] = A[pivot], A[j]; det=-det
        a=A[j][j]; det=det*a%p
        for i in range(j+1,len(A)):
            v=A[i][j]*pow(a,-1,p)%p
            for k in range(j,len(A)):
                A[i][k]=(A[i][k]-v*A[j][k])%p
    return det%p
for p in (7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97):
    if all(x.denominator%p for r in B for x in r):
        d=detmod(B,p)
        if d:
            print('nonzero pure minor mod',p,':',d); break
else: raise AssertionError('no nonzero modular minor')
print('PASS: all transfers, strict Gaussian/radial perturbation, exact annihilation, mixed witnesses, pure minor')
