#!/usr/bin/env python3
"""Construct full-column-rank Gram representations of odd cycles over F_2.

Matrices are tuples of row bitmasks, dimensions are explicit where needed.
No external dependencies. Exhaust all t=2 triangle labels and test larger cycles.
"""
from itertools import product
import random


def ident(t):
    return tuple(1 << i for i in range(t))


def tr(a, n):
    return tuple(sum(((row >> j) & 1) << i for i, row in enumerate(a))
                 for j in range(n))


def mul(a, b, n):
    bt = tr(b, n)
    return tuple(sum(((x & y).bit_count() & 1) << j
                     for j, y in enumerate(bt)) for x in a)


def add(a, b):
    return tuple(x ^ y for x, y in zip(a, b))


def rank(a):
    piv = {}
    for x in a:
        while x:
            j = x.bit_length() - 1
            if j in piv:
                x ^= piv[j]
            else:
                piv[j] = x
                break
    return len(piv)


def nullvec(a, t):
    """Return any nonzero vector in the right kernel, or 0 if injective."""
    piv = {}
    for x in a:
        while x:
            j = x.bit_length() - 1
            if j in piv:
                x ^= piv[j]
            else:
                piv[j] = x
                break
    free = next((j for j in range(t) if j not in piv), None)
    if free is None:
        return 0
    v = 1 << free
    for j in sorted(piv):
        if (piv[j] & v).bit_count() & 1:
            v ^= 1 << j
    assert v and all((x & v).bit_count() % 2 == 0 for x in a)
    return v


def inverse(a, t):
    rows = [x | 1 << (t+i) for i, x in enumerate(a)]
    for j in range(t):
        p = next(i for i in range(j, t) if rows[i] >> j & 1)
        rows[j], rows[p] = rows[p], rows[j]
        for i in range(t):
            if i != j and rows[i] >> j & 1:
                rows[i] ^= rows[j]
    return tuple(x >> t for x in rows)


def basis_last(v, t):
    j = v.bit_length() - 1
    cols = tuple(1 << k for k in range(t) if k != j) + (v,)
    return tr(cols, t)


def verify(ms, us, t):
    n = len(ms)
    assert all(len(u) == 2*t and rank(u) == t for u in us)
    assert all(mul(tr(us[i], t), us[(i+1) % n], t) == ms[i]
               for i in range(n))


def construct(ms, t):
    n = len(ms)
    assert n >= 3 and n % 2 == 1
    if t == 0:
        return [() for _ in ms]
    kernels = [nullvec(ms[i-1] + tr(ms[i], t), t) for i in range(n)]
    if all(kernels):
        bases = [basis_last(v, t) for v in kernels]
        transformed = [mul(mul(tr(bases[i], t), ms[i], t),
                           bases[(i+1) % n], t) for i in range(n)]
        assert all(m[-1] == 0 and all(x < 1 << (t-1) for x in m)
                   for m in transformed)
        us = construct([m[:-1] for m in transformed], t-1)
        us = [u + (1 << (t-1),)*2 for u in us]
        return [mul(u, inverse(b, t), t) for u, b in zip(us, bases)]
    # Rotate so that the vertex with no joint kernel is last.
    v = kernels.index(0)
    order = [(v+1+i) % n for i in range(n)]
    labels = [ms[i] for i in order]
    eye = ident(t)
    x = (0,)*t
    us = [eye + x]
    for i in range(1, n-1):
        x = add(labels[i-1], tr(x, t))
        us.append(x + eye if i % 2 else eye + x)
    top = tr(labels[-1], t)
    bottom = add(labels[-2], mul(tr(x, t), top, t))
    us.append(top + bottom)
    out = [None]*n
    for i, u in zip(order, us):
        out[i] = u
    return out


def main():
    count = 0
    for t, n in [(1, 3), (1, 5), (1, 7), (1, 9), (2, 3)]:
        mats = list(product(range(1 << t), repeat=t))
        for ms in product(mats, repeat=n):
            verify(ms, construct(ms, t), t)
            count += 1
    print('exhaustive labelings:', count)
    rng = random.Random(381204)
    count = 0
    for t in (2, 3, 4, 5, 8, 12, 16):
        for n in (3, 5, 7, 11):
            for k in range(100):
                # Explicit zero padding exercises the joint-kernel stripping branch.
                r = rng.randrange(t+1) if k % 2 else t
                ms = [tuple(rng.randrange(1 << r) for _ in range(r)) + (0,)*(t-r)
                      for _ in range(n)]
                # Independent invertible changes hide the padded coordinates.
                bases = []
                for _ in range(n):
                    while True:
                        b = tuple(rng.randrange(1 << t) for _ in range(t))
                        if rank(b) == t:
                            bases.append(b)
                            break
                ms = [mul(mul(tr(bases[i], t), ms[i], t), bases[(i+1)%n], t)
                      for i in range(n)]
                verify(ms, construct(ms, t), t)
                count += 1
    print('seeded larger / joint-kernel tests:', count)
    print('PASS')


if __name__ == '__main__':
    main()
