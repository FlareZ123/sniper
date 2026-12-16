"""Exact universal ratio-polynomial identity for binary three-spaces.

No field sampling and no external dependencies.  A 7-by-7 multiplication
matrix computes the norm of u*x^3+v*x+w modulo x^7+a*x^3+b*x+c.
Its determinant is computed by subset dynamic programming in characteristic
two, with sparse multivariate polynomials represented by sets of monomials.
"""

from collections import defaultdict

ZERO = frozenset()
ONE = frozenset({(0, 0, 0, 0, 0, 0)})


def var(i):
    e = [0] * 6
    e[i] = 1
    return frozenset({tuple(e)})


def add(p, q):
    return p ^ q


def mul(p, q):
    out = set()
    for a in p:
        for b in q:
            term = tuple(x + y for x, y in zip(a, b))
            if term in out:
                out.remove(term)
            else:
                out.add(term)
    return frozenset(out)


a, b, c, u, v, w = [var(i) for i in range(6)]
matrix = [[ZERO for _ in range(7)] for _ in range(7)]
for col in range(7):
    for coefficient, degree in ((w, col), (v, col + 1), (u, col + 3)):
        if degree <= 6:
            matrix[degree][col] ^= coefficient
        else:
            # x^7 = a*x^3 + b*x + c.  Degrees never exceed nine.
            shift = degree - 7
            for factor, row in ((a, shift + 3), (b, shift + 1), (c, shift)):
                matrix[row][col] ^= mul(coefficient, factor)

dp = {0: ONE}
for col in range(7):
    nxt = {}
    for mask, polynomial in dp.items():
        for row in range(7):
            if not (mask >> row & 1) and matrix[row][col]:
                key = mask | (1 << row)
                nxt[key] = add(nxt.get(key, ZERO), mul(polynomial, matrix[row][col]))
    dp = nxt
norm = dp[(1 << 7) - 1]

# Exponent order is a,b,c,u,v,w.  This is the displayed norm identity.
expected = frozenset({
    (3, 0, 0, 4, 0, 3), (2, 1, 0, 4, 2, 1),
    (2, 0, 1, 5, 0, 2), (2, 0, 1, 4, 3, 0),
    (1, 0, 2, 6, 0, 1), (1, 0, 0, 0, 4, 3),
    (0, 3, 0, 6, 0, 1), (0, 2, 1, 6, 1, 0),
    (0, 2, 0, 4, 0, 3), (0, 1, 0, 2, 0, 5),
    (0, 1, 0, 0, 6, 1), (0, 0, 3, 7, 0, 0),
    (0, 0, 2, 4, 2, 1), (0, 0, 1, 2, 1, 4),
    (0, 0, 1, 1, 4, 2), (0, 0, 1, 0, 7, 0),
    (0, 0, 0, 0, 0, 7),
})
assert norm == expected


def pmul(p, q):
    out = 0
    while q:
        bit = q & -q
        out ^= p << (bit.bit_length() - 1)
        q ^= bit
    return out


def ppow(p, k):
    out = 1
    for _ in range(k):
        out = pmul(out, p)
    return out


def pdiv(p, q):
    quotient = 0
    while p and p.bit_length() >= q.bit_length():
        shift = p.bit_length() - q.bit_length()
        quotient ^= 1 << shift
        p ^= q << shift
    assert p == 0
    return quotient


U = (1 << 8) | (1 << 4)
V = (1 << 8) | (1 << 2)
W = (1 << 8) | (1 << 1)
groups = defaultdict(int)
for ia, ib, ic, iu, iv, iw in norm:
    invariant = (ia + iu, ib + iv, ic + iw - 7)
    groups[invariant] ^= pmul(pmul(ppow(U, iu), ppow(V, iv)), ppow(W, iw))

names = {
    (7, 0, -4): "I", (6, 3, -6): "L^3", (1, 4, -4): "M",
    (4, 2, -4): "L^2", (2, 1, -2): "L", (0, 7, -6): "J",
    (0, 0, 0): "1",
}
assert set(groups) == set(names)
denominator = pmul(1 << 7, ppow(0b11, 7))
reduced = {names[key]: pdiv(value, denominator) for key, value in groups.items()}
coefficient = lambda degree: frozenset(name for name, value in reduced.items()
                                       if value >> degree & 1)
assert coefficient(42) == {"1"}
assert coefficient(38) == {"M"}
assert coefficient(36) == {"L", "J"}
assert coefficient(30) == {"I", "M", "L^2"}
assert coefficient(28) == {"1", "L^3", "L^2", "J"}
print("PASS: exact 7x7 norm determinant has 17 stated monomials")
print("PASS: division by T^7*(T+1)^7 is exact in every invariant group")
for degree in (42, 38, 36, 30, 28):
    print("r_" + str(degree), "=", "+".join(sorted(coefficient(degree))))
print("PASS: L^3+L^2+L = r_28+1+r_36, hence at most three scalar classes")
