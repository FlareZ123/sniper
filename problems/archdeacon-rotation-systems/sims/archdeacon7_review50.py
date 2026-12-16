#!/usr/bin/env python3
"""Independent exact replay of Agent 132's seven-point finite certificate.

Requires Python 3, NumPy, and Numba. This implementation independently
constructs cyclic orders, orientation masks, five-point deficits, normalized
six-systems, and all extensions of the zero-deficit six-systems.
"""
from itertools import combinations, permutations
import numpy as np
from numba import njit


def quartets(n):
    return [sum(1 << a for a in c) for c in combinations(range(n), 4)]


def cyclic_orders(n, v):
    p = [a for a in range(n) if a != v]
    return [[p[0], *tail] for tail in permutations(p[1:])]


def orient(order, q, v, n):
    if not ((q >> v) & 1):
        return 0
    pos = [0] * n
    for i, a in enumerate(order):
        pos[a] = i
    inds = [a for a in range(n) if (q >> a) & 1]
    k = sum(a < v for a in inds)
    js = [pos[a] for a in inds if a != v]
    inv = ((js[0] > js[1]) + (js[0] > js[2]) + (js[1] > js[2])) % 2
    return (int(inv) ^ (k & 1)) << k


def make_b(n, qs):
    return [np.asarray([[orient(o, q, v, n) for q in qs]
                        for o in cyclic_orders(n, v)], dtype=np.uint8)
            for v in range(n)]


@njit
def popc(x):
    c = 0
    while x:
        x &= x - 1
        c += 1
    return c


@njit
def firstbit(x):
    k = 0
    while (x & 1) == 0:
        x >>= 1
        k += 1
    return k


@njit
def planar(m):
    return m == 0 or m == 15


@njit
def flag(m, k):
    if popc(m) % 2:
        return 0
    return 1 - 2 * (((m >> k) & 1) ^ ((3 - k) & 1))


@njit
def d5calc(m, q):
    p = 0
    t = 0
    for i in range(5):
        if planar(m[i]):
            p += 1
        for j in range(i + 1, 5):
            x = firstbit(q[i] & (~q[j]))
            y = firstbit(q[j] & (~q[i]))
            k = popc(q[i] & ((1 << x) - 1))
            ell = popc(q[j] & ((1 << y) - 1))
            t += 2 * flag(m[i], k) * flag(m[j], ell)
    return 20 - 6 * p - t


@njit
def make_tab(b5, q5):
    tab = np.full(1 << 20, -1, np.int8)
    for ident in range(7776):
        a = ident
        choices = np.empty(5, np.int64)
        for v in range(4, -1, -1):
            choices[v] = a % 6
            a //= 6
        masks = np.zeros(5, np.int64)
        for v in range(5):
            for i in range(5):
                masks[i] |= int(b5[v][choices[v], i])
        key = 0
        for i in range(5):
            key |= int(masks[i]) << (4 * i)
        d = d5calc(masks, q5)
        if d < 0 or d % 2 or tab[key] != -1:
            return tab, False
        tab[key] = d
    return tab, np.count_nonzero(tab >= 0) == 7776


@njit
def enum6(b6, q6, tab):
    tight = np.empty((100, 6), np.int64)
    nt = 0
    hist = np.zeros(16, np.int64)
    sub6 = np.empty((6, 5), np.int64)
    for v in range(6):
        k = 0
        for i in range(15):
            if not ((q6[i] >> v) & 1):
                sub6[v, k] = i
                k += 1
    for ident in range(24 ** 5):
        a = ident
        ch = np.empty(6, np.int64)
        for v in range(5, -1, -1):
            ch[v] = a % 24
            a //= 24
        if ch[0] != 0:
            return tight, nt, hist, False
        masks = np.zeros(15, np.int64)
        p = 0
        for i in range(15):
            for v in range(6):
                masks[i] |= int(b6[v][ch[v], i])
            if planar(masks[i]):
                p += 1
        if p > 12:
            return tight, nt, hist, False
        delta = 0
        for v in range(6):
            key = 0
            for j in range(5):
                key |= int(masks[sub6[v, j]]) << (4 * j)
            d = int(tab[key])
            if d < 0:
                return tight, nt, hist, False
            delta += d
        if delta == 0:
            tight[nt, :] = ch
            nt += 1
            hist[p] += 1
    return tight, nt, hist, True


