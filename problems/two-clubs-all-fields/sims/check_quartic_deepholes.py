#!/usr/bin/env python3
"""Independent exact quartic quotient-syndrome census (no external packages).

Build GF(q) and GF(q^4) by irreducible polynomial search. Take V=trace-zero
hyperplane, B=trace multiplication matrices on V x V. Reduce EVERY rank-one
matrix to the 5-dimensional quotient by B, with one representative per
projective left factor and every right factor. No deep-hole formula is used
in constructing or enumerating the quotient.
"""
from itertools import product
import argparse


def digits(a, b, n):
    out = []
    for _ in range(n):
        a, r = divmod(a, b)
        out.append(r)
    assert a == 0
    return out


def encode(xs, b):
    a = 0
    for x in reversed(xs):
        a = a * b + x
    return a


class Field:
    def __init__(self, p, e=1):
        self.p, self.e, self.q = p, e, p**e
        if e == 1:
            self.add = [[(i+j) % p for j in range(p)] for i in range(p)]
            self.mul = [[i*j % p for j in range(p)] for i in range(p)]
        else:
            prime = Field(p)
            poly = find_irred(prime, e)
            ext = Extension(prime, poly)
            self.add = [[ext.add(i,j) for j in range(self.q)] for i in range(self.q)]
            self.mul = [[ext.mul(i,j) for j in range(self.q)] for i in range(self.q)]
        self.neg = [row.index(0) for row in self.add]
        self.inv = [None] + [row.index(1) for row in self.mul[1:]]


def remainder(F, f, g):
    r = list(f)
    for k in range(len(r)-1, len(g)-2, -1):
        t = r[k]
        if t:
            for i, a in enumerate(g):
                j = k-len(g)+1+i
                r[j] = F.add[r[j]][F.neg[F.mul[t][a]]]
    return r[:len(g)-1]


def find_irred(F, n):
    # A reducible monic polynomial has a monic factor of degree <= n/2.
    candidates = [list(c)+[1] for d in range(1,n//2+1)
                  for c in product(range(F.q), repeat=d)]
    for coeff in product(range(F.q), repeat=n):
        if not coeff[0]:
            continue
        f = list(coeff)+[1]
        if all(any(remainder(F, f, g)) for g in candidates):
            return f
    raise AssertionError('no irreducible polynomial')


class Extension:
    def __init__(self, F, polynomial):
        self.F, self.poly = F, polynomial
        self.n = len(polynomial)-1
        self.q = F.q**self.n
    def add(self, x, y):
        F = self.F
        return encode([F.add[a][b] for a,b in zip(digits(x,F.q,self.n),digits(y,F.q,self.n))],F.q)
    def mul(self, x, y):
        F, n = self.F, self.n
        r = [0]*(2*n-1)
        for i,a in enumerate(digits(x,F.q,n)):
            for j,b in enumerate(digits(y,F.q,n)):
                r[i+j] = F.add[r[i+j]][F.mul[a][b]]
        return encode(remainder(F,r,self.poly),F.q)
    def pow(self, x, n):
        y = 1
        while n:
            if n&1:
                y = self.mul(y,x)
            x = self.mul(x,x)
            n >>= 1
        return y
    def trace(self, x):
        a, y = 0, x
        for _ in range(self.n):
            a = self.add(a,y)
            y = self.pow(y,self.F.q)
        assert y == x and a < self.F.q
        return a


def rref(F, rows, n):
    rows = [list(r) for r in rows]
    pivots = []
    for j in range(n):
        k = len(pivots)
        p = next((i for i in range(k,len(rows)) if rows[i][j]),None)
        if p is None:
            continue
        rows[k], rows[p] = rows[p], rows[k]
        t = F.inv[rows[k][j]]
        rows[k] = [F.mul[t][x] for x in rows[k]]
        for i in range(len(rows)):
            if i != k and rows[i][j]:
                t = F.neg[rows[i][j]]
                rows[i] = [F.add[x][F.mul[t][y]] for x,y in zip(rows[i],rows[k])]
        pivots.append(j)
    return rows[:len(pivots)], pivots


def null_basis(F, rows, n):
    rows,pivots = rref(F,rows,n)
    basis = []
    for j in range(n):
        if j in pivots:
            continue
        v = [0]*n
        v[j] = 1
        for row,p in zip(rows,pivots):
            v[p] = F.neg[row[j]]
        basis.append(v)
    return basis


def projective(F, n):
    for j in range(n):
        for tail in product(range(F.q),repeat=n-j-1):
            yield [0]*j+[1]+list(tail)


def check(p,e):
    F = Field(p,e)
    q = F.q
    K = Extension(F,find_irred(F,4))
    # Kernel of the trace functional, a genuine 3-space over GF(q).
    v = [encode(x,q) for x in null_basis(F,[[K.trace(q**i) for i in range(4)]],4)]
    assert len(v)==3 and all(K.trace(x)==0 for x in v)
    products = [K.mul(x,y) for x in v for y in v]
    B = [[K.trace(K.mul(q**i,z)) for z in products] for i in range(4)]
    relations = null_basis(F,B,9)
    assert len(relations)==5
    seen = bytearray(q**5)
    add,mul = F.add,F.mul
    # Enumerate projective left factors and every right vector, including zero.
    # Each nonzero rank-one matrix occurs exactly once.
    for x in projective(F,3):
        linear = [[0]*5 for _ in range(3)]
        for j in range(3):
            for k,R in enumerate(relations):
                s=0
                for i in range(3):
                    s=add[s][mul[x[i]][R[3*i+j]]]
                linear[j][k]=s
        partial = [[[mul[t][z] for z in line] for t in range(q)] for line in linear]
        for a,b,c in product(range(q),repeat=3):
            u,vv,w = partial[0][a],partial[1][b],partial[2][c]
            z = encode([add[add[u[i]][vv[i]]][w[i]] for i in range(5)],q)
            seen[z]=1
    missed = len(seen)-sum(seen)
    expected=q*(q-1)*(q**3-q*q-q-1)//2
    print(f'q={q}: polynomial={K.poly}; quotient={q**5}; missed={missed}; predicted={expected}',flush=True)
    assert missed==expected


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('orders',nargs='*',type=int,default=[2,3,4,5,7,8,9,11])
    args=parser.parse_args()
    for q in args.orders:
        p=next(d for d in range(2,q+1) if q%d==0)
        e=0
        n=q
        while n%p==0:
            n//=p;e+=1
        assert n==1
        check(p,e)
    print('PASS: all exact quotient censuses')
