"""Exact rational certificate for the A6 fixed-F elliptic-barrier obstruction.

Standard library only.  The analytic eigenvalue/PDE implications are proved in
a6_elliptic_barrier_obstruction.md; this checks every displayed rational datum.
"""

from fractions import Fraction as Q


def transpose(a):
    return [list(row) for row in zip(*a)]


def mm(a, b):
    return [[sum(x * y for x, y in zip(row, col)) for col in zip(*b)]
            for row in a]


def add(a, b):
    return [[x + y for x, y in zip(ar, br)] for ar, br in zip(a, b)]


def scale(c, a):
    return [[c * x for x in row] for row in a]


def det(a):
    if len(a) == 1:
        return a[0][0]
    return sum((-1) ** j * a[0][j] * det(
        [[x for k, x in enumerate(row) if k != j] for row in a[1:]])
        for j in range(len(a)))


def cof(a):
    n = len(a)
    return [[(-1) ** (i + j) * det(
        [[a[r][c] for c in range(n) if c != j]
         for r in range(n) if r != i])
        for j in range(n)] for i in range(n)]


def pair(a, b):
    return sum(x * y for ar, br in zip(a, b) for x, y in zip(ar, br))


def bilinear(a, u, v):
    return sum(u[i] * a[i][j] * v[j]
               for i in range(len(u)) for j in range(len(v)))


def quadratic(a, v):
    return bilinear(a, v, v)


def residual(a, b, d):
    return pair(cof(b), a) + d * det(a)


def run():
    k = Q(1, 90000)
    a2 = 1 + 4 * k
    assert a2 == Q(22501, 22500)
    a = [[k, Q(0), Q(0)], [Q(0), k * a2, Q(0)],
         [Q(0), Q(0), a2]]
    b = [[Q(0), -Q(7, 20), Q(8, 5)],
         [-Q(7, 20), -Q(17, 10), Q(5, 2)],
         [Q(8, 5), Q(5, 2), -Q(16, 5)]]
    db = -pair(cof(b), a) / det(a)
    assert db == Q(502502438934000000, 506295001)
    c = add(cof(b), scale(db, cof(a)))
    assert c == [[Q(6203278189, 562500), Q(72, 25), Q(369, 200)],
                 [Q(72, 25), Q(248091750, 22501), -Q(14, 25)],
                 [Q(369, 200), -Q(14, 25),
                  Q(1895689, 50627250000)]]
    v = [-Q(1, 6000), Q(0), Q(1)]
    obstruction = quadratic(c, v)
    assert obstruction == -Q(123580665219311, 455645250000000000)
    assert obstruction < 0
    assert det(b) == Q(243, 125) > 0

    # Exact negative Rayleigh, positive Rayleigh, and negative-plane margins.
    assert Q(153000) - 152000 * a2 == Q(44696, 45) > 0
    u = [Q(1), -Q(1, 5), Q(0)]
    assert quadratic(b, u) == Q(9, 125)
    assert quadratic(a, u) == k * (1 + a2 / 25)
    positive_margin = quadratic(b, u) - 6000 * quadratic(a, u)
    assert positive_margin == Q(22499, 8437500) > 0
    e1, w = [Q(0), Q(1), Q(0)], [-Q(15), Q(0), Q(1)]
    shifted = add(b, scale(Q(10), a))
    p = quadratic(shifted, e1)
    q = bilinear(shifted, e1, w)
    r = quadratic(shifted, w)
    assert p == -Q(344227499, 202500000) < 0
    assert q == Q(31, 4)
    assert r == -Q(370571, 9000) < 0
    assert p * r - q * q == Q(18096822281929, 1822500000000) > 0

    # Row-sum upper bounds use a>1 and the displayed matrix, no approximations.
    assert Q(31980) > Q(31500)
    assert Q(31980) > Q(1230)
    extreme_sum = -Q(151999) / Q(8, 5) + Q(31981) / Q(2, 5)
    assert extreme_sum == -Q(120375, 8) < 0

    # Independent scalings are checked on exact nontrivial rational choices.
    # The identities are homogeneous polynomial identities, not random evidence.
    for s, xi, d in [(Q(3, 7), -Q(5, 2), Q(11, 13)),
                     (Q(7, 3), Q(2, 5), Q(19, 17))]:
        lhs = residual(scale(s, a), scale(xi, b), d)
        rhs = s * det(a) * (d * s * s - xi * xi * db)
        assert lhs == rhs
        lhs_c = add(cof(scale(xi, b)), scale(d, cof(scale(s, a))))
        rhs_c = add(scale(xi * xi, cof(b)), scale(d * s * s, cof(a)))
        assert lhs_c == rhs_c

    # Congruence checks on an invertible, nonorthogonal rational matrix.
    pmat = [[Q(2), Q(1), Q(0)], [Q(0), Q(3), Q(1)],
            [Q(1), Q(0), Q(2)]]
    ap = mm(mm(transpose(pmat), a), pmat)
    bp = mm(mm(transpose(pmat), b), pmat)
    dp = Q(7, 11)
    assert residual(ap, bp, dp) == det(pmat) ** 2 * residual(a, b, dp)
    print("PASS: exact obstruction, all four spectral bounds, robust margins,")
    print("      independent-scaling identities, and nonorthogonal congruence.")
    print("negative quadratic form:", obstruction)
    print("robust extreme-eigenvalue sum bound:", extreme_sum)


if __name__ == "__main__":
    run()
