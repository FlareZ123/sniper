#!/usr/bin/env python3
"""Exact rational certificate for the 26-coordinate four-local SOS obstruction."""
from fractions import Fraction as F
from collections import defaultdict

S = [{i} for i in range(6)] + [
    {2,4}, {1,3,5}, {0,1,3,5}, {1,3}, {0,2,4}, {0,2,4,5},
    {0,1,2,3,4}, {1,2,3,4,5}, {0,1,3,4,5},
] + [{i} for i in range(6) for _ in range((2,2,2,1,2,2)[i])]
ROWS = [
    (10000, (0,13,15,16), (-5,-14,10,10)),
    (3815, (1,11,17,18), (-8,-25,16,16)),
    (8063, (2,14,19,20), (-5,-14,10,10)),
    (2658, (3,1,11,21), (0,-24,-25,21)),
    (3833, (4,8,22,23), (-8,-25,16,16)),
    (10000, (5,12,24,25), (-5,-14,10,10)),
]
REL = [(12,(10,9)), (13,(6,7)), (14,(8,4)), (11,(10,5)),
       (8,(7,0)), (7,(9,5)), (10,(6,0)), (9,(1,3)), (6,(2,4))]
REL += [(j,(next(iter(S[j])),)) for j in range(15,26)]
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
    return [sum(l[j] for j in range(N) if a in S[j]) for a in range(6)]

for w, J, u in ROWS:
    square(J[0], J, u, F(w))
initial = projection(loads(M))
assert initial == [-9920,-11168,-11470,-9612,-11384,-9920]
print('initial projected loads:', *initial)
h = F(1,10**8)
for j, kids in REL:
    assert set.union(*(S[k] for k in kids)) == S[j]
    assert sum(len(S[k]) for k in kids) == len(S[j])
    d = min(set(range(6))-S[j])
    old = loads(M); T = -old[j]-1
    assert T.denominator == 1
    if T:
        sig = 1 if T > 0 else -1
        square(d, (d,j)+kids, (-h,-sig)+(sig,)*len(kids), abs(T)/(4*h))
    new = loads(M)
    expected = list(old); expected[j] += T
    for k in kids: expected[k] -= T
    expected[d] += F(15,2)*h*abs(T)
    assert new == expected
l = loads(M)
assert all(x < 0 for x in l) and all(x == -1 for x in l[6:])
print('transferred singleton loads:', *l[:6])
eps = F(1,10**30)
Q = [[M[i][j]+eps*(3 if i==j else 1) for j in range(N)] for i in range(N)]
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
