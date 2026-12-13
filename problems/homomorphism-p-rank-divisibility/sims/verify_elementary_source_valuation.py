#!/usr/bin/env python3
"""Reproduce the finite group counts used in the elementary-source valuation note.

Pure Python; no external dependencies.  The script checks the two 2-group
constructions by explicit multiplication and commuting-tuple enumeration,
checks the odd-prime Heisenberg counts for small primes, and checks the
Jordan-block semidirect-product valuation formula arithmetically.
"""
from itertools import product


def vp(n, p):
    v = 0
    while n and n % p == 0:
        n //= p
        v += 1
    return v, n


def count_homs_cpd(elements, mul, identity, p, d):
    """Count homomorphisms C_p^d -> H as ordered commuting p-torsion tuples."""
    torsion = [x for x in elements if mul(x, x) == identity] if p == 2 else [
        x for x in elements if power(x, p, mul, identity) == identity
    ]
    commutes = {
        x: {y for y in torsion if mul(x, y) == mul(y, x)}
        for x in torsion
    }

    def extend(prefix):
        if len(prefix) == d:
            return 1
        allowed = set(torsion)
        for x in prefix:
            allowed.intersection_update(commutes[x])
        return sum(extend(prefix + [x]) for x in allowed)

    return extend([])


def power(x, n, mul, identity):
    out = identity
    for _ in range(n):
        out = mul(out, x)
    return out


def q8_mul(x, y):
    """Q8 with basis 0=1, 1=i, 2=j, 3=k and a sign bit."""
    b, s = x
    c, t = y
    sign = s ^ t
    if b == 0:
        return c, sign
    if c == 0:
        return b, sign
    if b == c:
        return 0, sign ^ 1
    positive = {(1, 2): 3, (2, 3): 1, (3, 1): 2}
    if (b, c) in positive:
        return positive[(b, c)], sign
    return positive[(c, b)], sign ^ 1


def q8_c4_central_product():
    """(Q8 x C4)/<(-1,c^2)> in normal forms (q,c^e), e in {0,1}."""
    qs = list(product(range(4), range(2)))
    elements = [(q, e) for q in qs for e in range(2)]
    identity = ((0, 0), 0)

    def mul(x, y):
        (q, e), (r, f) = x, y
        qr = q8_mul(q, r)
        if e and f:
            qr = (qr[0], qr[1] ^ 1)
        return qr, e ^ f

    return elements, mul, identity


def extraspecial_plus():
    """Plus-type extraspecial group 2_{+}^{1+4}, order 32.

    Elements are (v,z), v=(a,b,c,d) in F_2^4, z in F_2, with
    cocycle a*b' + c*d'.  Its square map is q(v)=ab+cd.
    """
    elements = [(v, z) for v in range(16) for z in range(2)]
    identity = (0, 0)

    def mul(x, y):
        v, z = x
        w, t = y
        a = (v >> 0) & 1
        c = (v >> 2) & 1
        bp = (w >> 1) & 1
        dp = (w >> 3) & 1
        cocycle = (a * bp + c * dp) & 1
        return v ^ w, z ^ t ^ cocycle

    return elements, mul, identity


def heisenberg(p):
    elements = list(product(range(p), repeat=3))
    identity = (0, 0, 0)

    def mul(x, y):
        a, b, c = x
        A, B, C = y
        return ((a + A) % p, (b + B) % p, (c + C + a * B) % p)

    return elements, mul, identity


def heisenberg_formula(p, d):
    return p**d * (1 + (p + 1) * (p**d - 1))


def q8_c4_formula(d):
    return 1 + 7 * (2**d - 1) + 3 * (2**d - 1) * (2**d - 2)


def extraspecial_plus_formula(d):
    f = 1 + 9 * (2**d - 1) + 6 * (2**d - 1) * (2**d - 2)
    return 2**d * f


def jordan_semidirect_formula(p, d, ell):
    return p**(d * ell) + (p**d - 1) * p**(d + ell - 1)


def main():
    q_elements, q_mul, q_id = q8_c4_central_product()
    for d in (2, 3, 4):
        actual = count_homs_cpd(q_elements, q_mul, q_id, 2, d)
        expected = q8_c4_formula(d)
        assert actual == expected, (d, actual, expected)
        assert vp(actual, 2)[0] == d + 1

    e_elements, e_mul, e_id = extraspecial_plus()
    for d in (3, 4):
        actual = count_homs_cpd(e_elements, e_mul, e_id, 2, d)
        expected = extraspecial_plus_formula(d)
        assert actual == expected, (d, actual, expected)
        assert vp(actual, 2)[0] == d + 2

    for p, d in ((3, 2), (3, 3), (5, 2)):
        h_elements, h_mul, h_id = heisenberg(p)
        actual = count_homs_cpd(h_elements, h_mul, h_id, p, d)
        expected = heisenberg_formula(p, d)
        assert actual == expected, (p, d, actual, expected)
        assert vp(actual, p)[0] == d + 1

    for p, d, ell in ((5, 3, 2), (5, 3, 3), (7, 4, 2), (7, 4, 3), (7, 4, 4)):
        n = jordan_semidirect_formula(p, d, ell)
        assert vp(n, p)[0] == d + ell - 1

    print("Q8*C4 counts:", [q8_c4_formula(d) for d in (2, 3, 4)])
    print("plus extraspecial counts:", [extraspecial_plus_formula(d) for d in (3, 4)])
    print("Heisenberg checks:", [(p, d, heisenberg_formula(p, d)) for p, d in ((3, 2), (3, 3), (5, 2))])
    print("Jordan-block valuation checks: OK")


if __name__ == "__main__":
    main()
