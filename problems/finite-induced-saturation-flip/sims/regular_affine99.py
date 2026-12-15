#!/usr/bin/env python3
"""Exact diagnostics for odd-corank-one regular targets and conference graphs.

No third-party packages. Finite checks support, but do not replace,
the universal graph/linear-algebra proof in regular-affine-conference-agent99.md.
"""
from itertools import combinations
from random import Random
from fractions import Fraction


def bits(x):
    while x:
        bit = x & -x
        yield bit.bit_length() - 1
        x ^= bit


def apply(a, x):
    # Symmetric matrices: XOR the columns indexed by the support of x.
    y = 0
    for i in bits(x):
        y ^= a[i]
    return y


def rank(a):
    pivots = {}
    for x in a:
        while x:
            p = x.bit_length() - 1
            if p not in pivots:
                pivots[p] = x
                break
            x ^= pivots[p]
    return len(pivots)


def inverse(a):
    n = len(a)
    a = [x | ((1 << i) << n) for i, x in enumerate(a)]
    for i in range(n):
        k = next(k for k in range(i, n) if (a[k] >> i) & 1)
        a[i], a[k] = a[k], a[i]
        for k in range(n):
            if k != i and ((a[k] >> i) & 1):
                a[k] ^= a[i]
    assert all(x & ((1 << n) - 1) == 1 << i for i, x in enumerate(a))
    return [x >> n for x in a]


def quad(a, x, b=0):
    return (b * x.bit_count() + sum((a[i] & x & ((1 << i) - 1)).bit_count()
                                    for i in bits(x))) & 1


def signature(a, b=0, affine=False):
    """Return polar rank, radical nonzero functional flag, complement Arf."""
    n = len(a)
    vs = [(1 << i) ^ 1 for i in range(1, n)] if affine else [1 << i for i in range(n)]
    # Keep vector, polar covector, quadratic value in lockstep.
    cur = [(v, apply(a, v), quad(a, v, b)) for v in vs]
    r = arf = 0
    while True:
        pair = next(((i, j) for i in range(len(cur)) for j in range(i + 1, len(cur))
                     if (cur[i][1] & cur[j][0]).bit_count() & 1), None)
        if pair is None:
            return r, int(any(q for _, _, q in cur)), arf
        i, j = pair
        p, ap, qp = cur[i]
        q, aq, qq = cur[j]
        r += 2
        arf ^= qp & qq
        out = []
        for k, (v, av, qv) in enumerate(cur):
            if k == i or k == j:
                continue
            al = (v & aq).bit_count() & 1
            be = (v & ap).bit_count() & 1
            out.append((v ^ (p if al else 0) ^ (q if be else 0),
                        av ^ (ap if al else 0) ^ (aq if be else 0),
                        qv ^ (al & qp) ^ (be & qq) ^ (al & be)))
        cur = out


def toggle(a, i, j):
    z = a.copy()
    z[i] ^= 1 << j
    z[j] ^= 1 << i
    return z


def true_twins(a, i, j):
    return a[i] ^ a[j] == (1 << i) ^ (1 << j)


def dual(a):
    n = len(a)
    ones = (1 << n) - 1
    d = [x ^ ones for x in inverse([x ^ ones for x in a])]
    for i in range(n):
        assert apply(a, d[i]) == (ones ^ (1 << i))
        assert d[i].bit_count() % 2 == 0 and not (d[i] >> i & 1)
    return d


def verify_regular(a, all_pairs=False):
    n = len(a)
    assert n & 1 and len({x.bit_count() for x in a}) == 1
    k = a[0].bit_count()
    if k in (0, n - 1) or rank(a) != n - 1:
        return False
    assert k % 2 == 0 and 0 not in a and len(set(a)) == n
    d = dual(a)
    colors = [quad(a, x) for x in d]
    p = sum(x.bit_count() for x in a) // 2 & 1
    b = 1 ^ p
    r, eps, arf = signature(a, affine=True)
    assert (r, eps) == (n - 1, 0)
    assert signature(a, b=b)[:2] == (n - 1, 1)
    witnesses = {}
    for i, j in combinations(range(n), 2):
        c = colors[i]
        edge = a[i] >> j & 1
        if true_twins(a, i, j):
            assert c == colors[j]
        if c == colors[j] and not (edge and true_twins(a, i, j)):
            witnesses.setdefault((c, edge), (i, j))
        if all_pairs:
            z = toggle(a, i, j)
            dij = d[i] >> j & 1
            ker = d[i] ^ d[j] ^ (((1 << n) - 1) if not dij else 0)
            assert ker and apply(z, ker) == 0
            assert rank(z) == n - 1
            assert quad(z, ker, b) == (colors[i] ^ colors[j])
            rr, ee, aa = signature(z, b=b)
            assert (rr, ee) == (n - 1, colors[i] ^ colors[j])
            if not ee:
                assert aa == (arf ^ c)
    c = next((c for c in (0, 1) if (c, 0) in witnesses and (c, 1) in witnesses), None)
    assert c is not None, (a, colors)
    for edge in (0, 1):
        z = toggle(a, *witnesses[c, edge])
        assert 0 not in z and len(set(z)) == n
        assert signature(z, b=b) == (n - 1, 0, arf ^ c)
    return True


