"""Finite diagnostics for the explicit sharp universal rank family.
Run: python3 sharp_universal_rank_agent22.py
The proof is symbolic over every field; these tests are not its basis.
"""


def conv(a, b):
    c = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                c[i + j] += x * y
    return c


def residual(g, h):
    a = conv([1] * len(g), [x * y for x, y in zip(g, h)])
    b = conv(g, h)
    return [x - y for x, y in zip(a, b)]


def rank_mod(columns, p):
    basis = {}
    for column in columns:
        v = [x % p for x in column]
        for j in range(len(v)):
            if not v[j]:
                continue
            if j not in basis:
                c = pow(v[j], -1, p)
                basis[j] = [(x * c) % p for x in v]
                break
            c = v[j]
            v = [(x - c * y) % p for x, y in zip(v, basis[j])]
    return len(basis)


def unit(n, *positions):
    a = [0] * n
    for i in positions:
        a[i] = 1
    return a


def check(k, q):
    t, m = 2 * k, 4 * k
    n = m * q
    g = ([0, 1] * k + [1, 0] * k) * q
    ell = n - t - 2
    allowed = set(range(0, t, 2)) | set(range(t + 1, m - 1, 2))
    indices = [i for i in range(ell + 1) if i % m in allowed]
    assert len(indices) == (2 * k - 1) * q - k + 1
    assert {ell - i for i in indices} == set(indices)
    for i in indices:
        h = unit(n, i, i + 1, i + t, i + t + 1)
        assert not any(residual(g, h))
    full = [residual(g, unit(n, i)) for i in range(n)]
    sym = [residual(g, unit(n, i, n - 1 - i)) for i in range(1, n // 2)]
    dis = []
    for i in range(1, n // 2):
        h = unit(n, i, n - 1 - i)
        dis.append(sym[i - 1] + [h[j] - h[j - 1] for j in range(1, n)
                                 if g[j] != g[j - 1]])
    d = n // 2 - 1
    expected = k * q + (k + q + 1) // 2 - 1
    for p in (2, 3, 5, 7, 1009):
        assert rank_mod(full, p) == n - len(indices), (k, q, p, 'full')
        assert rank_mod(sym, p) == expected, (k, q, p, 'symmetric')
        assert rank_mod(dis, p) == d - (q - 1) // 2, (k, q, p, 'disjoint')
    return n, len(indices)


if __name__ == '__main__':
    results = [check(k, q) for k in range(1, 6) for q in range(1, 6)]
    print(f'PASS: {len(results)} families; {sum(m for _, m in results)} '
          'integer monomial identities; 375 modular rank checks '
          '(full, symmetric normalized, and disjoint).')
