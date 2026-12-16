#!/usr/bin/env python3
"""Exact polynomial corner certificate over Q (no numerical root calculations)."""
import sympy as sp
from functools import reduce
from itertools import pairwise
T = sp.Symbol('T')

def poly(x):
    return sp.Poly(x, T, domain=sp.QQ)

def sub(u,v):
    return (u[0]-v[0], u[1]-v[1])

def det(u,v):
    return u[0]*v[1]-u[1]*v[0]

def corner_criterion(points):
    """Returns d, M, monic G. Applicable if evaluated polygon is strictly convex."""
    points = tuple(tuple(map(poly, p)) for p in points)
    if len(points) != 4:
        raise ValueError('four vertices required')
    ds = tuple(det(sub(points[(i+1)%4],points[i]),
                   sub(points[(i-1)%4],points[i])) for i in range(4))
    if any(p.is_zero for p in ds):
        raise ValueError('identically zero corner determinant')
    d = max(p.degree() for v in points for p in v if not p.is_zero)
    adj = tuple(pairwise(ds + ds[:1]))
    M = max(min(p.degree(),q.degree()) for p,q in adj)
    G = reduce(lambda p,q: p.gcd(q), (p.lcm(q) for p,q in adj)).monic()
    return d,M,G

def family(d,a):
    A = 1+T**d
    C = 1+T**(d-a)
    H = T**a
    return ((0,0),(A,0),(A+1,H*C),(0,H*(C+1)))

if __name__ == '__main__':
    count=0
    for d in range(1,21):
        for a in range(d):
            coord,M,G = corner_criterion(family(d,a))
            assert (coord,M,G)==(d,2*d,poly(T**a)),(d,a,coord,M,G)
            assert M>coord+G.degree()
            count+=1
    assert corner_criterion(((0,0),(T,0),(T,1),(0,1))) == (1,1,poly(T))
    print(f'{count} exact symbolic family instances passed; rectangle non-obstruction control passed')
