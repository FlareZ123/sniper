#!/usr/bin/env python3
"""Exact rational regression for the bent-cut central seam in Roldan Q10.2.

This checks the piecewise-reindexed row variables, the unique changed transverse
height, the flux rows immediately outside the seam, and the exact residual
corrections in the two seam equations. It is not a strip-contraction proof.
"""
from fractions import Fraction as Q
import random


def qdrop(q, j, i):
    return q[j][i] - q[j][i + 1]


def height(q, j, i):
    return q[j + 1][i] - q[j][i]


def hybrid_q(q, a, j, i):
    return q[j][i + 1] if j < a else q[j][i]


def hdrop(q, a, j, i):
    return hybrid_q(q, a, j, i) - hybrid_q(q, a, j, i + 1)


def hheight(q, a, j, i):
    return hybrid_q(q, a, j + 1, i) - hybrid_q(q, a, j, i)


def dval(d, a, j, i):
    return d[j][i + 1] if j < a else d[j][i]


def flux(q, d, j, i):
    return Q(d[j][i] + qdrop(q, j + 1, i) ** 2 + qdrop(q, j, i - 1) ** 2,
             2 * height(q, j, i))


def hflux(q, d, a, j, i):
    return Q(dval(d, a, j, i) + hdrop(q, a, j + 1, i) ** 2
             + hdrop(q, a, j, i - 1) ** 2, 2 * hheight(q, a, j, i))


def row_second(q, j, i):
    return q[j][i + 1] - 2 * q[j][i] + q[j][i - 1]


def hrow_second(q, a, j, i):
    return (hybrid_q(q, a, j, i + 1) - 2 * hybrid_q(q, a, j, i)
            + hybrid_q(q, a, j, i - 1))


def trans_second(q, j, i):
    return q[j + 1][i] - 2 * q[j][i] + q[j - 1][i]


def htrans_second(q, a, j, i):
    return (hybrid_q(q, a, j + 1, i) - 2 * hybrid_q(q, a, j, i)
            + hybrid_q(q, a, j - 1, i))


def residual(q, d, j, i, A):
    y, ym = height(q, j, i), height(q, j - 1, i)
    alpha = Q(A, 2 * y * ym)
    return (row_second(q, j, i) + alpha * trans_second(q, j, i)
            - (flux(q, d, j, i) - flux(q, d, j - 1, i)))


def alpha(q, j, i, A):
    return Q(A, 2 * height(q, j, i) * height(q, j - 1, i))


def check_averaged_row_identity(q, d, j, i, A):
    r0, r1 = residual(q, d, j, i, A), residual(q, d, j, i + 1, A)
    qbar = lambda k: Q(q[j][k] + q[j][k + 1], 2)
    longitudinal = qbar(i + 1) - 2 * qbar(i) + qbar(i - 1)
    w0, w1 = trans_second(q, j, i), trans_second(q, j, i + 1)
    abar = (alpha(q, j, i, A) + alpha(q, j, i + 1, A)) / 2
    fbar = (flux(q, d, j, i) - flux(q, d, j - 1, i)
            + flux(q, d, j, i + 1) - flux(q, d, j - 1, i + 1)) / 2
    covariance = (alpha(q, j, i + 1, A) - alpha(q, j, i, A)) * (w1 - w0) / 4
    assert (r0 + r1) / 2 == longitudinal + abar * (w0 + w1) / 2 + covariance - fbar


def hresidual(q, d, a, j, i, A):
    y, ym = hheight(q, a, j, i), hheight(q, a, j - 1, i)
    alpha = Q(A, 2 * y * ym)
    return (hrow_second(q, a, j, i) + alpha * htrans_second(q, a, j, i)
            - (hflux(q, d, a, j, i) - hflux(q, d, a, j - 1, i)))


def dual_edge(kind, k, j):
    if kind == "H":
        return (("U", k, j), ("D", k, j - 1))
    if kind == "V":
        return (("U", k - 1, j), ("D", k, j))
    if kind == "G":
        return (("U", k, j), ("D", k, j))
    raise ValueError(kind)


