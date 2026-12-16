#!/usr/bin/env python3
"""Independent exact torus tests for odd-cycle affine parity colorings.

Six-cycles are found as pairs of internally disjoint three-edge paths,
not by six-cycle DFS or interval-span conditions.
Forest tests construct full colored torus graphs.
"""
from itertools import combinations_with_replacement
from math import gcd
from functools import reduce
from collections import defaultdict


def expected(m, coeffs):
    n = len(coeffs)
    if n == 1:
        return False
    if m == 3 or 0 in coeffs:
        return True
    g = reduce(gcd, (m, *coeffs))
    M = m // g
    a = sorted(x // g if x // g % 2 else M - x // g for x in coeffs)
    return (2*a[-1] + a[-2] > 2*M-1 or
            (n >= 3 and (a[-1] + a[-3] > M-1 or
                         any(a[i] < a[i-1] + a[i-2] + 1 for i in range(2,n)))))


def path_pairs(m, coeffs, b=0):
    """Kernel translations permit one starting vertex per reachable residue.

    All signed displacement vectors are tracked modulo the original m,
    handling winding and proper-gcd coefficients without shortcuts.
    """
    n = len(coeffs)
    z = (0,)*n
    g = reduce(gcd, (m, *coeffs))
    moves = [(i, s, s*coeffs[i]) for i in range(n) for s in (-1,1)]
    for r in range(b % g, m, g):
        target = r % 2
        bins = defaultdict(list)
        def visit(v, res, hist):
            if len(hist) == 4:
                internal = frozenset(hist[1:3])
                for other in bins[v]:
                    if not internal & other:
                        return True
                bins[v].append(internal)
                return False
            for i,s,a in moves:
                u = v[:i] + ((v[i]+s)%m,) + v[i+1:]
                q = (res+a)%m
                if u not in hist and q%2 == target and visit(u,q,hist+(u,)):
                    return True
            return False
        if visit(z,r,(z,)):
            return True
    return False


def actual_forest(m, coeffs, b=0):
    n = len(coeffs)
    N = m**n
    p = list(range(N))
    def root(x):
        while p[x] != x:
            p[x] = p[p[x]]
            x = p[x]
        return x
    C = [0]*N
    for x in range(N):
        q=x; r=b
        for a in coeffs:
            r += a*(q % m)
            q //= m
        C[x] = (r % m) % 2
    for x in range(N):
        stride = 1
        for a in coeffs:
            y = x + stride if (x//stride)%m < m-1 else x - (m-1)*stride
            if C[x] == C[y]:
                u,v = root(x),root(y)
                if u==v:
                    return False
                p[u]=v
            stride *= m
    return True


def quotient_forest(m, coeffs, b=0):
    # Labeled edges in the original residue graph, including parallel
    # edges and loops. Only the reachable affine coset is represented.
    g = reduce(gcd, (m,*coeffs))
    vertices = range(b%g,m,g)
    p = {r:r for r in vertices}
    def root(x):
        while p[x]!=x:
            p[x] = p[p[x]]
            x=p[x]
        return x
    for r in vertices:
        for a in coeffs:
            s=(r+a)%m
            if r%2==s%2:
                u,v=root(r),root(s)
                if u==v:
                    return False
                p[u]=v
    return True


def main():
    cases=forest_cases=0
    for m in range(3,18,2):
        for n in range(1,6 if m<=9 else 5):
            for coeffs in combinations_with_replacement([0,*range(1,m,2)],n):
                g=reduce(gcd,(m,*coeffs))
                for b in sorted({0,1%g,g-1}):
                    a=path_pairs(m,coeffs,b)
                    e=expected(m,coeffs)
                    assert a==e,(m,coeffs,b,a,e)
                    cases+=1
                    if m**n<=1000:
                        f=actual_forest(m,coeffs,b)
                        q=quotient_forest(m,coeffs,b)
                        assert f==q,(m,coeffs,b,f,q)
                        forest_cases+=1
    print('independent exact C6 disjoint-path cases:',cases)
    print('full-torus forest vs labeled residue cases:',forest_cases)
    print('PASS')


if __name__=='__main__':
    main()
