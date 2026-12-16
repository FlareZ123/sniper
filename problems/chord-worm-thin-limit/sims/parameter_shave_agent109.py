#!/usr/bin/env python3
"""Exact coefficient proof for the asymmetric endpoint-shaving theorem.
Uses integer homogeneous polynomials and longest-edge bisection. No numerical
optimization or nonstandard libraries. Adapted from A98's polygon_check.py;
adds rational domain / active-line interval pruning. See the manuscript.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations
from math import comb, gcd, lcm

DIMS = 5
DEG = 6
ZERO = (0,) * DIMS
H = F(5671, 20000)
LOW=F(2765,10000)
CUT=F(105,1000)
N = 16


def add(*ps):
    z = defaultdict(int)
    for p in ps:
        for k, v in p.items():
            z[k] += v
    return {k: v for k, v in z.items() if v}


def scale(p, c):
    return {k: v*c for k, v in p.items() if v*c}


def mul(*ps):
    z = {ZERO: 1}
    for p in ps:
        t = defaultdict(int)
        for a, v in z.items():
            for b, w in p.items():
                t[tuple(x+y for x, y in zip(a, b))] += v*w
        z = {k: v for k, v in t.items() if v}
    return z


def split(p, i, j):
    """Child replacing vertex j by midpoint of i,j, scale by 2**DEG."""
    out = defaultdict(int)
    for a, c in p.items():
        for k in range(a[i]+1):
            b = list(a)
            b[i] -= k
            b[j] += k
            out[tuple(b)] += c*comb(a[i], k)*2**(DEG-a[j]-k)
    out = {k: v for k, v in out.items() if v}
    if not out:
        return out
    g = gcd(*out.values())
    return {k: v//g for k, v in out.items()} if g > 1 else out


def active_intervals(lines):
    """For each affine line, exact interval of minimum in the envelope."""
    result = []
    for a, b in lines:
        lo, hi = F(0), F(1)
        for c, d in lines:
            # a + b*x <= c + d*x
            if b > d:
                hi = min(hi, (c-a)/(b-d))
            elif b < d:
                lo = max(lo, (c-a)/(b-d))
            elif a > c:
                lo, hi = F(1), F(0)
        result.append((lo, hi))
    return result


def intersects(V, den, u_range, v_range, case):
    def meets_interval(coord, interval):
        lo, hi = interval
        return (lo <= hi and min(w[coord] for w in V)*hi.denominator <= den*hi.numerator
                and max(w[coord] for w in V)*lo.denominator >= den*lo.numerator)
    if case == 'end':
        if min(w[1] for w in V)*CUT.denominator > den*CUT.numerator:
            return False
    elif case == 'half':
        if 2*max(w[0]+w[2] for w in V) < den:
            return False
    else:
        raise ValueError(case)
    return meets_interval(1, u_range) and meets_interval(0, v_range)


def cert(poly, u_range, v_range, case, maxnodes=1000000):
    V = tuple(tuple(int(i == j) for j in range(DIMS)) for i in range(DIMS))
    stack = [(poly, V, 0)]
    nodes = leaves = skipped = maxd = 0
    while stack:
        p, V, depth = stack.pop()
        nodes += 1
        if not intersects(V, 2**depth, u_range, v_range, case):
            skipped += 1
            continue
        if all(c >= 0 for c in p.values()):
            leaves += 1
            maxd = max(maxd, depth)
            continue
        assert nodes < maxnodes and depth < 75, (case, nodes, depth, min(p.values()), V)
        i, j = max(combinations(range(DIMS), 2),
                   key=lambda ij: sum((a-b)**2 for a, b in zip(V[ij[0]], V[ij[1]])))
        V2 = tuple(tuple(2*a for a in v) for v in V)
        mid = tuple(a+b for a, b in zip(V[i], V[j]))
        A, B = list(V2), list(V2)
        A[j], B[i] = mid, mid
        stack.append((split(p, j, i), tuple(B), depth+1))
        stack.append((split(p, i, j), tuple(A), depth+1))
    assert nodes == 2*(leaves+skipped)-1
    return leaves, skipped, maxd


def build(h, lines):
    z = [{tuple(int(i == j) for j in range(DIMS)): 1} for i in range(DIMS)]
    v, u, pv, ru, q = z
    S = add(*z)
    p, r = add(v, pv), add(u, ru)
    A, B = add(S, scale(u, -1)), add(S, scale(v, -1))
    M = add(mul(q, add(S, scale(q, -1)), A, B),
            mul(p, add(p, scale(q, 2)), u, B),
            mul(r, add(r, scale(q, 2)), v, A), scale(mul(p, r, u, v), -2))
    MAB = mul(M, A, B)
    for i, (hi, mi) in enumerate(lines):
        for j, (hj, mj) in enumerate(lines):
            D = lcm((2*h).denominator, (hi-h).denominator, mi.denominator,
                    (hj-h).denominator, mj.denominator)
            Npoly = add(scale(mul(A, B, S), int(2*h*D)),
                        mul(p, add(scale(S, int((hi-h)*D)), scale(u, int(mi*D))), B),
                        mul(r, add(scale(S, int((hj-h)*D)), scale(v, int(mj*D))), A))
            P = add(mul(Npoly, Npoly), scale(MAB, -D*D))
            assert all(sum(a) == DEG for a in P)
            yield i, j, P


def run():
    hs = [H+(F(1, 2)-H)*i/N for i in range(N+1)]
    left = [(x, 1/(4*x)-x) for x in hs]
    U = left+[(a+b, -b) for a, b in left[:-1]]
    xs = [F(0)]+[(b[0]-a[0])/(a[1]-b[1]) for a, b in zip(left, left[1:])]+[F(1, 2)]
    assert all(a < b for a, b in zip(xs, xs[1:]))
    assert CUT < xs[1]
    base_area = 2*sum(a*(d-c)+m*(d*d-c*c)/2 for (a, m), c, d in zip(left, xs, xs[1:]))
    shaved_area=base_area-(H-LOW)*CUT/2
    old_area=base_area-(H-F(277,1000))*F(1,10)/2
    assert (H-LOW)*CUT/2==F(2961,8000000)
    assert old_area-shaved_area==F(341,8000000)
    assert shaved_area<old_area<F(209,500)
    assert shaved_area < F(209, 500)  # .418 exactly
    slope = left[0][1]+(H-LOW)/CUT
    # New line >= tangent to sqrt{x(1-x)} with endpoint LOW.
    assert LOW > F(1, 4) and slope >= 1/(4*LOW)-LOW
    new = (LOW, slope)
    lines = U+[new, (LOW+slope, -slope)]
    intervals = active_intervals(lines)
    # Active exactly in the desired shaved region for the two new lines.
    assert intervals[-2] == (F(0), CUT) and intervals[-1] == (1-CUT, F(1))
    print('base area',float(base_area),'new shaved area',float(shaved_area),flush=True)
    print('exact saving',(H-LOW)*CUT/2,'improvement over A36',old_area-shaved_area,flush=True)
    counters = {case: [0, 0, 0, 0] for case in ('end', 'half')}
    for i, j, P in build(LOW, lines):
        ui, vi = intervals[i], intervals[j]
        if ui[0] > ui[1] or vi[0] > vi[1]:
            continue
        for case in ('end', 'half'):
            if case == 'end' and ui[0] > CUT:
                continue
            l, s, d = cert(P, ui, vi, case)
            ctr = counters[case]
            ctr[0] += 1
            ctr[1] += l
            ctr[2] += s
            ctr[3] = max(ctr[3], d)
            if (l > 100 or d > 20):
                print(case, i, j, l, s, d, flush=True)
    for case, (polys, leaves, skipped, depth) in counters.items():
        print('PASS', case, polys, 'polynomials', leaves, 'proved leaves', skipped,
              'out-of-domain leaves', 'max depth', depth, flush=True)


if __name__ == '__main__':
    run()
