"""Exhaustive literal packing on truncated independent abstract label capacities.
The labels have disjoint variables; a high factor of type i consumes one unit
of capacity i. The pure full support consumes none. No formula is used in
recursive packing. Run: python check_complement_four36.py
"""
from functools import lru_cache
from itertools import product

@lru_cache(None)
def pack(u, a):
    n = len(u)
    best = 0
    for i in range(n):
        if u[i] >= 2:
            v = list(u); v[i] -= 2
            best = max(best, 1 + pack(tuple(v), a))
    if all(u):
        best = max(best, 1 + pack(tuple(v-1 for v in u), a))
    for i in range(n):
        if a[i] and all(u[j] for j in range(n) if j != i):
            c = list(a); c[i] -= 1
            v = tuple(u[j] - (j != i) for j in range(n))
            best = max(best, 1 + pack(v, tuple(c)))
    return best

def expected(u, a):
    q = sum(v//2 for v in u)
    even = [i for i,v in enumerate(u) if v%2 == 0]
    return q + int(not even or (len(even)==1 and a[even[0]]>0))

def check(n, u_max, a_max):
    count = 0
    for u in product(range(u_max+1), repeat=n):
        for a in product(range(a_max+1), repeat=n):
            assert pack(u,a) == expected(u,a), (u,a,pack(u,a),expected(u,a))
            count += 1
    pack.cache_clear()
    return count

if __name__ == '__main__':
    print('n=4:', check(4,5,2), 'packing states PASS')
    print('n=5:', check(5,3,1), 'packing states PASS')