def regular_graphs(n, k):
    """Every labeled k-regular graph, rows decided in ascending order."""
    a = [0] * n
    def dfs(i):
        if i == n:
            yield a.copy()
            return
        d = k - a[i].bit_count()
        available = [j for j in range(i + 1, n) if a[j].bit_count() < k]
        if d < 0 or d > len(available):
            return
        for js in combinations(available, d):
            for j in js:
                a[i] ^= 1 << j
                a[j] ^= 1 << i
            if all(a[j].bit_count() + n - i - 2 >= k for j in range(i + 1, n)):
                yield from dfs(i + 1)
            for j in js:
                a[i] ^= 1 << j
                a[j] ^= 1 << i
    yield from dfs(0)


def circulant(n, steps):
    return [sum(1 << ((i + s) % n) for s in steps) |
            sum(1 << ((i - s) % n) for s in steps) for i in range(n)]


def switched_regular(n, k, rng):
    a = circulant(n, range(1, k // 2 + 1))
    for _ in range(8 * n):
        i, j, u, v = rng.sample(range(n), 4)
        if a[i] >> j & 1 and a[u] >> v & 1 and not (a[i] >> u & 1 or a[j] >> v & 1):
            a = toggle(toggle(toggle(toggle(a, i, j), u, v), i, u), j, v)
    return a


def clique_blowup(a, bag_sizes):
    ids = [i for i, s in enumerate(bag_sizes) for _ in range(s)]
    return [sum(1 << j for j, v in enumerate(ids) if i != j and (u == v or a[u] >> v & 1))
            for i, u in enumerate(ids)]


def paley(p, square=False):
    if not square:
        q = p
        residues = {i * i % p for i in range(1, p)}
        sub = lambda a, b: (a - b) % p
    else:
        q = p * p
        nonsq = next(i for i in range(1, p) if i not in {j * j % p for j in range(1, p)})
        residues = {((a*a+nonsq*b*b) % p) + p*((2*a*b) % p)
                    for a in range(p) for b in range(p) if a or b}
        sub = lambda a, b: ((a % p - b % p) % p) + p*((a // p - b // p) % p)
    assert q % 4 == 1 and len(residues) == (q - 1) // 2
    return [sum(1 << j for j in range(q) if sub(i, j) in residues) for i in range(q)]


def verify_conference(a):
    n = len(a)
    t = (n - 1) // 4
    assert all(x.bit_count() == 2*t for x in a)
    assert all((a[i] & a[j]).bit_count() == t - (a[i] >> j & 1)
               for i, j in combinations(range(n), 2))
    r, eps, arf = signature(a, affine=True)
    if t & 1:
        assert (r, eps, arf) == (n - 1, 0, 1)
        assert verify_regular(a, all_pairs=n <= 17)
        d = dual(a)
        assert all(x == (((1 << n) - 1) ^ (1 << i) ^ a[i]) for i, x in enumerate(d))
        assert all(quad(a, x) == 1 for x in d)
    else:
        assert not eps
        assert signature(a, b=0)[:2] == (r, 0)
        assert signature(a, b=1)[:2] == (r, 1)
        pairs = list(combinations(range(n), 2)) if n <= 17 else [next((i, j) for i, j in combinations(range(n), 2) if (a[i] >> j & 1) == b) for b in (0, 1)]
        for i, j in pairs:
            z = toggle(a, i, j)
            assert rank(z) == r + 2
            assert signature(z, affine=True)[0] == r + 2
    return n, t, r


def main():
    # Exhaustive small regular graphs, including every true-twin configuration.
    for n in (5, 7):
        total = eligible = 0
        for k in range(2, n - 1, 2):
            for a in regular_graphs(n, k):
                total += 1
                eligible += verify_regular(a, all_pairs=True)
        print(f'n={n}: all {total} nontrivial labeled regular graphs, {eligible} corank-one certificates')
    rng = Random(991215)
    eligible = 0
    for n in (9, 11, 13, 15, 17, 21, 25, 31):
        for k in range(2, n - 1, 2):
            for _ in range(5):
                eligible += verify_regular(switched_regular(n, k, rng))
    print(f'degree-preserving random-switch cases: {eligible} eligible certificates')
    for n in (5, 7, 9):
        for size in (3, 5):
            a = clique_blowup(circulant(n, [1]), [size]*n)
            assert verify_regular(a)
    print('six explicit true-twin regular blowups: PASS')
    cases = [(p, False) for p in (5,13,17,29,37,41,53,61,73,89,97)] + [(p, True) for p in (3,5,7)]
    for p, square in cases:
        a = paley(p, square)
        print('conference:', verify_conference(a))
    # Exact rational certificate of the spectral order bound at h=37.
    s = Fraction(6083, 1000)
    assert s*s > 37
    A = Fraction(7,12)+1/(2*s)
    B = Fraction(70,3)+s
    C = Fraction(35*35,3)-35-48
    margin = C-B*B/(4*A)
    assert margin > 0
    print('h>=37 spectral inequality base margin:', margin)

if __name__ == '__main__':
    main()