def check_bent_cap_and_connector(rng, a, D):
    cut = 100
    masses = [{k: 192 + rng.randrange(D + 1) for k in range(cut - a - 2, cut + a + 3)}
              for _ in range(2 * a)]
    lower = [masses[j][cut + t] for j in range(a)
             for t in range(j - a + 1, 1)]
    upper = [masses[j][cut + t] for j in range(a, 2 * a)
             for t in range(1, j - a + 2)]
    N = a * (a + 1) // 2
    assert len(lower) == len(upper) == N
    delta = sum(lower) - sum(upper)
    lower_defects = [x - 192 for x in lower]
    upper_defects = [x - 192 for x in upper]
    assert delta == sum(lower_defects) - sum(upper_defects)
    assert abs(delta) <= D * N

    k = cut - 1
    edges = [dual_edge("H", k, a - 1), dual_edge("V", k + 1, a - 1),
             dual_edge("G", k + 1, a - 1), dual_edge("V", k + 2, a - 1),
             dual_edge("H", k + 2, a)]
    degrees, adjacency = {}, {}
    for u, v in edges:
        degrees[u] = degrees.get(u, 0) + 1
        degrees[v] = degrees.get(v, 0) + 1
        adjacency.setdefault(u, set()).add(v)
        adjacency.setdefault(v, set()).add(u)
    assert sorted(degrees.values()) == [1, 1, 2, 2, 2, 2]
    seen, stack = set(), [next(v for v, deg in degrees.items() if deg == 1)]
    while stack:
        v = stack.pop()
        if v in seen:
            continue
        seen.add(v)
        stack.extend(adjacency[v] - seen)
    assert len(seen) == 6
    chain = [("D", k, a - 2), ("U", k, a - 1),
             ("D", k + 1, a - 1), ("U", k + 1, a - 1),
             ("D", k + 2, a - 1), ("U", k + 2, a)]
    assert all(v in adjacency[u] for u, v in zip(chain, chain[1:]))


def make_instance(rng, a, D):
    lo, hi = -3, 2 * a + 4
    q = [dict() for _ in range(2 * a + 1)]
    for i in range(lo, hi + 1):
        for j in range(2 * a + 1):
            q[j][i] = 1000 * j + rng.randrange(-10, 11)
    d = [dict((i, rng.randrange(D + 1)) for i in range(lo, hi + 1))
         for _ in range(2 * a + 1)]
    return q, d


