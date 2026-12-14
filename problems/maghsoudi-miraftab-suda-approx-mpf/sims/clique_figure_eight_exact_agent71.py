"""Exact integer checks for the all-order mixed-residue figure-eight theorem."""


def multiply(A, B):
    columns = list(zip(*B))
    return [[sum(x * y for x, y in zip(row, col)) for col in columns] for row in A]


def construct(a, b):
    assert a >= 1 and b >= 0
    m, l = 4 * a + 1, 4 * b + 2
    n = m + l
    A = [[int((j - i) % m in (1, m - 1)) for j in range(m)] for i in range(m)]
    differences = {4 * r + t for r in range(a) for t in (2, 3)}
    D = [[int((j - i) % m in differences) for j in range(m)] for i in range(m)]
    k = [D[i][0] for i in range(m)]
    u = [1 - x for x in k]
    p = [int(i % 4 in (0, 1)) for i in range(l)]
    q = [1 - x for x in p]
    d = [int(i in (0, l - 1)) for i in range(l)]
    F = [[int(abs(i - j) == 1) for j in range(l)] for i in range(l)]
    R = [[0] * l for _ in range(l)]
    for i in range(l):
        for j in range(i, l):
            if i % 2 == 0 and j % 2 == 1:
                R[i][j] = R[j][i] = (-1) ** ((j - i - 1) // 2)
    assert multiply(F, R) == [[int(i == j) for j in range(l)] for i in range(l)]
    G = [[int(p[i] != p[j]) + R[i][j] for j in range(l)] for i in range(l)]
    X = [[k[i] * q[j] + u[i] * p[j] for j in range(l)] for i in range(m)]
    B = [[0] * n for _ in range(n)]
    C = [[0] * n for _ in range(n)]
    for i in range(m):
        for j in range(m):
            B[i][j], C[i][j] = A[i][j], D[i][j]
    for i in range(l):
        B[0][m + i] = B[m + i][0] = d[i]
        for j in range(l):
            B[m + i][m + j], C[m + i][m + j] = F[i][j], G[i][j]
        for j in range(m):
            C[j][m + i] = C[m + i][j] = X[j][i]
    for factor in (B, C):
        assert all(factor[i][j] in (0, 1) for i in range(n) for j in range(n))
        assert all(factor[i][i] == 0 for i in range(n))
        assert all(factor[i][j] == factor[j][i] for i in range(n) for j in range(n))
    z = [1 - 2 * x for x in k] + [1 - 2 * x for x in p]
    assert sum(z) == -1
    assert all(sum(B[i][j] * z[j] for j in range(n)) == 0 for i in range(n))
    P = multiply(B, C)
    errors = 0
    for i in range(n):
        for j in range(n):
            expected = 0
            if i == 0:
                expected = 2 * (u[j] if j < m else p[j - m])
            if i >= m and i == j:
                expected = 2
            actual = P[i][j] - int(i != j)
            assert actual == expected, (a, b, i, j, actual, expected)
            errors += actual != 0
    assert errors == 2 * a + 6 * b + 5
    return n, errors


if __name__ == "__main__":
    count = 0
    for a in range(1, 7):
        for b in range(7):
            n, errors = construct(a, b)
            count += 1
            print(f"a={a} b={b} n={n} errors={errors} PASS")
    print(f"{count} exact figure-eight constructions PASS")
