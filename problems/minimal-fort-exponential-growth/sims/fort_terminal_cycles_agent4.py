#!/usr/bin/env python3
"""Exact seed, transfer matrix and lower bound for minimal-fort terminal cycles."""
from collections import Counter
from itertools import product
from math import prod
from fractions import Fraction

H = (1438,365,827,119,109,1438,922,97,103,1092,545)
R, S = 1024, 922
N = len(H)
M = (1 << N)-1
assert R & S == 0
assert all(0 <= h <= M and not(h >> i & 1) for i,h in enumerate(H))
assert all(bool(H[i] >> j & 1) == bool(H[j] >> i & 1) for i in range(N) for j in range(N))
# The residual is connected, and both terminals have a residual neighbor.
z = 1
while True:
    zz = z
    for i in range(N):
        if z >> i & 1: zz |= H[i]
    if zz == z: break
    z = zz
assert z == M and R and S

def admissible(x, a, b):
    return all((H[i] & x).bit_count() + bool(a >> i & 1) + bool(b >> i & 1) != 1
               for i in range(N) if not(x >> i & 1))

def submasks(x):
    y=x
    while True:
        yield y
        if y == 0: break
        y=(y-1)&x

forts = [x for x in range(1,1<<N) if admissible(x,0,0)]
minimal = []
for x in range(1<<N):
    if admissible(x,R,S) and not any(y&x == y for y in minimal):
        minimal.append(x)
classes = Counter()
byclass = {}
for x in minimal:
    signature = tuple(sorted({(min(2,(f&R).bit_count()),min(2,(f&S).bit_count()))
                              for f in forts if f&x == f}))
    classes[signature] += 1
    byclass.setdefault(signature,[]).append(x)
assert classes == Counter({():147, ((1,1),):8, ((0,1),):4,
                           ((0,0),(0,2)):5, ((0,0),):3})
assert byclass[((0,1),)] == [197,228,577,608]
assert byclass[((1,1),)] == [1091,1097,1105,1122,1128,1136,1345,1376]
# Clean choices blocking a left-only subfort: no subset admissible with R selected.
blockers = [x for x in byclass[()] if not any(admissible(y,R,0) for y in submasks(x))]
assert len(blockers) == 139
print('Seed: 147 clean, 139 forward blockers; A=0 B=4 C=8; exact literal enumeration PASS')

# States 0,A,B,C,AB,AC,BC: no dirty, left/right mark, pair, two distinct dirty kinds.
states = ('','A','B','C','AB','AC','BC')
def local_weights(k,E,A,B,C,h):
    # h = number of clean choices NOT blocking. Require at least one clean blocker.
    def u(j):return E**j-h**j if j>=0 else 0
    return {'':u(k), 'A':k*A*u(k-1), 'B':k*B*u(k-1), 'C':k*C*u(k-1),
            'AB':k*(k-1)*A*B*u(k-2), 'AC':k*(k-1)*A*C*u(k-2),
            'BC':k*(k-1)*B*C*u(k-2)}
def matrix(w):
    return ((w['']+w['A']+w['C'],w['B']+w['AB']+w['AC']+w['BC']),
            (w[''],w['B']+w['C']))
def mul(a,b):
    return tuple(tuple(sum(a[i][l]*b[l][j] for l in range(2)) for j in range(2)) for i in range(2))
def mpow(a,k):
    b=((1,0),(0,1))
    while k:
        if k&1:b=mul(b,a)
        a=mul(a,a);k//=2
    return b
def count(w,L):
    q=mpow(matrix(w),L)
    return q[0][0]+q[1][1]-2*w['C']**L

def valid(xs):
    # Independent cycle/mark check, not based on transfer recurrence.
    L=len(xs);p=list(range(L));marks=[0]*L
    def root(i):
        while p[i]!=i:i=p[i]
        return i
    for i,x in enumerate(xs):
        j=(i+1)%L
        if 'A' in x:marks[i]+=1
        if 'B' in x:marks[j]+=1
        if 'C' in x:
            a,b=root(i),root(j)
            if a==b:return False
            p[a]=b
    totals=Counter()
    for i,m in enumerate(marks):totals[root(i)]+=m
    return max(totals.values(),default=0)<=1

checks=0
for k,E,A,B,C,h in [(3,5,2,3,4,1),(4,7,0,4,8,2),(5,9,3,1,2,4)]:
    w=local_weights(k,E,A,B,C,h)
    for L in range(3,6):
        direct=sum(prod(w[x] for x in xs) for xs in product(states,repeat=L) if valid(xs))
        assert direct==count(w,L)
        checks+=1
print(f'Independent abstract cycle/mark enumeration: {checks} exact PASS')

k=24;E=147;A=0;B=4;C=8;h=8
w=local_weights(k,E,A,B,C,h);T=matrix(w);t=N*k+1
# Characteristic polynomial negative at target^t => Perron eigenvalue strictly larger.
target=Fraction(157859,100000) # 1.57859 exactly
x=target**t
assert (x-T[0][0])*(x-T[1][1])-T[0][1]*T[1][0]<0
# Explicit finite rooted conversion: one extra residual vertex (path to new root).
L=1000
q=count(w,L)
assert q>0
# exact rational comparison, no floating-point premise
assert q*target.denominator**(t*L+1)>target.numerator**(t*L+1)
print(f'Exact lower bound > {float(target):.5f}: k={k}, L={L}, finite converted petal order {t*L+1} PASS')
