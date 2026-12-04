#!/usr/bin/env python3
"""Exact coefficient checks in F_5[b_0,...,b_(r-1)]/(b_i^5).
All assertions are the small universal tables used by the proof; no n-bound.
"""
from collections import defaultdict
from math import comb

P = 5

def add(*terms):
    out = defaultdict(int)
    for scale, poly in terms:
        for exp, coeff in poly.items():
            out[exp] = (out[exp] + scale * coeff) % P
    return {exp: coeff for exp, coeff in out.items() if coeff}

def mul(left, right):
    out = defaultdict(int)
    for a, x in left.items():
        for b, y in right.items():
            e = tuple(i+j for i,j in zip(a,b))
            if max(e) < P:
                out[e] = (out[e] + x*y) % P
    return {e:v for e,v in out.items() if v}

def monomial(r, i, j, a, b):
    e = [0]*r
    e[i] = a; e[j] = b
    return {tuple(e):1}

def tc(r, i, j, terms, k):
    # t^k coefficient of sum coeff*(b_i+t)^a*(b_j+t)^b.
    out = []
    for coeff,a,b in terms:
        for s in range(a+1):
            z = k-s
            if 0 <= z <= b:
                out.append((coeff*comb(a,s)*comb(b,z),monomial(r,i,j,a-s,b-z)))
    return add(*out)

P7 = [(1,4,3),(1,3,4)]
P6 = [(2,3,3),(-1,2,4)]
P5 = [(2,3,2),(2,2,3)]

def mixed(r, edges, terms):
    (i,j),(k,l)=edges
    A,B,C = [tc(r,i,j,terms,d) for d in (3,2,1)]
    a,b,c = [tc(r,k,l,terms,d) for d in (3,2,1)]
    return add((2,mul(B,b)),(-3,mul(A,c)),(-3,mul(a,C)))

def mat(terms, matchings, rows):
    polynomials = [mixed(len(rows[0]),edges,terms) for edges in matchings]
    return [[f.get(row,0) for f in polynomials] for row in rows]

M = [((0,1),(2,3)),((0,2),(1,3)),((0,3),(1,2))]
assert mat(P7, M, [(3,3,2,2),(3,2,3,2),(3,2,2,3)]) == [[1,3,3],[3,1,3],[3,3,1]]
assert mat(P6, [((0,2),(1,3)),((0,3),(1,2))], [(3,1,1,3),(3,1,3,1)]) == [[1,0],[0,1]]
assert mixed(3, ((0,1),(0,2)), P5)[(4,2,0)] == 4
assert mat(P5, M, [(2,2,1,1),(2,1,2,1),(2,1,1,2)]) == [[1,3,3],[3,1,3],[3,3,1]]
print('PASS: degree 7/6/5 coefficient tables')
