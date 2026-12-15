#!/usr/bin/env python3
"""Exhaustive signed two-cut shore shape generator, n=2,4,6.

Output: n, second port (0 or 1), inherited colour mask, genuine,
passive and negative-passive upper-triangle edge bitmasks (i*n+j).
Canonicalization only permutes nonports; it is an optional deduplication.
"""
import itertools as I
import sys


def matchings(vs):
    if not vs:
        yield ()
        return
    a, *rest = vs
    for k, b in enumerate(rest):
        for m in matchings(rest[:k] + rest[k + 1:]):
            yield ((a, b),) + m


def components(n, edges):
    remain = set(range(n))
    while remain:
        s = {min(remain)}
        while True:
            t = s | {a for a, b in edges if b in s} | {b for a, b in edges if a in s}
            if t == s:
                break
            s = t
        yield s
        remain -= s


def shapes(n, ports):
    for cc in I.product((0, 1), repeat=n - 1):
        c = (0,) + cc  # Global colour complement is charge-neutral for even n.
        pot = [(a, b) for a, b in I.combinations(range(n), 2) if c[a] != c[b]]
        for mask in range(1 << len(pot)):
            gen = tuple(e for i, e in enumerate(pot) if mask >> i & 1)
            if any(not (set(ports) & s) for s in components(n, gen)):
                continue
            g = [sum(v in e for e in gen) + ports.count(v) for v in range(n)]
            mismatch = [v for v in range(n) if g[v] % 2 == 0]
            for mat in matchings(mismatch):
                ed = gen + mat
                if any(sum(((z >> a) & 1) != ((z >> b) & 1) for a, b in ed)
                       + sum((z >> v) & 1 for v in ports) < 3
                       for z in range(1, (1 << n) - 1)):
                    continue
                for signs in I.product((0, 1), repeat=len(mat)):
                    yield c, gen, mat, signs


def canonical(n, ports, c, gen, mat, signs):
    free = [i for i in range(n) if i not in ports]
    best = None
    for perm in I.permutations(free):
        mp = list(range(n))
        for i, j in zip(free, perm):
            mp[i] = j
        cm = sum(c[i] << mp[i] for i in range(n))
        gm = pm = sm = 0
        for a, b in gen:
            i, j = sorted((mp[a], mp[b]))
            gm |= 1 << (i * n + j)
        for (a, b), sign in zip(mat, signs):
            i, j = sorted((mp[a], mp[b]))
            pm |= 1 << (i * n + j)
            sm |= sign << (i * n + j)
        code = cm, gm, pm, sm
        if best is None or code < best:
            best = code
    return best


def generate(n):
    assert n in (2, 4, 6)
    expected = {(2, 1): (2, 2), (2, 0): (0, 0),
                (4, 1): (10, 6), (4, 0): (12, 4),
                (6, 1): (8462, 452), (6, 0): (5350, 78)}
    for ports in ([0, 1], [0, 0]):
        seen = set()
        count = 0
        for c, gen, mat, signs in shapes(n, ports):
            count += 1
            code = canonical(n, ports, c, gen, mat, signs)
            if code not in seen:
                seen.add(code)
                print(n, ports[1], *code)
        assert (count, len(seen)) == expected[n, ports[1]], (n, ports, count, len(seen))
        print(f'n={n} second_port={ports[1]} labelled={count} unique={len(seen)}',
              file=sys.stderr, flush=True)


if __name__ == '__main__':
    for n in map(int, sys.argv[1:] or (2, 4, 6)):
        generate(n)
