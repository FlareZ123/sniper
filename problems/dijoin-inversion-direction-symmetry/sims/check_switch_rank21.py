#!/usr/bin/env python3
"""Independent F2 bitset diagnostic; not an asymptotic proof."""
from itertools import product
import random


def rank(rows):
    p = {}
    for x in rows:
        while x:
            j = x.bit_length() - 1
            if j in p:
                x ^= p[j]
            else:
                p[j] = x
                break
    return len(p)


def mul(rows, x):
    return sum(((r & x).bit_count() & 1) << i for i, r in enumerate(rows))


def columns(rows, m):
    return [mul(rows, 1 << i) for i in range(m)]


def null_basis(rows, m):
    a = [r for r in rows if r]
    j = 0
    piv = []
    for i in range(m):
        z = next((z for z in range(j, len(a)) if (a[z] >> i) & 1), None)
        if z is None:
            continue
        a[j], a[z] = a[z], a[j]
        for z in range(len(a)):
            if z != j and ((a[z] >> i) & 1):
                a[z] ^= a[j]
        piv.append(i)
        j += 1
    return [(1 << i) | sum(((a[k] >> i) & 1) << p for k, p in enumerate(piv))
            for i in range(m) if i not in piv]


def sym(bits, m):
    rows = [0] * m
    k = 0
    for i in range(m):
        for j in range(i, m):
            if (bits >> k) & 1:
                rows[i] |= 1 << j
                rows[j] |= 1 << i
            k += 1
    return rows


def inverse(a):
    n = len(a)
    w = [a[i] | (1 << (n+i)) for i in range(n)]
    for i in range(n):
        j = next((j for j in range(i, n) if (w[j] >> i) & 1), None)
        if j is None:
            return None
        w[i], w[j] = w[j], w[i]
        for j in range(n):
            if j != i and ((w[j] >> i) & 1):
                w[j] ^= w[i]
    return [x >> n for x in w]


def independent_pairs(pairs):
    piv = {}
    for y, x in pairs:
        while y:
            k = y.bit_length()-1
            if k not in piv:
                piv[k] = (y, x)
                break
            z, w = piv[k]
            y, x = y ^ z, x ^ w
    return list(piv.values())


def check(a, ai, delta):
    n = len(a)
    low = (1 << n)-1
    swap = lambda x: ((x & low) << n) | (x >> n)
    omega = lambda x, y: (swap(x) & y).bit_count() & 1
    T = delta[n:] + delta[:n]
    tcols = columns(T, 2*n)
    W = independent_pairs((y, 1 << i) for i, y in enumerate(tcols))
    def h(u, y, pre):
        return omega(u, pre ^ (y & (low << n)))
    for u, ux in W:
        for v, vx in W:
            assert h(u, v, vx) ^ h(v, u, ux) == omega(u, v)
    # U = K intersect im(T) via the graph residual map on preimages.
    residcols = [(y >> n) ^ mul(a, y & low) for y in tcols]
    resid = columns(residcols, n)
    U = independent_pairs((mul(T, x), x) for x in null_basis(resid, 2*n))
    H = [sum(h(u, v, vx) << j for j, (v, vx) in enumerate(U)) for u, _ in U]
    M = [a[i] | (1 << (n+i)) for i in range(n)] + [
        (1 << i) | (ai[i] << n) for i in range(n)]
    assert rank([x ^ y for x, y in zip(M, delta)]) == n + len(W) - 2*len(U) + rank(H)


def check_order(p, diag):
    N = len(p)
    pos = [0]*N
    for j, v in enumerate(p):
        pos[v] = j
    S = [sum(((i != j and ((i < j) != (pos[i] < pos[j]))) or
              (i == j and ((diag >> i) & 1))) << j for j in range(N)) for i in range(N)]
    X = [sum((((S[i] ^ S[i+1]) >> p[j]) ^
              ((S[i] ^ S[i+1]) >> p[j+1])) % 2 << j for j in range(N-1))
         for i in range(N-1)]
    assert max(map(int.bit_count, X), default=0) <= 8
    assert max(map(int.bit_count, columns(X, N-1)), default=0) <= 8
    broken = 0
    for i, row in enumerate(X):
        if (pos[i]-pos[i+1]) % N not in (1, N-1):
            broken += 1
            assert row != 0
    assert broken <= sum(bool(row) for row in X) <= 8*rank(S)


def main():
    rng = random.Random(2105241)
    count = 0
    for n in (1, 2):
        for x in range(1 << (n*(n+1)//2)):
            a = sym(x, n)
            ai = inverse(a)
            if ai is None:
                continue
            for y in range(1 << (n*(2*n+1))):
                check(a, ai, sym(y, 2*n))
                count += 1
    print('exhaustive kernel/symmetrization pairs:', count)
    count = 0
    for n in range(3, 21):
        for _ in range(300):
            while True:
                a = sym(rng.getrandbits(n*(n+1)//2), n)
                ai = inverse(a)
                if ai is not None:
                    break
            check(a, ai, sym(rng.getrandbits(n*(2*n+1)), 2*n))
            count += 1
    print('seeded kernel/symmetrization pairs:', count)
    for _ in range(1200):
        N = rng.randrange(3, 81)
        cuts = sorted({0, N, *[rng.randrange(N) for _ in range(rng.randrange(1, N))]})
        blocks = [list(range(x, y)) for x, y in zip(cuts, cuts[1:])]
        for b in blocks:
            if rng.randrange(2):
                b.reverse()
        rng.shuffle(blocks)
        p = sum(blocks, [])
        s = rng.randrange(N)
        p = p[s:] + p[:s]
        check_order(p, rng.getrandbits(N))
    print('mixed adjacent-difference diagnostics: 1200; PASS')

if __name__ == '__main__':
    main()