@njit
def enum7(tight, nt, b6, bext, bnew, q7, sub7, tab):
    old_q = np.empty(15, np.int64)
    ext_q = np.empty(20, np.int64)
    a = 0
    b = 0
    for i in range(35):
        if (q7[i] >> 6) & 1:
            ext_q[b] = i
            b += 1
        else:
            old_q[a] = i
            a += 1
    tested = 0
    passedp = 0
    small = 0
    for ti in range(nt):
        ch = tight[ti]
        oldm = np.zeros(35, np.int64)
        pbase = 0
        for ii in range(15):
            m = 0
            for v in range(6):
                m |= int(b6[v][ch[v], ii])
            oldm[old_q[ii]] = m
            if planar(m):
                pbase += 1
        if pbase + 20 < 22:
            continue
        for code in range(15625):
            z = code
            gaps = np.empty(6, np.int64)
            for v in range(5, -1, -1):
                gaps[v] = z % 5
                z //= 5
            newm = np.zeros(20, np.int64)
            possible = 0
            for ii in range(20):
                m = 0
                for v in range(6):
                    m |= int(bext[v, ch[v], gaps[v], ii])
                newm[ii] = m
                if m == 0 or m == 7:
                    possible += 1
            if pbase + possible < 22:
                continue
            for s in range(120):
                tested += 1
                p = pbase
                masks = oldm.copy()
                for ii in range(20):
                    m = newm[ii] | int(bnew[s, ii])
                    masks[ext_q[ii]] = m
                    if planar(m):
                        p += 1
                if p < 22:
                    continue
                passedp += 1
                dsum = 0
                for sj in range(21):
                    key = 0
                    for j in range(5):
                        key |= int(masks[sub7[sj, j]]) << (4 * j)
                    d = int(tab[key])
                    if d < 0:
                        return tested, passedp, small, False
                    dsum += 2 * d
                    if dsum > 8:
                        break
                if dsum <= 8:
                    if dsum != 8 or p != 26:
                        return tested, passedp, small, False
                    small += 1
    return tested, passedp, small, True


def main():
    q5, q6, q7 = quartets(5), quartets(6), quartets(7)
    b5, b6, b7 = make_b(5, q5), make_b(6, q6), make_b(7, q7)
    tab, ok5 = make_tab(b5, np.asarray(q5, dtype=np.int64))
    assert ok5
    assert np.count_nonzero(tab >= 0) == 7776
    tight, nt, hist, ok6 = enum6(b6, np.asarray(q6, dtype=np.int64), tab)
    assert ok6 and nt == 26
    assert hist[0] == 5 and hist[9] == 10 and hist[10] == 6 and hist[12] == 5
    qext = [q for q in q7 if (q >> 6) & 1]
    bext = np.zeros((6, 24, 5, 20), dtype=np.uint8)
    for v in range(6):
        for oi, order in enumerate(cyclic_orders(6, v)):
            for gap in range(5):
                inserted = order[:gap + 1] + [6] + order[gap + 1:]
                for i, q in enumerate(qext):
                    bext[v, oi, gap, i] = orient(inserted, q, v, 7)
    ext_indices = np.asarray([i for i, q in enumerate(q7) if (q >> 6) & 1], dtype=np.int64)
    bnew = b7[6][:, ext_indices].copy()
    sub7 = np.asarray([[i for i, q in enumerate(q7)
                        if (q & sum(1 << a for a in c)) == q]
                       for c in combinations(range(7), 5)], dtype=np.int64)
    tested, passedp, small, ok7 = enum7(
        tight, nt, b6, bext, bnew, np.asarray(q7, dtype=np.int64), sub7, tab)
    assert ok7
    assert (tested, passedp, small) == (2202000, 42175, 150)
    print("five: 7776 distinct systems; all deficits nonnegative and even")
    print("six: 7962624 normalized systems; p<=12; 26 tight (5,10,6,5 by p=0,9,10,12)")
    print("seven: unpruned=2202000, p>=22=42175, D<=8 and p>=22=150; all (p,D)=(26,8)")


if __name__ == "__main__":
    main()
