#!/usr/bin/env python3
"""Independent exact clique-count and negative-root bracket tests.

Uses integer arithmetic only. Not a proof of the limiting statements.
"""
from fractions import Fraction as Q
from math import comb


def floorq(x):
    return x.numerator // x.denominator if isinstance(x, Q) else int(x)


def root_floor(n, k):
    if n < 2:
        return n
    x = 1 << ((n.bit_length() + k - 1) // k)
    while True:
        y = ((k - 1) * x + n // x**(k - 1)) // k
        if y >= x:
            assert x**k <= n < (x + 1)**k
            return x
        x = y


def mul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, u in enumerate(a):
        for j, v in enumerate(b):
            out[i + j] += u * v
    return out


def counts_of_blocks(blocks, r):
    c = [1] + [0] * r
    for k, s in blocks:
        for j in range(1, k + 1):
            c[j] += comb(k, j) * s**j
    return c


def realize(target):
    r = len(target) - 1
    blocks = []
    current = [1] + [0] * r
    for k in range(r, 1, -1):
        t = target[k] - current[k]
        if t < 0:
            raise AssertionError(('negative residual', k, t))
        while t:
            s = root_floor(t, k)
            blocks.append((k, s))
            for j in range(1, k + 1):
                current[j] += comb(k, j) * s**j
            t -= s**k
        assert current[k] == target[k]
    spare = target[1] - current[1]
    assert spare >= 0
    # Isolates in H contribute only to coefficient 1.
    current[1] += spare
    independent = counts_of_blocks(blocks, r)
    independent[1] += spare
    assert target == current == independent
    assert any(k == r for k, s in blocks)
    return len(blocks), spare


def bracket(f):
    # z = -A*y, y between 99/100 and 101/100, A=f[-2].
    A = f[-2]
    d = len(f) - 1
    def numerator(p, q):
        return sum(a * (-A*p)**j * q**(d-j) for j, a in enumerate(f))
    x, y = numerator(99, 100), numerator(101, 100)
    assert x * y < 0


def even_factor(f):
    return [f[j//2] if j%2 == 0 else 0 for j in range(2*len(f)-1)]


def general(d):
    m = 2*d
    C = [0]*d
    # Explicit, very conservative hierarchy sufficient for positive limiting residuals.
    H = (8*m)**m
    for j in range(d-1, 0, -1):
        C[j] = H*(1 + (C[j+1] if j+1<d else 0))
    U = Q(1, 100*m**3*C[1])
    n = 10**(30 + 2*len(str(U.denominator)))
    f = [1]+[floorq(C[j]*U**(2*j+1)*n**(2*j)) for j in range(1,d)]+[1]
    target = mul(even_factor(f), [1,n,floorq(U*n*n),1])
    blocks, spare = realize(target)
    bracket(f)
    print('general', d, 'n exponent', len(str(n))-1, 'blocks', blocks, 'spare fraction > 9/10:', 10*spare>9*n)


def seven():
    lam, eps = Q(17,100), Q(1,100000)
    L = 4/lam + eps
    n = 10**90
    s = floorq(n/L)
    f = [1, floorq(lam*s*s), 1]
    target = mul(even_factor(f), [1,n,floorq(s*s/lam),1])
    blocks, spare = realize(target)
    bracket(f)
    print('sharp seven', 'blocks',blocks,'spare fraction > 3/4:', 4*spare>3*n)


def eight():
    lam,tau,sigma = Q(527,1000), Q(1,100), Q(1,100)
    gamma,delta = 1/lam, (5+tau**4)/lam
    L = (10+4*tau**3+sigma**3-gamma)/lam
    n = 10**90
    s = floorq(n/L)
    f = [1, floorq(lam*s*s), 1]
    target = mul(even_factor(f), [1,n,floorq(delta*s*s),floorq(gamma*s**3),s])
    blocks, spare = realize(target)
    bracket(f)
    print('sharp eight', 'blocks',blocks,'spare fraction > 3/5:', 5*spare>3*n)


if __name__ == '__main__':
    for d in range(2,7):
        general(d)
    seven()
    eight()
    print('PASS: independent exact integer realization and sign brackets')
