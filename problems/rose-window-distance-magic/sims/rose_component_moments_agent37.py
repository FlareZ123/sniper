#!/usr/bin/env python3
"""Exact D496 cyclic orientation exclusion; Python standard library only."""
from collections import defaultdict
from itertools import combinations_with_replacement, product
from math import comb

Q, P = 31, 101


def frames(u):
    a, b, c, d = u
    return ((2*a, 2*b, 2*c, 2*d),
            (-a-b+c-d, a-b+c+d, -a-b-c+d, a-b-c-d),
            (-a+b-c+d, -a-b-c-d, a+b-c-d, -a+b+c-d))


def coefficients(u):
    fs = frames(u)
    assert all(len(set(map(abs, f))) == 4 and all(f) for f in fs)
    raw = [a*a+b*b-c*c-d*d for a, b, c, d in fs]
    assert all(x % 4 == 0 for x in raw)
    return tuple(x//4 for x in raw)


def vectors(c, target, budget):
    out = []
    for a in range(-budget, budget+1):
        if a % 2 == 0:
            continue
        for b in range(-budget+abs(a), budget-abs(a)+1):
            t = target-c[0]*a-c[1]*b
            if t % c[2]:
                continue
            d = t//c[2]
            if abs(a)+abs(b)+abs(d) <= budget:
                out.append((a, b, d))
    return out


def vpoly(f):
    d = max(map(abs, f))
    out = [0]*Q
    for j, a in enumerate(f):
        for s in (-1, 1):
            assert (d+s*a) % 2 == 0
            out[((d+s*a)//2) % Q] += 1 if j < 2 else -1
    assert sum(out) == 0
    return out


def shift(v, a):
    return [v[(i-a) % Q] for i in range(Q)]


def inverse(m):
    n = len(m)
    a = [[x % P for x in row]+[int(i == j) for j in range(n)]
         for i, row in enumerate(m)]
    for k in range(n):
        j = next(j for j in range(k, n) if a[j][k])
        a[k], a[j] = a[j], a[k]
        inv = pow(a[k][k], -1, P)
        a[k] = [x*inv % P for x in a[k]]
        for j in range(n):
            if j != k:
                z = a[j][k]
                a[j] = [(x-z*y) % P for x, y in zip(a[j], a[k])]
    out = [row[n:] for row in a]
    assert all(sum(m[i][k]*out[k][j] for k in range(n)) % P == int(i == j)
               for i in range(n) for j in range(n))
    return out


def matvec(m, v):
    return tuple(sum(a*b for a, b in zip(row, v)) % P for row in m)


# Z/61[Z]/(Z^2-10Z+1). Field irreducibility is not needed:
# evaluation in this quotient ring is a necessary homomorphic image.
def mul(z, w):
    a, b = z
    c, d = w
    return ((a*c-b*d) % 61, (a*d+b*c+10*b*d) % 61)


def key(values, anchors, sign=1):
    return tuple(sign*sum(values[k][i] for k in anchors) % 61
                 for i in range(2))


def main():
    a = coefficients((2, 4, 1, 8))
    b = coefficients((1, 3, 4, 5))
    assert a == (-45, 24, 68) and b == (-31, -14, 38)
    # A odd; |A| >= 3 would require >= ceil(3*961/38) > 32
    # horizontal tiles alone. Global orientation swap lets A=1.
    assert 3*Q*Q > 32*max(map(abs, b))
    assert vectors(b, -Q*Q, 27) == []
    assert vectors(a, 1, 4) == [(-1, 1, -1)]
    cases = sorted(vectors(b, -Q*Q, 29))
    assert cases == [(-1, 3, -25), (1, 4, -23), (3, 5, -21)]
    # At total <=32, no opposite-orientation pair can be added:
    # each consumes two extra tiles and the minimum l1 total is 31.
    v = [vpoly(f) for f in frames((1, 3, 4, 5))]
    powers = [(1, 0)]
    for _ in range(1, Q):
        powers.append(mul(powers[-1], (0, 1)))
    assert mul(powers[-1], (0, 1)) == (1, 0)
    ev = [tuple(sum(w[k]*powers[k][i] for k in range(Q)) % 61
                for i in range(2)) for w in v]
    assert ev == [(10, 56), (52, 27), (0, 0)]
    val = [[mul(ev[t], power) for power in powers] for t in (0, 1)]
    m = [[v[2][(i-j) % Q] for j in range(Q)] for i in range(Q)]
    m[-1] = [1]*Q
    inv = inverse(m)
    const = tuple(row[-1] for row in inv)
    response = []
    for t in (0, 1):
        rr = []
        for j in range(Q):
            rhs = shift(v[t], j)
            rhs[-1] = 0
            rr.append(matvec(inv, rhs))
        response.append(rr)

    observed = {}
    for c0, c1, c2 in cases:
        assert c0 and c1 >= 0 and c2 < 0
        # Rotate all anchor residues so one type-0 tile is at residue 0.
        sign = 1 if c0 > 0 else -1
        buckets = defaultdict(list)
        for bs in combinations_with_replacement(range(Q), c1):
            buckets[key(val[1], bs)].append(bs)
        assert sum(map(len, buckets.values())) == comb(Q+c1-1, c1)
        tested = survivors = 0
        for rest in combinations_with_replacement(range(Q), abs(c0)-1):
            aa = (0,)+rest
            rhs = tuple(sign*sum(response[0][j][i] for j in aa)-c2*const[i]
                        for i in range(Q))
            # The type-2 term evaluates to zero at Z. Thus the sum of
            # the other two evaluated terms must be zero.
            for bs in buckets.get(key(val[0], aa, -sign), []):
                tested += 1
                c = tuple((rhs[i]+sum(response[1][j][i] for j in bs)) % P
                          for i in range(Q))
                # c is the nonnegative multiplicity vector of the
                # negative-orientation type-2 tiles, with total -c2<P.
                if max(c) <= -c2 and sum(c) == -c2:
                    survivors += 1
        observed[(c0,c1,c2)] = (tested, survivors)
        print((c0,c1,c2), "root-matching cases", tested, "survivors", survivors)
    assert observed == {(-1,3,-25):(2,0), (1,4,-23):(15,0), (3,5,-21):(42996,0)}
    print("PASS: no parity-bearing balanced outer component of size <=32")


if __name__ == "__main__":
    main()
