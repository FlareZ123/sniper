#!/usr/bin/env python3
"""Exact diagnostics for persistent small-characteristic Granger obstructions.
Uses only the Python standard library. No finite degree cutoff enters the proof.
"""
from itertools import product
from collections import Counter

def mul(u, v, p):
    return tuple(sum(u[i]*v[j-i] for i in range(j+1)) % p for j in range(len(u)))

def power(u, n, p):
    v = (1,) + (0,)*(len(u)-1)
    for _ in range(n):
        v = mul(v, u, p)
    return v

def truncated_counts(p, L, i, N, m):
    g = (1, 1) + (0,)*(L-1)
    h = tuple(int(j in (0, i)) for j in range(L+1))
    table = {mul(power(g, a, p), power(h, b, p), p): a
             for a, b in product(range(N), range(m))}
    assert len(table) == N*m == p**L
    rows = []
    for d in range(1, L):
        c = Counter(a for u, a in table.items() if not any(u[d+1:]))
        rows.append([c[j] for j in range(N)])
    return rows

assert truncated_counts(2, 4, 3, 8, 2) == [
    [1,1,0,0,0,0,0,0], [1,1,1,0,0,0,0,1], [2,1,2,1,0,1,0,1]]
assert truncated_counts(3, 3, 2, 9, 3) == [
    [1,1,0,0,0,0,0,0,1], [3,1,1,0,1,1,0,1,1]]

# Arithmetic in Z[z]/(z^4+1), the eighth cyclotomic integer ring.
def add(u, v): return tuple(a+b for a,b in zip(u,v))
def scale(u, a): return tuple(a*b for b in u)
def sub(u,v): return add(u,scale(v,-1))
def times(u,v):
    w = [0]*7
    for i,a in enumerate(u):
        for j,b in enumerate(v): w[i+j] += a*b
    for j in range(6,3,-1): w[j-4] -= w[j]
    return tuple(w[:4])
def zpow(j):
    j %= 8
    return tuple((1 if j<4 else -1) if i==j%4 else 0 for i in range(4))
B, D = sub(zpow(0),zpow(3)), scale(zpow(3),-2)
Bp, Dp = sub(zpow(0),zpow(15)), scale(zpow(15),-2)
res = []
for j in range(8):
    U = sub(times(zpow(j),Bp),times(zpow(2*j),B))
    V = sub(Dp,times(zpow(2*j),D))
    res.append(add(sub(times(times(U,U),D),times(times(U,V),B)),times(V,V)))
assert res == [(0,0,-8,0),(4,0,0,0),(0,4,-8,4),(-4,0,0,0),
               (0,0,-8,0),(-4,0,0,0),(0,-4,-8,-4),(4,0,0,0)]

# Quartic x^4+x^2: reciprocal monic coefficients, Newton sums.
rows=[]
for d in range(1,4):
    c=[0]*5
    for e in product(range(5),repeat=d):
        e1,e2,e3,e4=(e+(0,)*4)[:4]
        P2=e1*e1-2*e2
        P4=e1**4-4*e1*e1*e2+2*e2*e2+4*e1*e3-4*e4
        c[(P2+P4)%5] += 1
    rows.append(c)
assert rows == [[3,0,2,0,0],[8,0,7,4,6],[30,20,25,20,30]]
from math import factorial
mom=lambda row,j:sum(a*pow(i,j,5) for i,a in enumerate(row))*pow(factorial(j),-1,5)%5
assert [mom(rows[0],j) for j in range(1,4)] == [4,4,1]
assert [mom(rows[1],j) for j in range(1,5)] == [0,0,3,3]
a,b,c,d,e=4,4,1,3,3
ai=pow(a,-1,5)
root=[-a%5,(-b+d*ai)%5,(-c+e*ai-d*b*ai**2+d*d*ai**3)%5]
assert root==[1,3,0]
# sigma_2(alpha)/alpha = 2(1+3 tau+tau^2), while the only
# compatible cyclotomic torsion has quadratic coefficient 3^2/2=2.
assert (3*3*pow(2,-1,5))%5==2
print('PASS: 2 and 3 truncated-unit tables, 8 exact binary resultants, 155 quinary monic weights, local moments and root expansion.')
