"""Exact coefficient certificate for the A118 quantitative dispersion theorem.

No bounded scan of r or j>=33. Polynomial arithmetic over Z only.
"""
from collections import defaultdict


class P(dict):
    def __init__(self, a=0):
        if isinstance(a, int):
            a = {(0, 0): a}
        super().__init__((k, v) for k, v in dict(a).items() if v)

    def __add__(a, b):
        b = P(b)
        d = defaultdict(int, a)
        for k, v in b.items():
            d[k] += v
        return P(d)

    __radd__ = __add__

    def __neg__(a):
        return P((k, -v) for k, v in a.items())

    def __sub__(a, b):
        return a + -P(b)

    def __rsub__(a, b):
        return P(b) + -a

    def __mul__(a, b):
        b = P(b)
        d = defaultdict(int)
        for (i, j), v in a.items():
            for (k, l), w in b.items():
                d[i+k, j+l] += v*w
        return P(d)

    __rmul__ = __mul__

    def __pow__(a, n):
        assert n >= 0
        c = P(1)
        while n:
            if n & 1:
                c = c*a
            n //= 2
            if n:
                a = a*a
        return c


def inverse(q, r, e, nm, jnum, jden):
    # q,r,e are scaled by M; nm=n*M; j=J/K.
    U = (2*q-r)*(4*q-r)
    F = r*r+nm*q
    A = 2*U+(8*q-6*r-nm)*e
    B = 2*F
    C = e*(e+2*q)
    T = F
    J, K = jnum, jden
    L = B*B*K*(C*J-T*K)
    N = C*A*A*J*J-B*B*T*K*K
    H = A*A*T-B*B*C
    S = A*q+B*e
    Z = 2*A*A*J*(C*J-T*K)-N
    W = N-2*L
    V = 4*B*L*L-A*N*(N+2*L)
    return (q*H*V+S*((H+2*C*B*B)*W*W-4*H*(N-L)*L)
            -2*C*A*(3*q-r)*B*B*W*Z)


def check(p, label, sign=None):
    c = p.get((0, 0), 0)
    assert c != 0, label
    actual = 1 if c > 0 else -1
    assert sign is None or actual == sign, label
    assert all(actual*v > 0 for v in p.values()), label
    return len(p)


def main():
    X = P({(1, 0): 1})
    Y = P({(0, 1): 1})
    total = 0
    coeffs = 0
    for n in range(1, 5):
        for j in range(1, 16):
            d = 16-j
            r = 5000+X
            M = 4*n*d*j
            q = 3*j*(4*d*r*r+16*r*n+n*n)
            e = 2*n*d*(8*r+n)
            coeffs += check(inverse(q, M*r, e, n*M, P(j), P(1)), ('positive', n, j))
            total += 1
        for j in range(17, 33):
            d = j-16
            r = 5000+X
            M = 4*n*d*j
            q = 3*j*(4*d*r*r-16*r*n-n*n)
            e = 2*n*d*(8*r+n)
            coeffs += check(inverse(q, M*r, e, n*M, P(j), P(1)), ('negative', n, j), -1)
            total += 1
        j = 33+Y
        d = j-16
        r = j*j+X
        M = 4*n*d*j
        q = 3*j*(4*d*r*r-16*r*n-n*n)
        e = 2*n*d*(8*r+n)
        count = check(inverse(q, M*r, e, n*M, j, P(1)), ('bivariate', n), 1)
        assert count == 2618
        coeffs += count
        total += 1
        for e in range(1, 3):
            r = 5000+X
            M = 2*n
            q = 3*(2*r*r-e*(8*r+n))
            coeffs += check(inverse(q, M*r, P(M*e), n*M, 8*r+n, P(2*e)),
                            ('balanced', n, e), -1)
            total += 1
    assert total == 136
    print(f'PASS: {total} exact unbounded polynomial sign families; {coeffs} nonzero integer coefficients')


if __name__ == '__main__':
    main()
