"""Independent exact enumeration of the m=6 skeleton; no external libraries."""
from itertools import combinations
from math import prod
from fractions import Fraction

def count(m):
    s = [m-2] + [m]*(m-2) + [m+2]
    edges = [(2*i, 2*i+1, z//2, False) for i,z in enumerate(s) for _ in range(2)]
    edges += [(2*i+1, 2*((i+1)%m), 1, True) for i in range(m)]
    A, B = [0]*(m+2), [0]*(m+2)
    for k in range(m+2):
        for deleted in combinations(range(3*m), k):
            d = set(deleted)
            roots = list(range(2*m))
            def find(x):
                while roots[x] != x:
                    x = roots[x]
                return x
            for i,(u,v,w,c) in enumerate(edges):
                if i not in d:
                    roots[find(u)] = find(v)
            if len({find(x) for x in range(2*m)}) == 1:
                (B if any(edges[i][3] for i in d) else A)[k] += prod(edges[i][2] for i in d)
    return A,B

if __name__ == '__main__':
    A,B = count(6)
    print('A:', A, '\nB:', B)
    ranks = [a+b for a,b in zip(A,B)]
    print('Ranks:', ranks)
    assert A == [1,36,592,5880,38016,156384,368064,373248]
    assert B == [0,6,216,3216,25344,111456,259200,248832]
    assert A[-1]+B[-2] == 632448 and max(ranks) == 627264
    for m in range(6,102,2):
        s = [m-2] + [m]*(m-2) + [m+2]
        P = prod(s)
        S = sum(Fraction(1,i) for i in s)
        T = sum(Fraction((i//2)**2,i) for i in s)
        Z = sum(Fraction((i//2)**2,i)*(1-S+Fraction(1,i)) for i in s)
        assert S == 1+Fraction(8,m*(m*m-4))
        assert T == Fraction(m*m,4)
        assert Z == Fraction(m,4)-Fraction(2*m,m*m-4) > 1
        assert all(1-S+Fraction(1,i)>=0 for i in s)
        assert P == (m*m-4)*m**(m-2)
    print('Exact m=6 enumeration and scalar diagnostics passed.')
