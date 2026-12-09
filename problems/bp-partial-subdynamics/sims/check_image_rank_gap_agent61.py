"""Finite checks for the Agent61 analytic image-rank gap (not proof premises)."""
from itertools import product
from math import prod


def U(y, op, matrix):
    # m=1 compute/uncompute, including all dirty workspace assignments.
    z, f, g, o = y
    f ^= matrix(z)
    z ^= 1
    g ^= matrix(z)
    o ^= op(f, g)
    g ^= matrix(z)
    z ^= 1
    f ^= matrix(z)
    return z, f, g, o


def check():
    cases = 0
    for op in (lambda x, y: x & y, lambda x, y: x | y):
        for tbl in product(range(2), repeat=2):
            phi = op(*tbl)
            matrix = lambda z: tbl[z]
            for k in range(3, 6):
                D = 1 << k
                for y in product(range(2), repeat=4):
                    for a in range(2):
                        for t in range(D):
                            v = t
                            for J in (lambda t: -t % D, lambda t: (1-t) % D):
                                for z in product(range(2), repeat=4):
                                    y0 = tuple(u ^ w for u, w in zip(y, z))
                                    e = U(y0, op, matrix)[-1]
                                    d = int(not any(y0))
                                    if ((a ^ d) - a) * e:
                                        v = J(v)
                            assert v == (t + phi) % D
                            cases += 1
                H = lambda t: 0 if t == 1 else t
                images = []
                for t in range(D):
                    for _ in range(D):
                        t = H((t + phi) % D)
                    images.append(t)
                assert len(set(images)) == (1 if phi else D-1)
    print("dirty workspace sweep cases:", cases)
    for k in range(3, 9):
        D = 1 << k
        primes = [2, 3, 5, 7, 11, 13, 17]
        s = len(primes)
        ratios = []
        for p in primes:
            b = k + (s*p-1).bit_length()
            N = 1 << b
            q = N // p
            for x in range(N):
                y = x if x >= q*p else x//p*p + (x%p+1)%p
                assert (x >= q*p) == (y >= q*p)
                assert (x == y if x >= q*p else y//p == x//p)
            ratios.append((p*q, N))
        num = prod(a for a, b in ratios)
        den = prod(b for a, b in ratios)
        assert (den-num)*D < den
        assert num + (den-num)*(D-1) < 2*den
    print("widened clock exact ratios k=3..8: PASS")


if __name__ == "__main__":
    check()
