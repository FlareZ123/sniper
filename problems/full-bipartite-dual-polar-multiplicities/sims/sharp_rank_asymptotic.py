#!/usr/bin/env python3
"""Exact rational diagnostics for the two-mode dual-polar rank expansion.

No numerical q-series or floating-point tolerance is trusted. The infinite
products are truncated with explicit l1 errors proved in the manuscript.
The analytic residue argument, not this finite diagnostic, establishes the
all-rank theorem. Python >=3.9, standard library only.
"""
from fractions import Fraction as F
from itertools import product


def add(*ps):
    out = {}
    for p in ps:
        for k, v in p.items():
            out[k] = out.get(k, 0) + v
    return {k: v for k, v in out.items() if v}


def scale(p, c):
    return {k: v*c for k, v in p.items() if v*c}


def mul(p, r):
    out = {}
    for k, v in p.items():
        for j, u in r.items():
            out[k+j] = out.get(k+j, 0) + v*u
    return {k: v for k, v in out.items() if v}


def norm(p):
    return sum(abs(v) for v in p.values())


def finite(q, E, D):
    p, r = {0: 1}, {-1: 1, 0: E-1, 1: 1}
    if D == 0:
        return p
    for d in range(2, D+1):
        s = mul(r, {-1: 1, 0: (E-1)*q**(d-1), 1: 1})
        s = add(s, scale(p, (q**(d-1)-1)*(1+E*q**(d-2))))
        p, r = r, s
    return scale(r, F(1, sum(r.values())))


def bernoulli_difference(q, E, N):
    p, den = {0: 1}, 1
    for r in range(N):
        t = E*q**r
        p = mul(p, {-1: t, 0: t*t+1, 1: t})
        den *= (t+1)**2
    assert sum(p.values()) == den
    return scale(p, F(1, den))


def limiting_approximations(q, E, N):
    a, Q = F(1, E), F(1, q)
    nu = bernoulli_difference(q, E, N)
    other = bernoulli_difference(q, 1, N)
    c = F(1)
    for r in range(N):
        t = q**r
        c *= F(E*(t+1)**2, (E*t+1)*(t+E))
    ell = {k: (-1 if k % 2 else 1)*c*v for k, v in other.items()}
    enu = 4*a*Q**N/(1-Q)
    eell = (a+1/a+2)*Q**N/(1-Q)
    assert norm(nu) == 1 and norm(ell) == c <= 1
    return nu, ell, enu, eell


def residue_polys(a, Q, w, J):
    u = v = {0: F(1)}
    U = V = {0: F(1)}
    for j in range(1, J+1):
        t = Q**(-j)
        u = mul(u, scale({-1: a*t, 0: 1+(a*t)**2, 1: a*t},
                         1/((1-t)*(1+a*t))))
        v = mul(v, scale({-1: -t, 0: 1+t*t, 1: -t},
                         1/((1-t)*(1+t/a))))
        assert norm(u) <= 2 and norm(v) <= F(9, 5)
        U = add(U, scale(u, w**j))
        V = add(V, scale(v, w**j))
    return U, V


def check_residues(q, E, D, N=16, J=12):
    a, Q = F(1, E), F(1, q)
    w = Q**D
    nu, ell, enu, eell = limiting_approximations(q, E, N)
    U, V = residue_polys(a, Q, w, J)
    B = F(1)
    for j in range(N):
        B *= (1+a*w*Q**j)/(1-w*Q**(j+1))
    eta = max(a, Q)*w*Q**N/(1-Q)
    eB = B*((1-eta)**-2-1)
    eu, ev = 2*w**(J+1)/(1-w), F(9, 5)*w**(J+1)/(1-w)
    assert norm(U) <= 3 and norm(V) <= 3
    approx = scale(add(mul(nu, U), scale(mul(ell, V), (-a)**D)), B)
    error = 3*eB*(1+a**D) + B*(3*enu+eu+a**D*(3*eell+ev))
    assert norm(add(finite(q, E, D), scale(approx, -1))) <= error, (q,E,D)


def check_leading(q, E, D):
    a, Q = F(1, E), F(1, q)
    w = Q**D
    nu, ell, enu, eell = limiting_approximations(q, E, 2*D+16)
    c = a*Q/((1-Q)*(a+Q))
    plus = scale(mul(nu, {-1: -1, 0: 2, 1: -1}), c)
    corr = add(scale(plus, w), scale(ell, (-a)**D))
    err = norm(add(finite(q, E, D), scale(nu, -1), scale(corr, -1)))
    truncation_error = (1+4*c*w)*enu + a**D*eell
    # The observed residual plus a rigorously valid truncation error fits
    # the explicit uniform bound; no floating-point comparison is used.
    assert err+truncation_error <= 36*w*w+19*a**D*w, (q,E,D)


def check_signs(q, E):
    a, Q = F(1, E), F(1, q)
    nu, ell, enu, eell = limiting_approximations(q, E, 32)
    c = a*Q/((1-Q)*(a+Q))
    plus = scale(mul(nu, {-1: -1, 0: 2, 1: -1}), c)
    eplus = 4*c*enu
    for k in range(-5, 6):
        assert (-1 if k % 2 else 1)*ell.get(k, 0) > eell
        if q < E:
            assert (1 if k == 0 else -1)*plus.get(k, 0) > eplus
        if q == E:
            even_pos = k == 0 or (q == 2 and abs(k) == 2)
            odd_pos = abs(k) == 1
            assert (1 if even_pos else -1)*(plus.get(k,0)+ell.get(k,0)) > eplus+eell
            assert (1 if odd_pos else -1)*(plus.get(k,0)-ell.get(k,0)) > eplus+eell


def main():
    params = [(q,E) for q,E in product(range(2,6), repeat=2)]
    params += [(2,8),(3,9),(4,16),(9,3),(9,9),(9,27),(16,4),(16,16),(16,64)]
    nr = nl = ns = 0
    for q,E in params:
        for D in (1,2,3,5,8):
            check_residues(q,E,D)
            nr += 1
        for D in (1,2,3,4,8,12,16):
            check_leading(q,E,D)
            nl += 1
        check_signs(q,E)
        ns += 1
    print(f'PASS: {nr} exact residue identities within certified truncation error; '
          f'{nl} uniform leading-error checks; {ns} signed-profile diagnostics')


if __name__ == '__main__':
    main()
