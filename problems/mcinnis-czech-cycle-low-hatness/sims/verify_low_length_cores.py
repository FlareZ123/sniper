#!/usr/bin/env python3
"""Independent exhaustive checks of the finite m=1,2,3 cores in Q7.1.8.

This checks the compressed finite constraints only; it is not a proof of the
arbitrary-length path-splicing lemma. Uses only Python's standard library.
"""
from itertools import product, permutations

LABELS = range(4)
COLORS3 = range(3)
BINARY = range(2)


def derangements():
    return [p for p in permutations(LABELS) if all(p[i] != i for i in LABELS)]


def inverse(p):
    q = [0] * 4
    for i, j in enumerate(p):
        q[j] = i
    return tuple(q)


def proper_words(p, k):
    inv = inverse(p)
    return [w for w in product(range(k), repeat=4)
            if all(w[i] != w[inv[i]] for i in LABELS)]


def third(x, y):
    assert x != y and x in COLORS3 and y in COLORS3
    return 3 - x - y


def high(p, i, j):
    return i != j and i != p[j]


def check_m1():
    checked = 0
    for p in derangements():
        cs, ys = proper_words(p, 3), proper_words(p, 3)
        for c in cs:
            for y in ys:
                checked += 1
                if all(i == j or c[i] == y[j]
                       for i in LABELS for j in LABELS):
                    raise AssertionError(("m1", p, c, y))
    return checked


def check_m2():
    checked = 0
    for p in derangements():
        inv = inverse(p)
        cs, ys = proper_words(p, 3), proper_words(p, 3)
        for c in cs:
            e = tuple(third(c[i], c[inv[i]]) for i in LABELS)
            for y in ys:
                f = tuple(third(y[i], y[inv[i]]) for i in LABELS)
                for sig in product((0, 1), repeat=4):
                    checked += 1
                    d = tuple(y[i] if sig[i] == 0 else f[i] for i in LABELS)
                    s = tuple(e[i] if sig[i] == 0 else c[i] for i in LABELS)
                    for i in LABELS:
                        for j in LABELS:
                            if high(p, i, j):
                                r = f[j] if c[i] == s[j] else y[j]
                                ell = e[i] if y[j] == d[i] else c[i]
                                if d[i] != r or s[j] != ell:
                                    break
                        else:
                            continue
                        break
                    else:
                        raise AssertionError(("m2", p, c, y, sig, d, s))
    return checked


def check_m3_compression():
    checked = 0
    for p in derangements():
        inv = inverse(p)
        for c in proper_words(p, 3):
            if set(c) != set(COLORS3):
                continue
            e = tuple(third(c[i], c[inv[i]]) for i in LABELS)
            for d in product(COLORS3, repeat=3):
                checked += 1
                if all(d[e[i]] != d[c[i]] for i in LABELS) and all(
                    e[i] != e[j] or d[c[i]] == d[c[j]]
                    for i in LABELS for j in LABELS
                ):
                    raise AssertionError(("m3-compression", p, c, d, e))
    return checked


def compatible(entries):
    table = {}
    for c, y, d in entries:
        key = (c, y)
        if key in table and table[key] != d:
            return False
        table[key] = d
    return True


def check_m3_binary():
    checked = 0
    for p in derangements():
        cs, ys = proper_words(p, 2), proper_words(p, 2)
        for c in cs:
            for y in ys:
                for d in product(COLORS3, repeat=2):
                    for s in product(COLORS3, repeat=2):
                        checked += 1
                        di = tuple(d[c[i]] for i in LABELS)
                        si = tuple(s[y[i]] for i in LABELS)
                        if any(di[i] == si[i] for i in LABELS):
                            continue
                        entries = []
                        for i in LABELS:
                            entries.extend([
                                (c[i], 2, di[i]),
                                (2, y[i], si[i]),
                                (2, 2, third(di[i], si[i])),
                            ])
                            for j in LABELS:
                                if high(p, i, j):
                                    excluded_y = 2 if di[i] == si[j] else y[j]
                                    for v in COLORS3:
                                        if v != excluded_y:
                                            entries.append((c[i], v, di[i]))
                                    excluded_c = 2 if di[j] == si[i] else c[j]
                                    for u in COLORS3:
                                        if u != excluded_c:
                                            entries.append((u, y[i], si[i]))
                        if compatible(entries):
                            raise AssertionError(("m3-binary", p, c, y, d, s, entries))
    return checked


def profile_tables():
    ordinary = [(3, 3), (3, 2), (4, 1)]
    asymmetric = [(2, 2), (2, 2), (3, 1), (3, 2)]
    ordinary_table = []
    for g, s in ordinary:
        row = []
        for gp, sp in ordinary:
            union = s * gp + g * sp - s * sp
            row_bound = s * gp + 2 * (g - s)
            row.append(max(union, row_bound))
        ordinary_table.append(row)
    asymmetric_table = []
    for g, s in asymmetric:
        row = []
        for gp, sp in ordinary:
            union = s * gp + g * sp - s * sp
            row_bound = s * gp + 2 * (g - s)
            row.append(max(union, row_bound))
        asymmetric_table.append(row)
    assert ordinary_table == [[9, 9, 12], [9, 8, 10], [12, 9, 10]]
    assert asymmetric_table == [[6, 6, 8], [6, 6, 8], [9, 7, 8], [9, 8, 10]]
    return ordinary_table, asymmetric_table


def main():
    print("m1 assignments checked:", check_m1())
    print("m2 assignments checked:", check_m2())
    print("m3 all-three compression checks:", check_m3_compression())
    print("m3 binary compatibility checks:", check_m3_binary())
    ordinary, asymmetric = profile_tables()
    print("ordinary profile table:", ordinary)
    print("asymmetric profile table:", asymmetric)


if __name__ == "__main__":
    main()
