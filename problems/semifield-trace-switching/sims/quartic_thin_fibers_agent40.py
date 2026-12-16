#!/usr/bin/env python3
"""Exact diagnostics for the quartic thin-fiber theorem (prime fields).

Direct trace quotients use a quadratic tower F_p < F_p^2 < F_p^4;
character-count checks use only F_p. No third-party dependencies.
"""
from itertools import product
from math import isqrt


def chi(x, p):
    z = pow(x % p, (p - 1) // 2, p)
    return -1 if z == p - 1 else z


def thin_counts(p, u):
    xi = next(x for x in range(1, p) if chi(x, p) == -1)
    half = pow(2, -1, p)
    quarter = pow(4, -1, p)
    A = (1 + u) * half % p
    B = (1 - u) * quarter % p
    quartic = p - sum(chi(xi * xi * t**4 - xi * A * t*t + B*B, p)
                       for t in range(p))
    cubic = p + 1 + sum(chi(x * (x*x - A*x + B*B), p) for x in range(p))
    legendre = p + 1 + sum(chi(x * (x + 1) * (x + u), p) for x in range(p))
    assert quartic == cubic
    if u == 1:
        assert quartic == p + 1 - chi(-1, p)
    else:
        assert cubic == legendre and cubic % 4 == 0
        assert (cubic - p - 1)**2 <= 4*p
    return quartic


def direct_tower(p):
    nr = next(x for x in range(1, p) if chi(x, p) == -1)
    ez, eo = (0, 0), (1, 0)

    def ea(x, y):
        return ((x[0] + y[0]) % p, (x[1] + y[1]) % p)

    def em(x, y):
        return ((x[0]*y[0] + nr*x[1]*y[1]) % p,
                (x[0]*y[1] + x[1]*y[0]) % p)

    def ep(x, n):
        r = eo
        while n:
            if n & 1:
                r = em(r, x)
            x = em(x, x)
            n >>= 1
        return r

    nu = next(x for x in product(range(p), repeat=2)
              if x != ez and ep(x, (p*p-1)//2) != eo)
    kz, ko = (ez, ez), (eo, ez)

    def ka(x, y):
        return (ea(x[0], y[0]), ea(x[1], y[1]))

    def km(x, y):
        return (ea(em(x[0], y[0]), em(nu, em(x[1], y[1]))),
                ea(em(x[0], y[1]), em(x[1], y[0])))

    def kp(x, n):
        r = ko
        while n:
            if n & 1:
                r = km(r, x)
            x = km(x, x)
            n >>= 1
        return r

    def trace(x):
        # Tr_K/E(x) = 2*x[0], and Tr_E/Fp(y) = 2*y[0].
        return 4*x[0][0] % p

    def k(v):
        return (tuple(v[:2]), tuple(v[2:]))

    reps = [k((0,)*i + (1,) + t) for i in range(4)
            for t in product(range(p), repeat=3-i)]
    assert len(reps) == p**3+p*p+p+1
    ratios = [(kp(x, p-1), kp(x, p*p-1)) for x in reps]
    norm_reps = {}
    for v in product(range(p), repeat=4):
        a = k(v)
        if a == kz:
            continue
        d = kp(a, p**3+p*p+p+1)
        assert d[0][1] == 0 and d[1] == ez and d[0][0] != 0
        norm_reps.setdefault(d[0][0], a)
        if len(norm_reps) == p-1:
            break
    assert len(norm_reps) == p-1
    for u in range(1, p):
        a = norm_reps[u*pow(16, -1, p) % p]
        b = kp(a, p+1)
        actual = sum((1 + trace(ka(km(a, r1), km(b, r2)))) % p == 0
                     for r1, r2 in ratios)
        assert actual == thin_counts(p, u), (p, u, actual)
    return p-1, len(reps)


def main():
    direct = 0
    points = 0
    for p in (3, 5, 7, 11, 13, 17, 19):
        n, r = direct_tower(p)
        direct += n
        points += n*r
        print('direct', p, n, r)
    fields = params = 0
    for p in range(3, 258, 2):
        if any(p % d == 0 for d in range(2, isqrt(p)+1)):
            continue
        counts = [thin_counts(p, u) for u in range(1, p)]
        if p >= 27:
            t = isqrt(4*p)
            t -= (t - p - 1) % 4
            assert min(counts) == p+1-t
        fields += 1
        params += p-1
    print('PASS direct parameter choices', direct, 'projective evaluations', points,
          'prime fields', fields, 'character identities', params)


if __name__ == '__main__':
    main()
