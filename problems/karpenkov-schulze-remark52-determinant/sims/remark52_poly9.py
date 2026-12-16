#!/usr/bin/env python3
"""Exact polynomial identity, not point evaluation. Python 3, stdlib only.

Each monomial stores its 16 exponents in base 16. All intermediate terms
have total degree <=13, so integer addition of monomial encodings is
exact multiplication (no carries). Determinant recurrence is by the
last row and subset of retained column indices. No nondegeneracy needed.
"""
from functools import lru_cache

ONE = {0: 1}
ZERO = {}

def add(a,b):
    z = a.copy()
    for k,v in b.items():
        c = z.get(k,0)+v
        if c: z[k] = c
        elif k in z: del z[k]
    return z

def neg(a): return {k:-v for k,v in a.items()}
def sub(a,b): return add(a,neg(b))
def mul(a,b):
    z = {}
    for k,v in a.items():
        for l,w in b.items():
            i = k+l
            z[i] = z.get(i,0)+v*w
    return {i:c for i,c in z.items() if c}

def prod(*args):
    z=ONE
    for a in args: z=mul(z,a)
    return z

# Literal arbitrary coordinates p1,...,p8, axes 0,1.
def p(i,a): return {1 << (4*(2*(i-1)+a)): 1}

def diff(i,j,a): return sub(p(i,a),p(j,a))
def br(i,j,k):
    return sub(mul(diff(j,i,0),diff(k,i,1)),mul(diff(j,i,1),diff(k,i,0)))

def b(s): return br(*map(int,s))

EDGES = ((1,3),(1,4),(1,5),(1,6),(2,3),(2,4),(2,5),(2,6),
         (3,7),(4,7),(5,8),(6,8),(7,8))
COLS = ((2,1),)+tuple((i,a) for i in range(3,9) for a in range(2))
R = tuple(tuple(diff(i,j,a) if v==i else diff(j,i,a) if v==j else ZERO
                for v,a in COLS) for i,j in EDGES)

@lru_cache(None)
def det(mask):
    if not mask: return ONE
    # First popcount(mask) rows, and columns in ascending order in mask.
    r=mask.bit_count()-1
    z=ZERO
    pos=0
    for j in range(13):
        if (mask>>j)&1:
            if R[r][j]:
                term=mul(R[r][j],det(mask^(1<<j)))
                z=add(z,term if (r+pos)%2==0 else neg(term))
            pos+=1
    return z

D=det((1<<13)-1)
B=prod(*(b(s) for s in ('142','162','685','874','732','315')))
L=prod(*(b(s) for s in ('162','685','145','472','738','312')))
Q=prod(*(b(s) for s in ('142','165','682','875','734','312')))
S=sub(sub(Q,L),B)
E=mul(diff(2,1,1),S)
assert D==E, (len(D),len(E),len(sub(D,E)))
assert D
for m in D:
    assert sum((m>>(4*i))&15 for i in range(16))==13
print('exact formal polynomial equality over Z[16 independent coordinates]')
print('determinant DP cache:',det.cache_info())
print('D, B, L, Q, S support sizes:',*(len(a) for a in (D,B,L,Q,S)))
print('zero coefficient residual:',len(sub(D,E)))
