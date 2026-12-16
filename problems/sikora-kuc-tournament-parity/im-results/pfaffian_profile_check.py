from itertools import product
import random


def pf(A):
    n = len(A)
    if n == 0:
        return 1
    if n % 2:
        return 0
    total = 0
    for j in range(1, n):
        B = [[A[r][c] for c in range(n) if c not in (0, j)]
             for r in range(n) if r not in (0, j)]
        total += ((-1) ** (j + 1)) * A[0][j] * pf(B)
    return total


def make_matrix(n, bits):
    A = [[0] * n for _ in range(n)]
    k = 0
    for i in range(n):
        for j in range(i + 1, n):
            A[i][j] = 1 if (bits >> k) & 1 else -1
            A[j][i] = -A[i][j]
            k += 1
    return A


def edge_product(A, vertices=None):
    if vertices is None:
        vertices = list(range(len(A)))
    out = 1
    for ii, i in enumerate(vertices):
        for j in vertices[ii + 1:]:
            out *= A[i][j]
    return out


def cofactor_vector(A):
    n = len(A)
    out = []
    for i in range(n):
        B = [[A[r][c] for c in range(n) if c != i]
             for r in range(n) if r != i]
        out.append(((-1) ** i) * pf(B))
    return out


def check_even(n):
    total = 1 << (n * (n - 1) // 2)
    for bits in range(total):
        A = make_matrix(n, bits)
        if (pf(A) - edge_product(A)) % 4:
            raise AssertionError((n, bits, pf(A), edge_product(A)))
    return total


def check_odd(n, samples=None):
    total = 1 << (n * (n - 1) // 2)
    choices = range(total) if samples is None else (
        random.randrange(total) for _ in range(samples))
    count = 0
    for bits in choices:
        A = make_matrix(n, bits)
        p = cofactor_vector(A)
        P = edge_product(A)
        for i in range(n):
            d_in = sum(1 for j in range(n) if A[j][i] == 1)
            if (p[i] - P * ((-1) ** d_in)) % 4:
                raise AssertionError((n, bits, i, p[i], P, d_in))
        for i in range(n):
            if sum(A[i][j] * p[j] for j in range(n)) != 0:
                raise AssertionError(("kernel", n, bits, i, p))
        count += 1
    return count


if __name__ == "__main__":
    random.seed(141)
    report = {
        "even_exhaustive": {str(n): check_even(n) for n in (2, 4, 6)},
        "odd_exhaustive": {str(n): check_odd(n) for n in (3, 5)},
        "odd_random": {"7": check_odd(7, 10000), "9": check_odd(9, 1000)},
    }
    print(report)
