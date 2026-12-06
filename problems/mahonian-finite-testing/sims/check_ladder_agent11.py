#!/usr/bin/env python3
"""Exact degree-11 Mahonian Q27 counterexample: witness and diagnostics."""
from collections import Counter
from fractions import Fraction as Q
from itertools import product
from math import comb
from random import Random

SYMS = [(r, s) for r in range(3) for s in range(r, 3)]


def marker(w, i):
    return 0 < i < len(w)-2 and max(w[i-1], w[i+2]) < min(w[i:i+2])


def forward(w, i):
    return w[i-1] > w[i+2]


def sym(w, i):
    a = w[i:i+2]
    b, c = sorted(w[i+3:i+5])
    return SYMS.index((sum(x < b for x in a), sum(x < c for x in a)))


def rung(w, i):
    g = w[i-1]
    b, c = sorted(w[i+3:i+5])
    if g < b:
        return sym(w, i)
    if c < g:
        return 6
    return 7


def window_edge(w, i, d):
    """The only eligible edge (if any) with early marker i and span d."""
    j = i + d
    if not (marker(w, i) and marker(w, j) and w[i-1] > w[j+2]):
        return None
    if d == 3:
        if forward(w, i) and not forward(w, j):
            r = rung(w, i)
            if r == 6:
                return i, j
            if r == 0:
                return j, i
    elif d == 6 and marker(w, i+3):
        f, m, l = (forward(w, k) for k in (i, i+3, j))
        if f and not m and l and rung(w, i) == sym(w, i+3):
            return i, j
        if not f and m and not l and rung(w, i+3) == sym(w, i)+1:
            return j, i
    return None


def edges(w):
    out = {}
    for i in range(1, len(w)-2):
        for d in (3, 6):
            e = window_edge(w, i, d)
            if e is not None:
                a, b = e
                assert a not in out, (w, a, b, out[a])
                out[a] = b
    return out


def cycles(out):
    done = set()
    result = []
    for a in out:
        seen = {}
        v = a
        while v in out and v not in seen and v not in done:
            seen[v] = len(seen)
            v = out[v]
        if v in seen:
            result.append(tuple(list(seen)[seen[v]:]))
        done.update(seen)
    return result


def inv(w):
    return sum(a > b for i, a in enumerate(w) for b in w[i+1:])


def transformed(w, out):
    z = list(w)
    for i, j in out.items():
        if w[j] > w[j+1]:
            z[i], z[i+1] = z[i+1], z[i]
    return z


def pattern_value(w):
    """Evaluate literal nonnegative patterns, aggregating standardizations."""
    n = len(w)
    total = 0
    for length in range(2, 11):
        for a in range(n-length+1):
            z = w[a:a+length]
            c = int(z[0] > z[-1])
            if length in (7, 10):
                e = window_edge(z, 1, length-4)
                if e is not None:
                    i, j = e
                    c += (1-2*int(z[i] > z[i+1]))*int(z[j] > z[j+1])
            assert c in (0, 1, 2)
            total += c
    # First ten positions consecutive, one dash, then final position.
    total += sum(w[a] > w[b] for a in range(n) for b in range(a+10, n))
    return total


def choose_gap(lo, hi, count, used):
    if not count:
        return []
    n = 2
    while True:
        vals = [lo+(hi-lo)*Q(k,n) for k in range(1,n) if lo+(hi-lo)*Q(k,n) not in used]
        if len(vals) >= count:
            return vals[:count]
        n *= 2


def append_pair(pairs, s, used):
    a, b = pairs[-1]
    r, t = SYMS[s]
    cuts = [Q(0), a, b, b+1]
    vals = []
    for gap in range(3):
        vals.extend(choose_gap(cuts[gap], cuts[gap+1], (r == gap)+(t == gap), used))
    assert len(vals) == 2 and vals[0] < vals[1]
    used.update(vals)
    pairs.append(tuple(vals))


def standardize(w):
    rank = {v: i+1 for i, v in enumerate(sorted(w))}
    assert len(rank) == len(w)
    return [rank[v] for v in w]


def witness():
    pairs = [(Q(1), Q(2))]
    used = set(pairs[0])
    for j in range(6):
        append_pair(pairs, j, used)  # R_j
        append_pair(pairs, j, used)  # C_j
    pairs.append((Q(-27), Q(-26)))  # R_6=6: both below g_12=-24, above g_14=-28
    guards = [Q(-4*(i//2)-(5 if i%2 else 0)) for i in range(15)]
    w = []
    for g, p in zip(guards, pairs):
        w.extend((g, *p))
    w.append(guards[-1])
    return standardize(w)


def main():
    w = witness()
    assert len(w) == 43
    ms = [i for i in range(len(w)) if marker(w, i)]
    assert ms == list(range(1, 42, 3))
    out = edges(w)
    cyc = cycles(out)
    assert len(cyc) == 1 and len(cyc[0]) == 14 and len(out) == 14
    print('witness:', ','.join(map(str, w)))
    print('cycle:', ' -> '.join(map(str, cyc[0]+cyc[0][:1])))
    assert [rung(w, ms[2*j]) for j in range(7)] == list(range(7))
    assert [sym(w, ms[2*j+1]) for j in range(6)] == list(range(6))
    C = inv(w)
    h0, h1 = Counter(), Counter()
    for bits in product((0,1), repeat=14):
        z = w.copy()
        for i, b in zip(ms, bits):
            if b:
                z[i], z[i+1] = z[i+1], z[i]
        assert edges(z) == out
        assert [i for i in range(len(z)) if marker(z,i)] == ms
        a, b = inv(z), inv(transformed(z, out))
        assert a == C+sum(bits)
        assert pattern_value(z) == b
        h0[a-C] += 1
        h1[b-C] += 1
    assert all(h0[k] == comb(14,k) and h1[k]-h0[k] == (-1)**k*comb(14,k) for k in range(15))
    print('fiber PASS: 16384 orientations, C =', C, ', excess q^C(1-q)^14')
    rng = Random(20261206)
    for t in range(1200):
        n = rng.randrange(1, 90)
        z = list(range(n)); rng.shuffle(z)
        e = edges(z)
        assert all(len(c)==14 for c in cycles(e))
        assert pattern_value(z) == inv(transformed(z,e))
    print('1200 seeded permutations PASS')


if __name__ == '__main__':
    main()
