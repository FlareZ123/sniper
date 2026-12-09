#!/usr/bin/env python3
"""Finite diagnostics for the rectangular determinant parity theorem.
Requires Python 3 and NumPy. All reported enumerations use exact prime-field
arithmetic; sampled families are not a proof of the general theorem.
"""
from itertools import product, combinations_with_replacement
import numpy as np


def matrices(q, d, r):
    n = q ** (d * r)
    t = np.arange(n, dtype=np.int64)[:, None]
    return ((t // (q ** np.arange(d * r, dtype=np.int64))) % q).reshape(n, d, r)


def invertible(a, q):
    a = a.copy() % q
    live = np.ones(len(a), dtype=bool)
    n = a.shape[1]
    idx = np.arange(len(a))
    for i in range(n):
        p = i + np.argmax(a[:, i:, i] != 0, axis=1)
        live &= a[idx, p, i] != 0
        old = a[:, i, :].copy()
        a[:, i, :] = a[idx, p, :]
        a[idx, p, :] = old
        iv = np.array([0] + [pow(x, -1, q) for x in range(1, q)])
        a[:, i, :] = a[:, i, :] * iv[a[:, i, i], None] % q
        a[:, i+1:, :] = (a[:, i+1:, :] - a[:, i+1:, i, None] * a[:, i:i+1, :]) % q
    return live


def good(X, B, q, A=None):
    r = X.shape[2]
    if A is None:
        A = np.eye(r, dtype=np.int64)
    return invertible(B @ X + A, q)


def main():
    rng = np.random.default_rng(291206)
    exhaustive = sampled = affine = sharp = 0
    for q, d, r in [(2, 1, 1), (2, 1, 2), (2, 2, 2), (2, 1, 3), (3, 1, 2), (3, 2, 1), (3, 2, 2), (5, 1, 2)]:
        X, Bs = matrices(q, d, r), matrices(q, r, d)
        masks = [good(X, B, q) for B in Bs]
        for ids in combinations_with_replacement(range(len(Bs)), d + r - 2):
            v = np.ones(len(X), dtype=bool)
            for i in ids:
                v &= masks[i]
            c = int(v.sum())
            assert c % q == 0 and c >= q, (q, d, r, ids, c)
            exhaustive += 1
    for q, d, r, trials in [(2, 2, 3, 512), (2, 3, 2, 512), (2, 3, 3, 512), (2, 3, 4, 192), (2, 4, 4, 4), (3, 2, 3, 128), (3, 3, 2, 128), (3, 3, 3, 8), (5, 2, 2, 128)]:
        X = matrices(q, d, r)
        for _ in range(trials):
            v = np.ones(len(X), dtype=bool)
            w = v.copy()
            for _ in range(d + r - 2):
                B = rng.integers(q, size=(r, d), dtype=np.int64)
                A = rng.integers(q, size=(r, r), dtype=np.int64)
                v &= good(X, B, q)
                w &= good(X, B, q, A)
            c = int(v.sum())
            assert c % q == 0 and c >= q, (q, d, r, c)
            assert int(w.sum()) % q == 0, (q, d, r, int(w.sum()))
            sampled += 1
            affine += 1
    for d, r in product(range(1, 6), repeat=2):
        if d * r > 16:
            continue
        X = matrices(2, d, r)
        v = np.ones(len(X), dtype=bool)
        for s in range(d + r - 1):
            B = np.fromfunction(lambda j, i: (j+i == s), (r, d), dtype=int).astype(np.int64)
            v &= good(X, B, 2)
        assert int(v.sum()) == 1 and v[0]
        sharp += 1
    print(f'PASS: {exhaustive} exhaustive families, {sampled} seeded families, '
          f'{affine} seeded affine systems, {sharp} exact sharpness rectangles')


if __name__ == '__main__':
    main()
