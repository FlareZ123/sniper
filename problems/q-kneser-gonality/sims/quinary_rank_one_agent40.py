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

# Degree-five potential: exact universal coefficient matrices.
# U is the direction exponent, total 8, max <=4 (no Frobenius carry).
# Columns correspond to normalized symmetric tensor products f_T*f_(U-T).
from itertools import product
from math import factorial, prod

def quartic_coeff(T):
    n = len(T)
    E = [defaultdict(int) for _ in range(5)]
    for exp in product(*(range(v+1) for v in T)):
        k = 4-sum(exp)
        E[k][exp] = prod(comb(T[i], exp[i]) for i in range(n)) % P
    S = {tuple(int(i==j) for j in range(n)):v for i,v in enumerate(T) if v}
    # (S-t)*prod_i(b_i+t)^T_i
    return tuple(add((1,mul(S,E[k])),(-1,E[k-1])) for k in (3,2,1))

def rref(rows, ncols):
    rows = [list(row) for row in rows if any(row)]
    r = 0
    for j in range(ncols):
        pivot = next((i for i in range(r,len(rows)) if rows[i][j]),None)
        if pivot is None: continue
        rows[r],rows[pivot] = rows[pivot],rows[r]
        inv = pow(rows[r][j],-1,P)
        rows[r] = [v*inv % P for v in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][j]:
                v = rows[i][j]
                rows[i] = [(x-v*y)%P for x,y in zip(rows[i],rows[r])]
        r += 1
    return tuple(''.join(map(str,row)) for row in rows[:r])

def potential_table(U):
    pairs = []
    cols = []
    for T in product(*(range(min(u,3)+1) for u in U)):
        if sum(T)!=4: continue
        R = tuple(u-t for u,t in zip(U,T))
        if max(R)>3 or T>R: continue
        pairs.append((T,R))
        A,B,C = quartic_coeff(T)
        a,b,c = quartic_coeff(R)
        if T==R: pol = add((1,mul(B,b)),(-3,mul(A,c)))
        else: pol = add((2,mul(B,b)),(-3,mul(A,c)),(-3,mul(a,C)))
        fac = lambda V: factorial(4)//prod(factorial(v) for v in V)
        cols.append(add((fac(T)*fac(R),pol)))
    mons = sorted(set().union(*cols))
    rows = [[col.get(e,0) for col in cols] for e in mons]
    return pairs,rref(rows,len(cols))

expected = {
    (4,3,1): ('113',),
    (4,2,2): ('1004','0104','0014'),
    (4,2,1,1): ('10004','01004','00104','00014'),
    (3,3,2): ('10004','01040','00122'),
    (3,3,1,1): ('1000004','0100022','0010031','0001004','0000113'),
    (2,2,2,2): ('1000000031','0100000400','0010000112','0001000220','0000100040','0000010301','0000001112'),
}
for U, ref in expected.items():
    pairs, observed = potential_table(U)
    assert observed == ref, (U, observed, ref, pairs)
    print(U, len(pairs), len(ref), 'PASS')
print('PASS: all six quintic potential templates')
