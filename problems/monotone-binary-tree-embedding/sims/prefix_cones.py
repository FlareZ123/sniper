#!/usr/bin/env python3
"""Exact prefix-cone capacities for monotone complete binary-tree embeddings."""
from functools import lru_cache
from math import comb

@lru_cache(None)
def poly(t):
    if t == 0:
        return (1,)
    p = poly(t - 1)
    e = len(p) - 1
    q = [comb(e + 1, i) - (p[i-1] if i else 0)
         for i in range(e + 2)]
    ans = tuple(comb(2*e + 2, k) -
                sum(q[i]*q[k-i] for i in
                    range(max(0, k-len(q)+1), min(k+1,len(q))))
                for k in range(2*e+3))
    assert min(ans) >= 0
    return ans

def max_prefix(n, d):
    return min(d, (n + 2).bit_length() - 2)

def tail(n, d):
    return sum(comb(n,k) for k in range(max(0,d), n+1))

def cone(n, d, t=None, oriented=False):
    if t is None:
        t = max_prefix(n,d)
    p = poly(t)
    m = n-len(p)+1
    assert 0 <= t <= d and m >= 0
    a = [comb(m,i) for i in range(m+1)]
    if not oriented:
        a.append(0)
        for i in range(m-1,-1,-1):
            a[i] += a[i+1]
        return sum(c*a[max(0,min(m+1,d-j))] for j,c in enumerate(p))
    return sum(c*a[d-j] for j,c in enumerate(p) if 0 <= d-j <= m)

def leaf_min(d):
    n = d
    while tail(n,d) < 1<<d:
        n += 1
    return n

def lower(d, oriented=False):
    n = leaf_min(d)
    while cone(n,d,oriented=oriented) < 1<<d:
        n += 1
    return n

if __name__ == '__main__':
    expected = [
        (14,19,3,16664,15512,15830),
        (17,23,3,145499,134760,137952),
        (20,27,3,1285624,1186344,1217218),
        (27,36,4,135142796,124486956,128087064),
        (50,66,5,1227901991526976,1124390677464844,1162697477812167),
    ]
    for d,n,t,T,C,C1 in expected:
        assert leaf_min(d) == n
        assert max_prefix(n,d) == t
        assert tail(n,d) == T
        assert cone(n,d,t) == C
        assert cone(n,d,1) == C1
        print(d,n,t,T,C,1<<d)
    assert [lower(d) for d in (14,27,50)] == [20,37,67]
    print('PASS: exact prefix-cone table and lower bounds')
