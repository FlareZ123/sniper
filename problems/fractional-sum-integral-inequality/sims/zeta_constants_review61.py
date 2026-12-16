#!/usr/bin/env python3
"""Exact algebra checks supporting the complete A61 zeta-constants review.

Polynomial computations take place in Q[u,v]/(v^2-u^2-1), so u=sqrt(m),
v=sqrt(m+1) satisfy every checked identity. Denominators are cleared in
the written review, and are strictly positive in its applications.
No numerical zeta value or floating arithmetic is used.
"""
from fractions import Fraction as F
from math import comb


def clean(p):
    return {degree: coefficient for degree, coefficient in p.items() if coefficient}


def const(c):
    return clean({(0, 0): F(c)})


def add(*polys):
    result = {}
    for poly in polys:
        for degree, coefficient in poly.items():
            result[degree] = result.get(degree, F(0)) + coefficient
    return clean(result)


def scale(c, p):
    return clean({degree: F(c) * coefficient for degree, coefficient in p.items()})


def sub(p, q):
    return add(p, scale(-1, q))


def mul(p, q):
    result = {}
    for (pu, pv), pc in p.items():
        for (qu, qv), qc in q.items():
            udegree, vdegree = pu + qu, pv + qv
            pairs, parity = divmod(vdegree, 2)
            # v^(2*pairs+parity) = (u^2+1)^pairs * v^parity.
            for k in range(pairs + 1):
                degree = (udegree + 2 * k, parity)
                result[degree] = result.get(degree, F(0)) + pc * qc * comb(pairs, k)
    return clean(result)


def power(p, n):
    result = const(1)
    for _ in range(n):
        result = mul(result, p)
    return result


u, v = {(1, 0): F(1)}, {(0, 1): F(1)}
w, d, uv = add(u, v), sub(v, u), mul(u, v)
d3, d4, d5 = (sub(power(v, k), power(u, k)) for k in (3, 4, 5))

# Literal antiderivative of D, and claimed cell formula, times 3uv.
raw_delta = add(scale(6, w), scale(-4, d3), scale(-12, mul(uv, d)))
cell_delta = add(scale(2, w), scale(-8, mul(uv, d)))

# Literal antiderivative of xD, and claimed cell formula, times 15uv.
raw_gamma = add(scale(15, mul(w, d4)), scale(-12, d5), scale(-20, mul(uv, d3)))
cell_gamma = add(scale(-8, mul(uv, d3)), scale(6, mul(uv, w)), scale(3, d))

# Substitute y=sqrt(k-t), simplify the antiderivative, and multiply by 3.
raw_sigma = add(scale(6, mul(add(power(u, 2), power(v, 2)), d)),
                scale(-2, d3), scale(-6, mul(uv, d)))
sigma_d = scale(4, power(d, 3))
sigma_telescoping = add(scale(16, d3), scale(-12, w))

checks = {
    "cell_delta_antiderivative": raw_delta == cell_delta,
    "cell_delta_positive_form": mul(cell_delta, power(w, 3)) == const(2),
    "cell_gamma_antiderivative": raw_gamma == cell_gamma,
    "sigma_integral_and_telescoping": raw_sigma == sigma_d == sigma_telescoping,
    "sigma_positive_form": mul(sigma_d, power(w, 3)) == const(4),
    "Delta_N_recurrence": add(scale(4, u), scale(-8, mul(uv, d)), scale(-2, u), scale(2, v)) == cell_delta,
    "S_N_recurrence": add(scale(16, d3), scale(-24, v), scale(12, d)) == sigma_telescoping,
    "Gamma_S_boundary_recurrence": add(scale(2, cell_gamma), mul(uv, sigma_telescoping), scale(-6, d)) == {},
    "finite_N_one": (F(4, 3)-F(8, 3)+2-F(2, 3) == 0
                      and F(16, 3)-8+4 == F(4, 3)
                      and F(4, 3)/10 == F(1, 3)-F(1, 5)),
    "trapezoid_tail_constants": all(abs(s*(s+1))/(8*(s+1)) == F(1, 16)
                                    for s in (F(1, 2), F(-1, 2))),
    "moment_tail_constants": F(4, 3)*F(1, 16) == F(1, 12) and 8*F(1, 16) == F(1, 2),
    "K_substitution": F(4, 3)-F(1, 2)*2 == F(1, 3) and -F(1, 2)*F(4, 3) == -F(2, 3),
    "Gamma_B_substitutions": (-F(1, 10)*(-8) == F(4, 5)
                              and 7*(-8)*F(1, 40) == -F(28, 20)
                              and -6*F(1, 40) == -F(3, 20)),
    "positive_denominators_and_B": (F(4, 3)-F(5, 72) == F(91, 72) > 0
                                    and (7*F(4, 3)-6)/40 == F(1, 12) > 0),
    "limiting_correction_coefficients": (-7*(-8)*F(1, 20)*3 == F(3*28, 10)
                                         and 6*F(1, 20)*3 == F(9, 10)
                                         and F(1, 3)*F(1, 4) == F(1, 12)),
}
for name, passed in checks.items():
    if not passed:
        raise SystemExit("FAILED: " + name)
print(f"all {len(checks)} exact zeta-review algebra checks pass")
