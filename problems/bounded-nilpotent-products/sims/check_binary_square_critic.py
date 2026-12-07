#!/usr/bin/env python3
"""Exact witnesses for the fixed-binary weighted-monomial square-zero theorem."""
from math import comb
from itertools import combinations_with_replacement


def expected(r, e):
    if e <= 2 or e <= r:
        return r + e - 1
    if e == r + 1:
        return 2*r - 1
    if e <= 2*r + 3:
        return 2*r
    return 2*r + 1


def u(j):
    # Coefficient of T^j in sqrt(1+4T), integral by the Catalan formula.
    return 1 if j == 0 else 2*(-1)**(j-1)*(comb(2*j-2, j-1)//j)


def monomial(r, axis, exponent):
    return tuple(exponent if i == axis else 0 for i in range(r))


def normal(poly, caps, mod):
    return {a: c % mod for a, c in poly.items()
            if c % mod and all(x < m for x, m in zip(a, caps))}


def square(poly, caps, mod):
    out = {}
    for (a, c), (b, d) in combinations_with_replacement(poly.items(), 2):
        x = tuple(i+j for i, j in zip(a, b))
        if all(i < m for i, m in zip(x, caps)):
            out[x] = (out.get(x, 0) + c*d*(1 if a == b else 2)) % mod
    return {a: c for a, c in out.items() if c}


def coefficient_at(factors, target, mod):
    r = len(target)
    suffix = [set() for _ in range(len(factors)+1)]
    for i in reversed(range(len(factors))):
        suffix[i] = suffix[i+1] | {j for a in factors[i] for j in range(r) if a[j]}
    out = {(0,)*r: 1}
    for i, f in enumerate(factors):
        nxt = {}
        for a, c in out.items():
            for b, d in f.items():
                x = tuple(j+k for j, k in zip(a, b))
                if all(z <= t and (j in suffix[i+1] or z == t)
                       for j, (z, t) in enumerate(zip(x, target))):
                    nxt[x] = (nxt.get(x, 0) + c*d) % mod
        out = {a: c for a, c in nxt.items() if c}
    return out.get(target, 0)


def witness(r, e):
    mod = 2**e
    if e <= 2:
        caps = (2,)*r
        fs = [{monomial(r, i, 1): 1} for i in range(r)]
        if e == 2:
            fs.append({(0,)*r: 2})
        return caps, fs, (1,)*r, 2**(e-1)
    if e <= r:
        l, t, c = e-1, 0, 0
    elif e == r+1:
        l, t, c = r-1, 0, 0
    elif e <= 2*r+3:
        l, t, c = r-1, 1, 0
    else:
        l, t, c = r-1, 1, 1
    delta, jmax = 2*l+1, e
    d = max(2, 2*l, (2*jmax-1)*delta-1 if t else 0)
    ax, ay = d+1, 2*d-1
    caps = (2*ax,) + (2*ay,)*(r-1)
    fs = [{monomial(r, i, ax if i == 0 else ay): 1} for i in range(r)]
    for i in range(1, l+1):
        g = {}
        for j in range(d+1):
            a = [0]*r
            a[0], a[i] = 2*j, 2*d-2*j
            g[tuple(a)] = u(j)
        fs.append(g)
    if t:
        fs.append({monomial(r, 0, ax+delta-2*delta*j): u(j)*2**j
                   for j in range(jmax+1)})
    b = (e+1)//2
    if c:
        fs.append({(0,)*r: 2**b})
    target = (ax+2*l+(ax-delta if t else 0),) + tuple(
        2*ay-1 if i <= l else ay for i in range(1, r))
    return caps, fs, target, 2**(l+2*t+b*c)


def check(r, e):
    caps, fs, target, value = witness(r, e)
    mod = 2**e
    fs = [normal(f, caps, mod) for f in fs]
    assert len(fs) == expected(r, e), (r, e, len(fs))
    assert all(fs) and len({frozenset(f.items()) for f in fs}) == len(fs)
    assert all(not square(f, caps, mod) for f in fs), (r, e, 'square')
    assert all(a < b for a, b in zip(target, caps))
    assert 0 < value < mod
    assert coefficient_at(fs, target, mod) == value, (r, e, 'coefficient')


if __name__ == '__main__':
    # Complete squares and one exact full-product coefficient; no floating arithmetic.
    for r in range(1, 7):
        for e in range(1, 15):
            check(r, e)
    print('PASS: 84 complete witness squares, distinctness and product coefficients')
