#!/usr/bin/env python3
"""Exact diagnostics for disjoint-extra extension and local-splitting failures.

Uses only the standard library. The analytic result is not conditional on these
finite checks. Bit j labels extra j; a row's support 0 is an ordinary color.
"""
from collections import defaultdict, Counter
from fractions import Fraction as Q
from itertools import combinations
from math import prod, factorial
from random import Random


def minimal_covers(rows, k):
    m = len(rows)
    opts = [(i, s, x) for i, row in enumerate(rows) for s, x in row.items() if x]
    masks = [(1 << i) | (s << m) for i, s, _ in opts]
    target = (1 << (m + k)) - 1
    through = [[j for j, a in enumerate(masks) if a & (1 << i)] for i in range(m + k)]
    found = set()

    def union(js):
        u = 0
        for j in js:
            u |= masks[j]
        return u

    def visit(covered, chosen):
        if covered == target:
            if all(masks[j] & ~union(t for t in chosen if t != j) for j in chosen):
                found.add(tuple(sorted(chosen)))
            return
        gap = target ^ covered
        i = (gap & -gap).bit_length() - 1
        for j in through[i]:
            visit(covered | masks[j], chosen + (j,))

    visit(0, ())
    return [tuple(opts[j] for j in js) for js in found]


def weight(rows, k):
    return sum((prod(x for _, _, x in T) for T in minimal_covers(rows, k)), Q(0))


def split(rows, i, t):
    a = {s: x * t for s, x in rows[i].items()}
    b = {s: x * (1 - t) for s, x in rows[i].items()}
    a[0] = a.get(0, 0) + 1 - t
    b[0] = b.get(0, 0) + t
    return rows[:i] + [a, b] + rows[i + 1:]


def disjoint_weight(rows, k):
    # Each nonzero label is a singleton bit. A multicolor row has all its
    # labels private; a singleton row can repeat labels of other singletons.
    dp = {(0, 0): Q(1)}
    for row in rows:
        opts = [(j, 0, x) for j, x in row.items() if x]
        special = [(j, x) for j, x in row.items() if j and x]
        for n in range(2, len(special) + 1):
            for S in combinations(special, n):
                opts.append((0, sum(j for j, _ in S), prod(x for _, x in S)))
        nxt = defaultdict(Q)
        for (a, b), v in dp.items():
            for c, d, x in opts:
                if c & b or d & (a | b):
                    continue
                nxt[a | c, b | d] += v * x
        dp = nxt
    return sum((v for (a, b), v in dp.items() if a | b == (1 << k) - 1), Q(0))


def check_instance(rows, k):
    new_bit = 1 << (k - 1)
    z = [row.get(new_bit, Q(0)) for row in rows]
    assert sum(z) == 1
    old = []
    restricted = []
    for row in rows:
        a = {j: x for j, x in row.items() if j != new_bit}
        b = a.copy()
        b[0] = b.get(0, Q(0)) + row.get(new_bit, Q(0))
        restricted.append(a)
        old.append(b)
    w0 = weight(old, k - 1)
    w1 = weight(rows, k)
    assert w0 == disjoint_weight(old, k - 1)
    assert w1 == disjoint_weight(rows, k)
    deficit = Q(0)
    for T in minimal_covers(restricted, k - 1):
        occur = Counter(j for _, j, _ in T if j)
        per_row = Counter(i for i, _, _ in T)
        E = {i for i, j, _ in T if per_row[i] > 1 or (j and occur[j] == 1)}
        N = set(range(len(rows))) - E
        Z = sum((z[i] for i in N), Q(0))
        p = prod(x for _, _, x in T)
        deficit += Z * p
        # All rows with z=1 make the forbidden cover family empty.
        assert all(t < 1 for t in z)
        repeated = defaultdict(list)
        ordinary = []
        for i, j, _ in T:
            if i in N:
                (repeated[j] if j else ordinary).append(i)
        F = prod(1 / (1 - z[i]) for i in N)
        for group in repeated.values():
            assert len(group) >= 2
            F *= 1 - prod(z[i] for i in group)
        # Truncated exponential series: a weaker but exact diagnostic of F>=exp(Z).
        assert F >= sum((Z**n / factorial(n) for n in range(8)), Q(0))
    assert w1 == w0 - deficit
    # e > sum_{n=0}^8 1/n!, so analytic proof gives strict factor > 1-1/e.
    e_lower = sum((Q(1, factorial(n)) for n in range(9)), Q(0))
    assert w1 >= (1 - 1 / e_lower) * w0


def main():
    a = [{4: Q(2,3), 2: Q(1,3)},
         {1: Q(1,3), 2: Q(1,3), 4: Q(1,3)},
         {1: Q(2,3), 2: Q(1,3)}]
    assert weight(a, 3) == Q(11,27)
    for t in [Q(i,12) for i in range(13)]:
        assert weight(split(a,1,t),3) - weight(a,3) == 2*t*(1-t)/81
    assert weight(split(a,1,Q(1,2)),3) == Q(67,162)
    b = [{0: Q(1,4), 2: Q(1,4), 1: Q(1,4), 12: Q(1,4)},
         {3: Q(1,4), 8: Q(1,2), 12: Q(1,4)},
         {6: Q(1,4), 5: Q(1,4), 3: Q(1,4), 0: Q(1,4)}]
    assert weight(b,4) == Q(189,512)
    for t in [Q(i,8) for i in range(9)]:
        u=t*(1-t)
        assert weight(split(b,0,t),4)-weight(b,4) == u*(6*u-1)/2048
    rng = Random(1802177)
    total = 0
    for k in range(1,6):
        for _ in range(100):
            m = k + rng.randrange(3)
            s = rng.randrange(2,5)
            cols = list(range(m*s))
            rng.shuffle(cols)
            labels = {c: 1 << j for j in range(k) for c in cols[j*s:(j+1)*s]}
            rows = [{a: Q(b,s) for a,b in Counter(labels.get(c,0) for c in range(i*s,(i+1)*s)).items()} for i in range(m)]
            check_instance(rows,k)
            total += 1
    print(f'PASS: exact 3/4-extra splitting counterexamples and {total} disjoint extension instances')


if __name__ == '__main__':
    main()
