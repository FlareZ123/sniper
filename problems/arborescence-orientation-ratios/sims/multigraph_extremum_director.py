"""Exact small-order diagnostic for the Director multigraph ratio theorem."""
import itertools
from fractions import Fraction


def det(matrix):
    a = [list(map(Fraction, row)) for row in matrix]
    d = Fraction(1)
    for i in range(len(a)):
        j = next((j for j in range(i, len(a)) if a[j][i]), None)
        if j is None:
            return 0
        if j != i:
            a[i], a[j] = a[j], a[i]
            d = -d
        pivot = a[i][i]
        d *= pivot
        for j in range(i + 1, len(a)):
            q = a[j][i] / pivot
            for k in range(i + 1, len(a)):
                a[j][k] -= q * a[i][k]
    assert d.denominator == 1
    return int(d)


def main():
    num = eq = 0
    for n in (3, 4):
        edges = list(itertools.combinations(range(n), 2))
        for mult in itertools.product(range(3), repeat=len(edges)):
            deg = [sum(x for e, x in zip(edges, mult) if i in e)
                   for i in range(n)]
            if any(d == 0 or d % 2 for d in deg):
                continue
            U = [[0] * n for _ in range(n)]
            for (i, j), x in zip(edges, mult):
                U[i][i] += x
                U[j][j] += x
                U[i][j] -= x
                U[j][i] -= x
            if not det([row[1:] for row in U[1:]]):
                continue
            vals = []
            for split in itertools.product(*(range(x + 1) for x in mult)):
                L = [[0] * n for _ in range(n)]
                for (i, j), x, y in zip(edges, mult, split):
                    L[i][i] += y
                    L[j][j] += x - y
                    L[i][j] -= y
                    L[j][i] -= x - y
                if any(L[i][i] * 2 != deg[i] for i in range(n)):
                    continue
                vals.append(det([row[1:] for row in L[1:]]))
            assert vals and n * max(vals) <= 2 ** (n - 1) * min(vals)
            equal = n * max(vals) == 2 ** (n - 1) * min(vals)
            expected = all(x in (0, 2) for x in mult) and all(d == 4 for d in deg)
            assert equal == expected, (n, mult, vals)
            eq += equal
            num += 1
    assert (num, eq) == (83, 4)
    print("PASS", num, "connected Eulerian multigraphs,", eq, "extremal cases")


if __name__ == "__main__":
    main()
