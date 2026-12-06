#!/usr/bin/env python3
"""Exact rank diagnostic for squared multiplication in the signed exterior algebra.

This checks both the literal product and the analytic rank factorization over
prime fields.  The proof works over every finite field; samples are not a proof.
"""
import argparse
import random


def contract(z, u, n, p):
    out = [0] * (1 << n)
    for mask, a in enumerate(u):
        if not a:
            continue
        for j, b in enumerate(z):
            if b and (mask >> j) & 1:
                sign = -1 if (mask & ((1 << j) - 1)).bit_count() & 1 else 1
                out[mask ^ (1 << j)] += sign * a * b
    return [v % p for v in out]


def prod(x, y, n, p, s):
    u, z = x[:1 << n], x[1 << n:]
    w, t = y[:1 << n], y[1 << n:]
    c, d = contract(t, u, n, p), contract(z, w, n, p)
    return [(a + s * b) % p for a, b in zip(c, d)] + [
        (w[0] * a + s * u[0] * b) % p for a, b in zip(z, t)
    ]


def square_formula(y, x, n, p, s):
    u, z = y[:1 << n], y[1 << n:]
    w, t = x[:1 << n], x[1 << n:]
    a = u[0]
    cz_u = contract(z, u, n, p)
    ct_u = contract(t, u, n, p)
    ct_cz_u = contract(t, cz_u, n, p)
    cz_w = contract(z, w, n, p)
    return [(w[0]*b + s*a*c - s*d) % p
            for b, c, d in zip(cz_u, ct_u, ct_cz_u)] + [
        ((ct_u[0] + s*cz_w[0] + s*a*w[0])*b + a*a*c) % p
        for b, c in zip(z, t)
    ]


def rank(vectors, p):
    basis = {}
    for vector in vectors:
        w = [a % p for a in vector]
        for j in range(len(w)):
            a = w[j]
            if not a:
                continue
            if j in basis:
                w = [(b-a*c) % p for b,c in zip(w, basis[j])]
            else:
                inv = pow(a, -1, p)
                basis[j] = [(b*inv) % p for b in w]
                break
    return len(basis)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--trials', type=int, default=20)
    parser.add_argument('--max-n', type=int, default=6)
    parser.add_argument('--seed', type=int, default=1704067)
    args = parser.parse_args()
    rng = random.Random(args.seed)
    vectors = squares = sharp = 0
    for n in range(1, args.max_n + 1):
        d = (1 << n) + n
        basis = [[int(i == j) for i in range(d)] for j in range(d)]
        for p in (2, 3, 5, 7):
            for s in (1, -1):
                # y=(1+w_1,v_1) has rank exactly n+1 for both signs.
                y0 = [0] * d
                y0[0] = y0[1] = y0[1 << n] = 1
                for idx in range(args.trials + 1):
                    y = y0 if idx == 0 else [rng.randrange(p) for _ in range(d)]
                    cols = []
                    for x in basis:
                        got = prod(y, prod(y, x, n, p, s), n, p, s)
                        assert got == square_formula(y, x, n, p, s)
                        cols.append(got)
                        vectors += 1
                    r = rank(cols, p)
                    assert r <= n + 1, (n, p, s, r)
                    squares += 1
                    if idx == 0:
                        assert r == n + 1, (n, p, s, r)
                        sharp += 1
    print(f'PASS {squares} squares, {vectors} exact basis-image comparisons, '
          f'{sharp} sharp-rank witnesses; seed {args.seed}')

if __name__ == '__main__':
    main()
