#!/usr/bin/env python3
"""Exact small-prime classification for fixed-slope unit targets.

Uses only integer arithmetic. The analytic proof handles p>=113 and r>=5,
and p=2 mod 3, p>=7 (r=6) or p>=5 (r=5).
Every weight vector is normalized by an invertible cube and permutation.
Every nonconstant isotropic intercept direction is normalized by translation
and nonzero scaling; L and Q eliminate the last two coordinates exactly.
"""
from itertools import combinations_with_replacement, product
from math import isqrt


def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))


def profiles(p, r, cubes):
    """All ordered normalized profiles: w0=1, others sorted, sum=0."""
    cube_set = set(cubes)
    for middle in combinations_with_replacement(cubes, r - 2):
        last = (-1 - sum(middle)) % p
        if last in cube_set and last >= middle[-1]:
            yield (1,) + middle + (last,)


def images(p, w, cubes, squares, inv):
    """Unit values achievable by nonsingular normalized directions.

    In r=5, add the cube of the free nonunit intercept. In r=6 there
    is no free intercept. Early exit only once ALL units are attained.
    """
    r = len(w)
    goal = set(range(1, p))
    reach = []
    for f in range(p):
        active = {f*c % p for c in cubes}
        if r == 5:
            vals = {(a + b) % p for a in active for b in (0, *cubes)}
        else:
            vals = active
        reach.append(vals - {0})
    seen = set()
    count = 0
    for j in range(1, r):
        order = [0, j] + [i for i in range(1, r) if i != j]
        u = [w[i] for i in order]
        a, b = u[-2:]
        A = a*(a+b) % p
        for xs in product(range(p), repeat=r-4):
            T = -(u[1] + sum(v*x for v,x in zip(u[2:-2],xs))) % p
            U = -(u[1] + sum(v*x*x for v,x in zip(u[2:-2],xs))) % p
            # a*y+b*z=T, a*y^2+b*z^2=U iff
            # a(a+b)y^2 - 2aTy + T^2-bU=0, z=(T-ay)/b.
            B = -2*a*T % p
            D = (T*T-b*U) % p
            if A:
                ys = [(-B+s)*inv[2*A % p] % p
                      for s in squares[(B*B-4*A*D) % p]]
            elif B:
                ys = [-D*inv[B] % p]
            elif D:
                ys = []
            else:
                ys = range(p)
            V = (u[1] + sum(v*x*x*x for v,x in zip(u[2:-2],xs))) % p
            for y in ys:
                z = (T-a*y)*inv[b] % p
                # independent direct check of equations in each emitted point
                x = (0,1)+xs+(y,z)
                assert sum(v*t for v,t in zip(u,x)) % p == 0
                assert sum(v*t*t for v,t in zip(u,x)) % p == 0
                F = (V+a*y*y*y+b*z*z*z) % p
                assert F == sum(v*t*t*t for v,t in zip(u,x)) % p
                count += 1
                seen.update(reach[F])
                if seen == goal:
                    return seen, count
    return seen, count


def main():
    total_profiles = total_points = 0
    exceptions = []
    for p in range(5,113):
        if not prime(p) or (p != 5 and p % 3 != 1):
            continue
        cubes = sorted({pow(x,3,p) for x in range(1,p)})
        squares = [[] for _ in range(p)]
        for z in range(p):
            squares[z*z % p].append(z)
        inv = [None] + [pow(x,-1,p) for x in range(1,p)]
        for r in (5,6):
            count = points = 0
            bad = []
            for w in profiles(p,r,cubes):
                assert len(w) == r and sum(w) % p == 0
                seen, q = images(p,w,cubes,squares,inv)
                count += 1
                points += q
                if len(seen) != p-1:
                    missing = tuple(sorted(set(range(1,p))-seen))
                    bad.append((w,missing))
                    exceptions.append((p,r,w,missing))
            total_profiles += count
            total_points += points
            print(f'p={p:3d} r={r} profiles={count:5d} directions={points:6d} exceptions={len(bad)}')
            for w,missing in bad:
                print('  ',w,'missing',missing)
    assert exceptions == [(13,6,(1,1,1,1,1,8),(1,5,8,12)),
                          (13,6,(1,5,5,5,5,5),(1,5,8,12))]
    print(f'PASS: {total_profiles} normalized profiles, {total_points} directions; two equivalent exceptions.')


if __name__ == '__main__':
    main()
