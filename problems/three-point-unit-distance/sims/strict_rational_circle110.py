#!/usr/bin/env python3
"""Exact small-instance regressions for the strict rational spherical lift.
Not a substitute for the finite polynomial-avoidance proof.
Run with Python 3 and only the standard library.
"""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from random import Random


def sub(x, y): return tuple(a-b for a,b in zip(x,y))
def add(x, y): return tuple(a+b for a,b in zip(x,y))
def scale(k, x): return tuple(k*a for a in x)
def norm2(x): return sum(a*a for a in x)
def dist2(x, y): return norm2(sub(x,y))


def transform(X, C, o):
    p = [dist2(x,o) for x in X]
    w = [dist2(a,o)-r2 for a,r2 in C]
    if not all(p+w): return None
    Y = [scale(1/d,sub(x,o)) for x,d in zip(X,p)]
    D = [(scale(1/d,sub(a,o)),r2/d**2) for (a,r2),d in zip(C,w)]
    return Y,D


def lift(X, C, o, s):
    ans = transform(X,C,o)
    if ans is None: return None
    Y,D = ans
    A = []
    B = []
    for x,y in Y:
        t = s*s*(x*x+y*y)
        A.append((2*s*x/(1+t),2*s*y/(1+t),(t-1)/(1+t)))
    for (a,b),r2 in D:
        w = a*a+b*b-r2
        n = (-2*s*a,-2*s*b,1-s*s*w)
        d = 1+s*s*w
        if d<=0: return None
        B.append(scale(-2*d/norm2(n),n))
    return A,B


def verify(X, C, A, B):
    P = A+B
    n = len(P)
    m = len(A)
    if len(set(P)) != n: return None
    pairs = {}
    nonunit = set()
    e = 0
    for i,j in combinations(range(n),2):
        d = dist2(P[i],P[j])
        pairs[i,j] = d
        expected = i<m<=j and dist2(X[i],C[j-m][0])==C[j-m][1]
        if (d==1) != expected: return None
        if d==1: e+=1
        elif d in nonunit: return None
        else: nonunit.add(d)
    sums = [add(P[i],P[j]) for i,j in combinations_with_replacement(range(n),2)]
    if len(set(sums))!=len(sums): return None
    # For distinct points, squared circumdiameter 1 is the polynomial equality below;
    # if collinear the area denominator vanishes while abc>0, so no false positive.
    for i,j,k in combinations(range(n),3):
        a,b,c = pairs[i,j],pairs[i,k],pairs[j,k]
        if 4*a*b*(1-c)==(a+b-c)**2: return None
    return e


def grid(k):
    X = [(F(x),F(y)) for x in range(1,k+1) for y in range(1,2*k*k+1)]
    # Invert the standard grid and its lines about the origin.
    X = [scale(1/norm2(x),x) for x in X]
    C = [((F(-a,2*b),F(1,2*b)),F(a*a+1,4*b*b))
         for a in range(1,k+1) for b in range(1,k*k+1)]
    return X,C


def pencil():
    # Same center, collinear lifted triple, intersecting and tangent circles,
    # points on both, points nonincident, and collinear input points.
    X = [(F(x),F(y)) for x,y in [(0,0),(1,0),(2,0),(3,0),(0,1),(0,2),(1,1),(2,1)]]
    C = [((F(a),F(b)),F(r)) for a,b,r in [(0,0,1),(0,0,4),(0,0,9),
              (1,0,1),(2,0,1),(3,0,1),(1,1,2),(0,1,1)]]
    return X,C


def main():
    rng = Random(110)
    for name,(X,C) in [('pencil',pencil()),('grid2',grid(2)),('grid3',grid(3))]:
        for trial in range(100):
            o = (F(rng.randrange(-50,51)),F(rng.randrange(-50,51)))
            s = F(1,2**(12+trial//10))
            L=lift(X,C,o,s)
            if L is None: continue
            e=verify(X,C,*L)
            if e is not None:
                print(name,len(X)+len(C),e,'inversion',o,'scale',s,'trial',trial)
                break
        else: raise AssertionError('no exact witness in regression '+name)
    print('PASS: exact incidence, all nonunit distances distinct, all pair sums distinct, no diameter-one triple')

if __name__=='__main__': main()
