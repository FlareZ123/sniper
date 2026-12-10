#!/usr/bin/env python3
"""Finite cyclic regressions for joint pairwise independence and hole replication.

The continuous torus proofs do not depend on these tests. Prime cyclic groups
model the two-output independence when the integer-time difference is nonzero
modulo the group order. Distances and event counts below are exact integers.
"""
from itertools import combinations
from random import Random


def cyclic_distance(x, y, m):
    z = (x-y) % m
    return min(z, m-z)


def pairwise_independence():
    checks = 0
    for p in (2, 3, 5, 7, 11, 13, 17):
        for u, v in combinations(range(p), 2):
            outputs = [((x-u*t) % p, (x-v*t) % p)
                       for t in range(p) for x in range(p)]
            assert len(set(outputs)) == p*p
            A = {0, 1 % p, 3 % p}
            B = {1 % p, 2 % p, 5 % p}
            assert sum(y in A and z in B for y, z in outputs) == len(A)*len(B)
            checks += 1
    return checks


def no_hit_second_moment():
    rng = Random(20261210)
    checks = 0
    for p in (3, 5, 7, 11, 17, 23):
        for _ in range(60):
            n = rng.randrange(1, p+1)
            times = rng.sample(range(p), n)
            targets = [{x for x in range(p) if rng.randrange(2)} for _ in times]
            counts = [sum((x-t*theta) % p in A for t, A in zip(times, targets))
                      for theta in range(p) for x in range(p)]
            a = sum(map(len, targets))
            var_num = sum(len(A)*(p-len(A)) for A in targets)
            # E S = a/p; E S^2 = (a^2+var_num)/p^2.
            assert sum(counts) == p*a
            assert sum(k*k for k in counts) == a*a+var_num
            # Chebyshev: (# no hits)/p^2 <= var_num/a^2.
            if a:
                assert counts.count(0)*a*a <= p*p*var_num
            checks += 1
    return checks


def hole_replication():
    rng = Random(92317)
    checks = separated = 0
    for p in (13, 17, 23, 31, 43, 61):
        for _ in range(100):
            n = rng.randrange(4, min(p, 14)+1)
            m = n//2
            theta = rng.randrange(p)
            K = set(rng.sample(range(p), rng.randrange(1, min(p, 5)+1)))
            P = { (k+j*theta)%p for k in K for j in range(n) }
            Q = { (k+j*theta)%p for k in K for j in range(m) }
            D = [min(cyclic_distance(x,y,p) for y in P) for x in range(p)]
            E = [min(cyclic_distance(x,y,p) for y in Q) for x in range(p)]
            x = max(range(p), key=D.__getitem__)
            r = D[x]//2
            centers = [(x-h*theta)%p for h in range(n-m+1)]
            assert all(E[z]>=D[x] for z in centers)
            checks += 1
            if r>=1 and all(cyclic_distance(i*theta,0,p)>=2*r for i in range(1,n+1)):
                balls = [{y for y in range(p) if cyclic_distance(y,z,p)<r} for z in centers]
                assert len(set().union(*balls)) == (n-m+1)*(2*r-1)
                assert all(E[y]>r for B in balls for y in B)
                separated += 1
    return checks, separated


if __name__ == '__main__':
    print('prime cyclic independence checks:', pairwise_independence())
    print('varying-target second moments:', no_hit_second_moment())
    print('hole replications, separated positive-radius cases:', *hole_replication())
    print('PASS')
