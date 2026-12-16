#!/usr/bin/env python3
"""Exact ambient-group checks for two exponent blocks with lower exponent two.

Checks orbit-label uniqueness, completeness against the independent Gaussian
subgroup count, and the rank distribution. To keep group states small, it uses
the literal annihilator subgroup when a representative has size > sqrt(|G|).
The nondegenerate pairing makes this an equivariant orbit bijection.
No derived order criterion is assumed, and no search result is a general proof.
"""
from collections import Counter
from itertools import product
from math import comb
import json
import sys
import time


def primitives(a):
    assert a >= 3
    out = []
    # name, number of high coordinates, number of low coordinates, H length
    for u in range(a + 1):
        out.append((("P", u), 1, 0, u))
    for v in range(3):
        out.append((("Q", v), 0, 1, v))
    for u in range(2, a - 1):
        out.append((("A", u), 1, 1, u))
    for u in range(3, a):
        out.append((("B", u), 1, 1, u))
        out.append((("C", u), 1, 1, u + 1))
    for u in range(2, a - 2):
        for v in range(u + 2, a):
            out.append((("F", u, v), 2, 1, u + v))
    return out


def labels(a, r, s):
    ps = primitives(a)
    def rec(i, rr, ss, acc):
        if i == len(ps):
            if rr == ss == 0:
                yield tuple(acc)
            return
        _, h, l, _ = ps[i]
        n = min(rr // h if h else rr + ss, ss // l if l else rr + ss)
        for k in range(n + 1):
            yield from rec(i + 1, rr - k * h, ss - k * l, acc + [i] * k)
    return ps, list(rec(0, r, s, []))


def predicted_count(a, r, s):
    def multi(n, k):
        return int(k == 0) if n == 0 else comb(n + k - 1, k)
    return sum(multi(comb(a - 3, 2), f) * multi(3 * (a - 3), m)
               * comb(a + r - 2 * f - m, r - 2 * f - m)
               * comb(2 + s - f - m, s - f - m)
               for f in range(min(r // 2, s) + 1)
               for m in range(min(r - 2 * f, s - f) + 1))


def gaussian(n, k, p):
    v = den = 1
    for i in range(k):
        v *= p ** (n - i) - 1
        den *= p ** (k - i) - 1
    return v // den


def subgroup_rank_counts(exps, p):
    lam = [sum(a >= i for a in exps) for i in range(1, max(exps) + 1)]
    by = Counter()
    for mu in product(*(range(k + 1) for k in lam)):
        if any(mu[i] < mu[i + 1] for i in range(len(mu) - 1)):
            continue
        v = 1
        for i, k in enumerate(lam):
            nxt = mu[i + 1] if i + 1 < len(mu) else 0
            v *= p ** (nxt * (k - mu[i])) * gaussian(k - nxt, mu[i] - nxt, p)
        by[sum(mu)] += v
    return by


def check(p, a, r, s):
    started = time.monotonic()
    ps, ls = labels(a, r, s)
    assert len(ls) == predicted_count(a, r, s)
    exps = [a] * r + [2] * s
    mods = [p ** e for e in exps]
    strides = [1]
    for m in mods[:-1]:
        strides.append(strides[-1] * m)
    size = strides[-1] * mods[-1]
    dim = len(exps)
    length = sum(exps)
    vals = [tuple(i // t % m for t, m in zip(strides, mods)) for i in range(size)]

    def encode(v):
        return sum(t * (x % m) for t, x, m in zip(strides, v, mods))

    def gens(label):
        out = []
        hi, lo = 0, r
        for k in label:
            typ, h, l, _ = ps[k]
            name, *uv = typ
            u = uv[0]
            if name == "P":
                row = [0] * dim
                row[hi] = p ** (a - u)
                out.append(tuple(x % m for x, m in zip(row, mods)))
            elif name == "Q":
                row = [0] * dim
                row[lo] = p ** (2 - u)
                out.append(tuple(x % m for x, m in zip(row, mods)))
            else:
                row = [0] * dim
                row[hi] = p ** (a - u)
                row[lo] = p if name in ("A", "F") else 1
                out.append(tuple(row))
                if name == "C":
                    row = [0] * dim
                    row[lo] = p
                    out.append(tuple(row))
                if name == "F":
                    row = [0] * dim
                    row[hi + 1] = p ** (a - uv[1])
                    row[lo] = 1
                    out.append(tuple(row))
            hi += h
            lo += l
        assert hi == r and lo == r + s
        return out

    def small_rep(gs, rank):
        if 2 * rank > length:
            # Pairing values in Z/p^a: high entries have weight 1,
            # low entries weight p^(a-2). Its kernel is the annihilator.
            scaled = [tuple(c * p ** (a - e) for c, e in zip(g, exps)) for g in gs]
            h = frozenset(i for i, v in enumerate(vals)
                          if all(sum(x * y for x, y in zip(v, g)) % (p ** a) == 0
                                 for g in scaled))
            assert len(h) == p ** (length - rank)
            return h
        h = {0}
        for g in gs:
            cyc = []
            v = (0,) * dim
            while not cyc or any(v):
                cyc.append(encode(v))
                v = tuple((x + y) % m for x, y, m in zip(v, g, mods))
            h = {encode(tuple(x + y for x, y in zip(vals[t], vals[c])))
                 for t in h for c in cyc}
        assert len(h) == p ** rank
        return frozenset(h)

    maps = []
    for i in range(dim):
        for j in range(dim):
            if i == j:
                continue
            c = p ** max(exps[i] - exps[j], 0)
            maps.append([idx + strides[i] * (((v[i] + c * v[j]) % mods[i]) - v[i])
                         for idx, v in enumerate(vals)])
        units = [-1, 5] if p == 2 else [2] if p == 3 else list(range(1, mods[i]))
        for c in units:
            if c % p and c % mods[i] != 1:
                maps.append([idx + strides[i] * (((c * v[i]) % mods[i]) - v[i])
                             for idx, v in enumerate(vals)])

    seen = {}
    orbit_sizes = []
    used = {h: set() for h in range(length + 1)}
    actual = Counter()
    label_ranks = Counter()
    for label in ls:
        h = sum(ps[k][3] for k in label)
        rep = small_rep(gens(label), h)
        if rep in seen:
            oid = seen[rep]
        else:
            oid = len(orbit_sizes)
            seen[rep] = oid
            todo = [rep]
            for x in todo:
                for f in maps:
                    y = frozenset(f[j] for j in x)
                    if y not in seen:
                        seen[y] = oid
                        todo.append(y)
                    else:
                        assert seen[y] == oid
            orbit_sizes.append(len(todo))
        assert oid not in used[h], ("duplicated orbit labels", p, a, r, s, label, h)
        used[h].add(oid)
        actual[h] += orbit_sizes[oid]
        label_ranks[h] += 1
    expected = subgroup_rank_counts(exps, p)
    assert actual == expected, ("incomplete by rank", actual, expected)
    out = {"p": p, "a": a, "r": r, "s": s, "orbits": len(ls),
           "subgroups": sum(actual.values()), "rank_polynomial": dict(sorted(label_ranks.items())),
           "seconds": round(time.monotonic() - started, 3)}
    print(json.dumps(out, sort_keys=True), flush=True)
    return out


if __name__ == "__main__":
    cases = [tuple(map(int, sys.argv[1:]))] if len(sys.argv) > 1 else [(2, 4, 2, 2), (2, 5, 2, 2)]
    for case in cases:
        check(*case)
