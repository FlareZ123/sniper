from fractions import Fraction
from itertools import combinations_with_replacement, product
from math import lcm, prod


def predicted(ds):
    ms = [d + 1 for d in ds]
    k = len(ds)
    L = lcm(2, *ms)
    p = n = z = 0
    for js in product(*(range(1, m) for m in ms)):
        t = (k * L // 2 - sum(j * (L // m) for j, m in zip(js, ms))) % (2 * L)
        if t in (L // 2, 3 * L // 2):
            z += 1
        elif L // 2 < t < 3 * L // 2:
            n += 1
        else:
            p += 1
    inc = 0
    for mask in range(1 << k):
        sub = [m for i, m in enumerate(ms) if mask >> i & 1]
        ell = lcm(*sub)
        if k % 2 or ell % 2 == 0:
            inc += (-1)**(k - len(sub)) * (prod(sub) // ell)
    assert z == inc
    return p, n, z


def literal(ds):
    points = list(product(*(range(d) for d in ds)))
    return [[Fraction(int(all(a <= b for a, b in zip(x, y))) +
                      int(all(b <= a for a, b in zip(x, y))))
             for y in points] for x in points]


def inertia(A):
    p = n = 0
    while A:
        d = len(A)
        i = next((i for i in range(d) if A[i][i]), None)
        if i is not None:
            v = A[i][i]
            p += int(v > 0)
            n += int(v < 0)
            rem = [j for j in range(d) if j != i]
            A = [[A[j][k] - A[j][i] * A[i][k] / v for k in rem] for j in rem]
            continue
        pair = next(((i, j) for i in range(d) for j in range(i+1, d) if A[i][j]), None)
        if pair is None:
            return p, n, d
        i, j = pair
        v = A[i][j]
        p += 1
        n += 1
        rem = [k for k in range(d) if k not in pair]
        A = [[A[a][b] - (A[a][i]*A[j][b] + A[a][j]*A[i][b]) / v
              for b in rem] for a in rem]
    return p, n, 0


if __name__ == '__main__':
    cases = 0
    for k in range(5):
        for ds in combinations_with_replacement(range(2, 7), k):
            if prod(ds) > 120:
                continue
            assert predicted(ds) == inertia(literal(ds)), ds
            cases += 1
    print(f'PASS {cases} factorization types; exact rational inertia and integer nullity')