def main():
    rng = random.Random(0x10B37)
    cases = 0
    for a in range(2, 13):
        for _ in range(300):
            D = rng.randrange(0, 20)
            q, d = make_instance(rng, a, D)
            check_bent_cap_and_connector(rng, a, D)
            for i in range(-1, 2 * a + 1):
                assert hheight(q, a, a - 1, i) == height(q, a - 1, i + 1) + qdrop(q, a, i)
                assert hheight(q, a, a, i) == height(q, a, i)
                check_averaged_row_identity(q, d, a - 1, i, rng.randrange(1, 50))
                assert hdrop(q, a, a - 1, i) == qdrop(q, a - 1, i + 1)
                assert hdrop(q, a, a, i) == qdrop(q, a, i)
                assert hrow_second(q, a, a - 1, i) == row_second(q, a - 1, i + 1)
                assert hrow_second(q, a, a, i) == row_second(q, a, i)
                assert htrans_second(q, a, a - 1, i) == trans_second(q, a - 1, i + 1) + qdrop(q, a, i)
                assert htrans_second(q, a, a, i) == trans_second(q, a, i) - qdrop(q, a - 1, i)

                # Exact two-column product/square covariance identities.
                # These same identities are kernel-checked in EvenHeightBentSeam10.lean.
                qtilde = [dict(row) for row in q]
                for jj in range(2 * a + 1):
                    for kk in range(-3, 2 * a + 5):
                        qtilde[jj][kk] += rng.randrange(-3, 4)
                c0, c1 = qdrop(q, a - 1, i), qdrop(q, a - 1, i + 1)
                x0, x1 = q[a - 1][i], q[a - 1][i + 1]
                dc, dx = c1 - c0, x1 - x0
                assert Q(c0*x0 + c1*x1, 2) == Q(c0+c1, 2) * Q(x0+x1, 2) + Q(dc*dx, 4)
                ct0, ct1 = qdrop(qtilde, a - 1, i), qdrop(qtilde, a - 1, i + 1)
                xt0, xt1 = qtilde[a - 1][i], qtilde[a - 1][i + 1]
                dct, dxt = ct1 - ct0, xt1 - xt0
                cov = Q(dc*dx - dct*dxt, 4)
                cov_bound = Q(abs(dc-dct)*abs(dx) + abs(dct)*abs(dx-dxt), 4)
                assert abs(cov) <= cov_bound
                sq_cov = Q(dc*dc - dct*dct, 4)
                sq_bound = Q((abs(dc)+abs(dct))*abs(dc-dct), 4)
                assert abs(sq_cov) <= sq_bound
                assert Q(c0*c0+c1*c1, 2) == Q(c0+c1, 2)**2 + Q(dc*dc, 4)


                assert hflux(q, d, a, a - 2, i) == flux(q, d, a - 2, i + 1)
                assert hflux(q, d, a, a, i) == flux(q, d, a, i)
                assert hflux(q, d, a, a - 1, i) == Q(
                    d[a - 1][i + 1] + qdrop(q, a, i) ** 2
                    + qdrop(q, a - 1, i) ** 2,
                    2 * (height(q, a - 1, i + 1) + qdrop(q, a, i)))

                y = height(q, a - 1, i + 1)
                c, cp = qdrop(q, a, i), qdrop(q, a, i + 1)
                p, dm = qdrop(q, a - 1, i), d[a - 1][i + 1]
                delta_minus = hflux(q, d, a, a - 1, i) - flux(q, d, a - 1, i + 1)
                exact_minus = Q(y * (c*c - cp*cp) - c * (dm + cp*cp + p*p),
                                2 * y * (y + c))
                assert delta_minus == exact_minus

                y = height(q, a - 1, i)
                p, pp = qdrop(q, a - 1, i), qdrop(q, a - 1, i - 1)
                c, d1, d0 = qdrop(q, a, i), d[a - 1][i + 1], d[a - 1][i]
                delta_plus = hflux(q, d, a, a - 1, i) - flux(q, d, a - 1, i)
                exact_plus = Q(y * (d1 - d0 + p*p - pp*pp)
                               - p * (d0 + c*c + pp*pp), 2 * y * (y + p))
                assert delta_plus == exact_plus

                A = rng.randrange(1, 50)
                yl = hheight(q, a, a - 1, i)
                ylm = hheight(q, a, a - 2, i)
                al = Q(A, 2 * yl * ylm)
                a0l = Q(A, 2 * height(q, a - 1, i + 1) * height(q, a - 2, i + 1))
                vl = trans_second(q, a - 1, i + 1)
                cl = qdrop(q, a, i)
                fl = hflux(q, d, a, a - 1, i) - flux(q, d, a - 1, i + 1)
                lhs = hresidual(q, d, a, a - 1, i, A) - residual(q, d, a - 1, i + 1, A)
                rhs = (al - a0l) * vl + al * cl - fl
                assert lhs == rhs
                exact_al = -Q(A * cl, 2 * ylm * height(q, a - 1, i + 1)
                              * (height(q, a - 1, i + 1) + cl))
                assert al - a0l == exact_al

                yu = hheight(q, a, a, i)
                yum = hheight(q, a, a - 1, i)
                au = Q(A, 2 * yu * yum)
                a0u = Q(A, 2 * height(q, a, i) * height(q, a - 1, i))
                vu = trans_second(q, a, i)
                cu = qdrop(q, a - 1, i)
                fu = hflux(q, d, a, a - 1, i) - flux(q, d, a - 1, i)
                lhs = hresidual(q, d, a, a, i, A) - residual(q, d, a, i, A)
                rhs = (au - a0u) * vu - au * cu + fu
                assert lhs == rhs
                exact_au = -Q(A * cu, 2 * yu * height(q, a - 1, i)
                              * (height(q, a - 1, i) + cu))
                assert au - a0u == exact_au
                cases += 1

    a, lo, hi, A = 3, -3, 10, 192
    q = [{i: 10 * j - 2 * i for i in range(lo, hi + 1)}
         for j in range(2 * a + 1)]
    d = [{i: 0 for i in range(lo, hi + 1)} for _ in range(2 * a + 1)]
    for j in range(1, 2 * a):
        assert residual(q, d, j, 0, A) == 0
    assert hresidual(q, d, a, a - 1, 0, A) == Q(5, 3)
    assert hresidual(q, d, a, a, 0, A) == -Q(5, 3)

    print(f"PASS: {cases} exact rational seam instances across a=2..12")
    print("PASS: exact bent cap count/bound and central H-V-G-V-H dual path")
    print("PASS: only row a-1 has a modified flux; rows a-2 and a are exact shifts")
    print("PASS: both seam residuals equal the explicit coefficient/clip/flux corrections")
    print("PASS: adjacent-column product/square covariances and averaged strip equation")
    print("PASS: homogeneous D=0 strip gives exact hybrid residuals +5/3 and -5/3")
    print("SCOPE: exact algebraic seam identities and a local obstruction to naive hybridization; no Q10.2 disproof")


if __name__ == "__main__":
    main()
