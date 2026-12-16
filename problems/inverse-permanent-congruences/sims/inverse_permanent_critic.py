#!/usr/bin/env python3
"""Independent exact regression for the arbitrary-shear and determinant identities.
Uses only the Python standard library. All arithmetic is integral modulo 8.
"""
from itertools import combinations
from random import Random

def inverse_det(a):
    n = len(a)
    t = [[x % 8 for x in row] + [int(i == j) for j in range(n)]
         for i, row in enumerate(a)]
    det = 1
    for k in range(n):
        p = next((i for i in range(k, n) if t[i][k] % 2), None)
        if p is None:
            return None, None
        if p != k:
            t[p], t[k] = t[k], t[p]
            det = -det
        d = t[k][k]
        det = det * d % 8
        t[k] = [(x * pow(d, -1, 8)) % 8 for x in t[k]]
        for i in range(n):
            if i != k:
                c = t[i][k]
                t[i] = [(x - c*y) % 8 for x, y in zip(t[i], t[k])]
    return [row[n:] for row in t], det % 8


def perm(a):
    n = len(a)
    f = [0] * (1 << n)
    f[0] = 1
    for mask in range(1, 1 << n):
        i = mask.bit_count() - 1
        f[mask] = sum(a[i][j]*f[mask ^ (1 << j)]
                      for j in range(n) if mask >> j & 1) % 8
    return f[-1]


def q(a, x):
    return sum(a[i][j]*x[i]*x[j] for i in range(len(x))
               for j in range(i+1, len(x))) % 2


def mv(a, x):
    return [sum(c*d for c, d in zip(row, x)) % 2 for row in a]


def zero_diag(a):
    return [[0 if i == j else x for j, x in enumerate(row)]
            for i, row in enumerate(a)]


def shear(a, i, j, s):
    b = [row[:] for row in a]
    b[i] = [(x+s*y) % 8 for x, y in zip(b[i], b[j])]
    for row in b:
        row[i] = (row[i]+s*row[j]) % 8
    return b


def check(a, exhaustive_shears, rng):
    b, det = inverse_det(a)
    assert b is not None and all(b[i][i] % 2 == 0 for i in range(len(a)))
    _, det0 = inverse_det(zero_diag(a))
    n = len(a)
    t = [a[i][i]//2 % 2 for i in range(n)]
    corr = q(a, mv(b, t))
    pb = perm(b)
    assert pb == 1+4*corr
    assert pb == det * pow(det0, -1, 8) % 8
    if exhaustive_shears:
        cases = [(i,j,s) for i in range(n) for j in range(n) if i != j
                 for s in range(8)]
    else:
        cases = []
        for _ in range(10):
            i,j = rng.sample(range(n),2)
            cases.append((i,j,rng.randrange(8)))
    for i,j,s in cases:
        bb = shear(b,i,j,s)
        aa,_ = inverse_det(bb)
        col = [row[j] % 2 for row in b]
        delta = 4*(s%2)*(a[i][j]%2)*q(a,col)
        pbb = perm(bb)
        assert (pbb-pb-delta) % 8 == 0
        tt = [aa[k][k]//2 % 2 for k in range(n)]
        assert (pbb-1-4*q(aa,mv(bb,tt))) % 8 == 0
    return len(cases)


def parity_graph(n, bits):
    a = [[0]*n for _ in range(n)]
    for k,(i,j) in enumerate(combinations(range(n),2)):
        a[i][j] = a[j][i] = (bits >> k) & 1
    return a


def lift(a, t, rng):
    n = len(a)
    b = [[0]*n for _ in range(n)]
    for i in range(n):
        b[i][i] = 2*((t >> i) & 1)+4*rng.randrange(2)
        for j in range(i+1,n):
            b[i][j] = b[j][i] = a[i][j]+2*rng.randrange(4)
    return b


def main():
    rng = Random(20261202)
    graphs = lifts = shears = 0
    for n in (2,4):
        for bits in range(1 << (n*(n-1)//2)):
            a = parity_graph(n,bits)
            if inverse_det(a)[0] is None:
                continue
            graphs += 1
            zero = sum(q(a,[(x>>i)&1 for i in range(n)]) == 0
                       for x in range(1<<n))
            _, d0 = inverse_det(a)
            sign = 1 if d0 == (-1)**(n//2) % 8 else -1
            assert d0 == ((-1)**(n//2)*(1+4*int(sign<0))) % 8
            assert zero == (1<<(n-1)) + sign*(1<<(n//2-1))
            for t in range(1<<n):
                b = lift(a,t,rng)
                shears += check(b,True,rng)
                lifts += 1
    random_lifts = 0
    for n in (6,8,10):
        for _ in range(40):
            while True:
                a = parity_graph(n,rng.getrandbits(n*(n-1)//2))
                if inverse_det(a)[0] is not None:
                    break
            b = lift(a,rng.getrandbits(n),rng)
            shears += check(b,False,rng)
            random_lifts += 1
    print(f'PASS: {graphs} parity graphs, {lifts} all-half-diagonal lifts (one off-diagonal lift each), '
          f'{random_lifts} random larger lifts, {shears} shear identities')

if __name__ == '__main__':
    main()
