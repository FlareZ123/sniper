#!/usr/bin/env python3
"""Exact scalar insertion and marked-path budget diagnostics (no dependencies)."""
from itertools import product
from collections import Counter
from math import comb


def mul(p, q):
    z = [0] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            z[i + j] += x * y
    return z


def weight(s):
    # Strip the common r^t and Laurent q exponent from the scalar.
    p = [1]
    for j in s:
        p = mul(p, [1] * j)
    return p


def insert(p, j):
    # Index cuts by suffix size, increasing from right to left.
    d = len(p) + 1
    assert j in (0, d) or p[j - 1] == 'F'
    old = {s: p[s - 1] for s in range(1, d)}
    new = {s + (s > j): v for s, v in old.items() if s != j}
    return tuple(new.get(s, 'F') for s in range(1, d + 1))


def scalar_checks(max_d=9):
    checks = positions = 0
    for d in range(1, max_d + 1):
        for p in product('FAR', repeat=d - 1):
            D = {s for s in range(1, d) if p[s - 1] != 'F'}
            R = {s for s in D if p[s - 1] == 'R'}
            rhs = mul([1] * (d + 1), weight(D))
            lhs = [0] * len(rhs)
            for j in range(d + 1):
                if j in D:
                    continue
                pp = insert(p, j)
                DD = {s for s in range(1, d + 1) if pp[s - 1] != 'F'}
                RR = {s for s in DD if pp[s - 1] == 'R'}
                assert DD == {s + (s > j) for s in D}
                alpha = j + d - sum(s > j for s in R)
                old_e = -comb(d, 2) + sum(R)
                new_e = -comb(d + 1, 2) + sum(RR)
                assert new_e + alpha == old_e + j
                # The number of old singleton components to the left.
                i = sum((h == 1 or p[h - 2] == 'F') and
                        (h == d or p[h - 1] == 'F')
                        for h in range(j + 1, d + 1))
                assert 0 <= alpha + i <= 2 * d
                ppw = weight(DD)
                for h, v in enumerate(ppw):
                    lhs[j + h] += v
                positions += 1
            assert lhs == rhs, (p, lhs, rhs)
            checks += 1
    # d=0: empty pattern has one isolated insertion, both weights 1.
    return checks + 1, positions + 1


# Halfstep flags: U-down and V-up; each full T step has 4 routes.
ROUTES = ((0, 0), (0, 1), (1, 0), (1, 1))


def check_path(starts, slots):
    b = len(slots)
    h = list(starts)
    records = []
    for rank, (down, up) in slots:
        a = h[rank]
        h[rank] += up - down
        records.append((rank, a, h[rank], down, up))
    if min(h) < 0:
        return False
    ends = h
    sm = sum(max(a - c, 0) for a, c in zip(starts, ends))
    sp = sum(max(c - a, 0) for a, c in zip(starts, ends))
    forced = {(rank, k) for rank, (a, c) in enumerate(zip(starts, ends))
              for k in range(c + 1, a + 1)}
    canonical = set()
    U = []
    VW = []
    raw_exponents = []
    for rank, a, c, down, up in records:
        if down and (rank, a) in forced and (rank, a) not in canonical:
            canonical.add((rank, a))
            is_forced = True
        else:
            is_forced = False
        if not up:
            U.append(-c)
        if not down or not is_forced:
            VW.append(-a)
        u_exp = 2*a-1 if down else a
        v_exp = 0 if up else a-down
        raw_exponents.append(u_exp+v_exp-(2*a-1 if is_forced else 0))
    assert canonical == forced
    assert len(U) + max([0] + U) <= b - sp
    assert len(VW) <= b - sm
    assert all(x <= i for i, x in enumerate(VW))
    # Direct Laurent-q to r nonnegative comparisons, including negative exponents.
    def paid(marks, L):
        # Sort marks, pair with the L largest available slots, clearing by q^N.
        exponents = sorted(marks)
        assert len(exponents) <= L
        assert all(x <= L-len(exponents)+i for i,x in enumerate(exponents))
        N = max(0, -min([0] + exponents))
        polys = Counter()
        for e in range(L):
            for j in range(N+e+1):
                polys[j] += comb(N+e, j)
        for e in exponents:
            for j in range(N+e+1):
                polys[j] -= comb(N+e, j)
        assert all(v >= 0 for v in polys.values())
    paid(U, b-sp)
    paid(VW, b-sm)
    assert sum(raw_exponents) >= -3*(b*b//4)-2*b
    return True


def path_checks():
    accepted = attempted = 0
    # One rank and all 4^b route words; two ranks with both route and slot choices.
    # The proof allows temporarily unordered ranks, so these checks are stronger
    # than diagnostics restricted to legal compound paths.
    for m, max_b in ((1, 7), (2, 5)):
        actions = tuple(product(range(m), ROUTES))
        for starts in product(range(2), repeat=m):
            for b in range(1, max_b+1):
                for slots in product(actions, repeat=b):
                    attempted += 1
                    accepted += check_path(starts, slots)
    return accepted, attempted


if __name__ == '__main__':
    a, b = scalar_checks()
    c, d = path_checks()
    print(f'scalar patterns={a}; marked insertions={b}; accepted paths={c}/{d}; PASS')
