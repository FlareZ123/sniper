#!/usr/bin/env python3
"""Independent exact regression for origin-anchored rank-two IE.
Tests compare to quotient-image cardinality, not to the full IE algorithm.
"""
from itertools import combinations
from math import comb, gcd
from random import Random


def comps(h, k):
    if k == 1:
        yield (h,)
    else:
        for a in range(h + 1):
            for tail in comps(h - a, k - 1):
                yield (a,) + tail


def full(z):
    return (-sum(z),) + tuple(z)


def weight(d):
    return sum(max(0, x) for x in d)


def det(p, q):
    return p[0] * q[1] - p[1] * q[0]


def minors(u, v):
    return [(u[i]*v[j]-u[j]*v[i], i, j)
            for i, j in combinations(range(len(u)), 2)]


def anchored_deficit(u, v, h):
    n = len(u)
    D, i, j = max(minors(u, v), key=lambda m: abs(m[0]))
    if not D:
        raise ValueError('dependent')
    R = h * (abs(v[i]) + abs(v[j])) // abs(D)
    S = h * (abs(u[i]) + abs(u[j])) // abs(D)
    C = {}
    for a in range(-R, R + 1):
        for b in range(-S, S + 1):
            if not (a or b):
                continue
            d = full(tuple(a*x+b*y for x,y in zip(u,v)))
            if next(x for x in d if x) > 0 and weight(d) <= h:
                C[a,b] = tuple(max(x,0) for x in d)
    def size(*ps):
        m = sum(map(max, zip(*(C[p] for p in ps))))
        return comb(h-m+n,n) if m <= h else 0
    total = sum(size(p) for p in C if gcd(*p) == 1)
    triangles = quads = 0
    for p,q in combinations(C,2):
        if abs(det(p,q)) != 1:
            continue
        total -= size(p,q)
        triangles += 1
        r = (p[0]+q[0],p[1]+q[1])
        if r in C:
            total += size(p,q,r)
            quads += 1
    return total, (len(C),triangles,quads)


def quotient_deficit(u,v,h):
    """For a saturated row pair, rational quotient equals integer quotient."""
    n=len(u)
    mm=minors(u,v)
    assert gcd(*(a for a,_,_ in mm)) == 1
    D,i,j=max(mm,key=lambda m:abs(m[0]))
    others=[k for k in range(n) if k not in (i,j)]
    labels=set()
    for c in comps(h,n+1):
        x=c[1:]
        a=v[j]*x[i]-v[i]*x[j]
        b=u[i]*x[j]-u[j]*x[i]
        labels.add(tuple(D*x[k]-a*u[k]-b*v[k] for k in others))
    return comb(h+n,n)-len(labels)


def main():
    rng=Random(90261211)
    tested=0
    total=[0,0,0]
    for n in range(3,8):
        for h in range(2,10):
            fixtures=[((1,0)+(0,)*(n-2),(0,1)+(0,)*(n-2))]
            while len(fixtures)<26:
                u=tuple(rng.randint(-3,3) for _ in range(n))
                v=tuple(rng.randint(-3,3) for _ in range(n))
                if gcd(*(a for a,_,_ in minors(u,v))) == 1:
                    fixtures.append((u,v))
            for u,v in fixtures:
                d,stats=anchored_deficit(u,v,h)
                d2=quotient_deficit(u,v,h)
                assert d == d2, (n,h,u,v,d,d2)
                tested+=1
                total=[a+b for a,b in zip(total,stats)]
    print(f'PASS {tested} independent quotient comparisons; retained points/triangles/parallelograms {total}')

if __name__ == '__main__':
    main()
