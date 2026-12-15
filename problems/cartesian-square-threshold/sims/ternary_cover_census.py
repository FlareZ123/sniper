#!/usr/bin/env python3
"""Exact small-nullity census of minimal ternary homogeneous hyperplane covers.

No numerical approximations or external dependencies. See ternary-cover-agent128.md.
Columns represent nonparallel projective directions of F_3^q; selecting each once
is without loss for an inclusion-minimal cover with q nonbasis normals.
"""
from collections import Counter


def census(q):
    n = 3**q
    powers = [3**i for i in range(q)]
    digits = [tuple(j // p % 3 for p in powers) for j in range(n)]
    allbits = (1 << n) - 1
    masks = [[sum(1 << j for j, a in enumerate(digits) if a[i] == b)
              for b in range(3)] for i in range(q)]
    columns = [a for a in digits if any(a) and next(x for x in a if x) == 1]
    target = sum(1 << j for j, a in enumerate(digits) if all(a))
    target_i = [sum(1 << j for j, a in enumerate(digits)
                    if a[i] == 0 and all(a[k] for k in range(q) if k != i))
                for i in range(q)]

    def translate(bits, c, sign):
        for p, (m0, m1, m2), a in zip(powers, masks, c):
            b = a * sign % 3
            if b == 1:
                bits = ((bits & (m0 | m1)) << p) | ((bits & m2) >> (2*p))
            elif b == 2:
                bits = ((bits & (m1 | m2)) >> p) | ((bits & m0) << (2*p))
        return bits

    def extend(bits, c):
        return translate(bits, c, 1) | translate(bits, c, 2)

    def fold(bits, cols):
        for c in cols:
            bits = extend(bits, c)
        return bits

    depth = Counter()
    minimal = Counter()
    raw = 0

    def dfs(start, selected, b):
        nonlocal raw
        depth[len(selected)] += 1
        if not b & 1:
            raw += 1
            rows = list(zip(*selected)) if selected else [()] * q
            legal = all(sum(x != 0 for x in row) >= 2 for row in rows)
            if legal:
                canonical = {min(row, tuple(-x % 3 for x in row)) for row in rows}
                legal = len(canonical) == q
            if legal and all(fold(target, selected[:i] + selected[i+1:]) & 1
                             for i in range(len(selected))):
                r = fold(1, selected)
                if all(r & ti for ti in target_i):
                    minimal[len(selected)] += 1
        for i in range(start, len(columns)):
            c = columns[i]
            new = extend(b, c)
            if new == allbits or new == b:
                continue
            dfs(i+1, selected + (c,), new)

    dfs(0, (), target)
    return len(columns), sum(depth.values()), raw, dict(sorted(minimal.items()))


if __name__ == '__main__':
    expected = {
        1: (1, 1, 1, {}),
        2: (4, 6, 4, {2:1}),
        3: (13, 180, 98, {3:16, 4:9}),
        4: (40, 50782, 23310, {4:1904, 5:3876, 6:532}),
    }
    for q in range(1, 5):
        result = census(q)
        print(q, result, flush=True)
        assert result == expected[q], (q, result, expected[q])
