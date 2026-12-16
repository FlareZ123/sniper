#!/usr/bin/env python3
"""Exact angular enumeration and rotation-identity diagnostics; no CAD dependency."""
from bisect import bisect_left, bisect_right
from fractions import Fraction as F
from functools import total_ordering
from itertools import product
import random


def cross(u, v):
    return u[0]*v[1]-u[1]*v[0]


def dot(u, v):
    return u[0]*v[0]+u[1]*v[1]


def sub(u, v):
    return u[0]-v[0], u[1]-v[1]


def cmul(u, v):
    return u[0]*v[0]-u[1]*v[1], u[0]*v[1]+u[1]*v[0]


def half(u):
    return int(u[1] < 0 or (u[1] == 0 and u[0] < 0))


def angle_lt(u, v):
    return half(u) < half(v) if half(u) != half(v) else cross(u, v) > 0


def angle_eq(u, v):
    return cross(u, v) == 0 and dot(u, v) > 0


@total_ordering
class Angle:
    """arg(z) in [0,2pi), plus 2pi*k. Nonzero rational z needn't be unit."""
    def __init__(self, z=(1, 0), k=0):
        assert z != (0, 0)
        self.z, self.k = z, k

    def __eq__(self, other):
        return self.k == other.k and angle_eq(self.z, other.z)

    def __lt__(self, other):
        return self.k < other.k if self.k != other.k else angle_lt(self.z, other.z)

    def __add__(self, other):
        z = cmul(self.z, other.z)
        return Angle(z, self.k+other.k+int(angle_lt(z, self.z)))

    def __neg__(self):
        return Angle((self.z[0], -self.z[1]), -self.k-int(not angle_eq(self.z, (1, 0))))

    def __sub__(self, other):
        return self + (-other)

    def lift(self, k):
        return Angle(self.z, self.k+k)


ZERO, PI, TAU = Angle(), Angle((-1, 0)), Angle(k=1)


def hull(points):
    pts = sorted(set(points))
    def chain(seq):
        out = []
        for p in seq:
            while len(out) >= 2 and cross(sub(out[-1], out[-2]), sub(p, out[-1])) <= 0:
                out.pop()
            out.append(p)
        return out
    return chain(pts)[:-1]+chain(reversed(pts))[:-1] if len(pts) > 1 else pts


def cones(poly):
    """Sorted CLOSED angular intervals in [0,2pi], tagged by support vertex."""
    h = len(poly)
    normals = []
    for i, p in enumerate(poly):
        dx, dy = sub(poly[(i+1)%h], p)
        normals.append(Angle((dy, -dx)))
    intervals = []
    for i in range(h):
        left, right = normals[i-1], normals[i]
        if right < left:
            intervals.extend([(ZERO, right, i), (left, TAU, i)])
        else:
            intervals.append((left, right, i))
            if left == ZERO:
                intervals.append((TAU, TAU, i))
            if right == ZERO:
                intervals.append((ZERO, ZERO, i))
    # Endpoint copies at 0/2pi are intentional, including singleton intervals.
    return normals, sorted(intervals, key=lambda a: (a[0], a[1], a[2]))


def lifted(intervals):
    # theta4=theta1+theta3-theta2+pi lies in [-pi,5pi].
    out = [(lo.lift(k), hi.lift(k), i) for k in range(-1, 3) for lo, hi, i in intervals]
    return sorted(out, key=lambda a: (a[0], a[1], a[2]))


def triples(poly, edge, brute=False):
    normals, intervals = cones(poly)
    first = normals[edge]
    fourth = lifted(intervals)
    starts = [lo for lo, hi, i in fourth]
    ends = [hi for lo, hi, i in fourth]
    assert all(ends[i] <= ends[i+1] for i in range(len(ends)-1))
    ans = set()
    for (lo2, hi2, i), (lo3, hi3, j) in product(intervals, repeat=2):
        lo = first+lo3-hi2+PI
        hi = first+hi3-lo2+PI
        if brute:
            hits = [(a,b,k) for a,b,k in fourth if a <= hi and lo <= b]
        else:
            hits = fourth[bisect_left(ends, lo):bisect_right(starts, hi)]
        ans.update((i,j,k) for a,b,k in hits)
    return ans


def unit(t):
    return (1-t*t)/(1+t*t), 2*t/(1+t*t)


def rotation_identity(ts, ratio):
    z = [(F(1), F(0))]+[unit(t) for t in ts]+[(F(-1), F(0))]
    sn = [cross(z[i], z[i+1]) for i in range(4)]
    cs = [dot(z[i], z[i+1]) for i in range(4)]
    assert all(s > 0 for s in sn)
    length = [2*s for s in sn]
    lam = ratio*min(length)**2
    a = [(l+(-1)**i*lam/l)/2 for i,l in enumerate(length)]
    b = [l-q for l,q in zip(length,a)]
    gap_s = [sn[i]*cs[(i+1)%4]+cs[i]*sn[(i+1)%4] for i in range(4)]
    gap_c = [cs[i]*cs[(i+1)%4]-sn[i]*sn[(i+1)%4] for i in range(4)]
    assert all(s > 0 for s in gap_s) and min(a+b) >= 0
    area = gap_s[0]*(length[0]*length[1]+length[2]*length[3])/2
    prod = length[0]*length[1]*length[2]*length[3]
    lhs = sum((gap_c[i]*(b[i]**2+a[(i+1)%4]**2)+2*b[i]*a[(i+1)%4])/gap_s[i] for i in range(4))
    cot = [c/s for c,s in zip(cs,sn)]
    rhs = 2*area+lam**2*area*(cot[0]+cot[2])*(cot[1]+cot[3])/(2*prod)
    assert lhs == rhs and rhs > 0


def main():
    rng = random.Random(518410)
    count = 0
    for _ in range(300):
        ts = sorted(set(F(rng.randint(1,100),rng.randint(1,100)) for _ in range(8)))
        if len(ts) >= 3:
            for ratio in [F(-1),F(-1,2),F(0),F(1,2),F(1)]:
                rotation_identity(sorted(rng.sample(ts,3)), ratio)
                count += 1
    cases = 0
    for pts in [[(0,0),(2,0),(2,3),(0,3)], [(0,0),(2,0),(3,1),(2,3),(0,2)]] + [[(rng.randrange(-20,21),rng.randrange(-20,21)) for _ in range(25)] for _ in range(100)]:
        poly = hull(pts)
        if len(poly) >= 4:
            for e in range(len(poly)):
                assert triples(poly,e) == triples(poly,e,brute=True)
                cases += 1
    print(f'PASS {count} exact rotation identities; {cases} angular enumeration comparisons')


if __name__ == '__main__':
    main()
