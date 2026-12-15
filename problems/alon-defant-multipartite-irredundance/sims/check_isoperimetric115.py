"""Independent exact graph-neighborhood vs Ferrers-DP regression.
No external dependencies. All masses and boundaries are integers.
"""
from fractions import Fraction
from itertools import product
from math import prod


def suffix_min(a):
    out = list(a)
    for i in range(len(out) - 2, -1, -1):
        out[i] = min(out[i], out[i + 1])
    return out


def literal(parts):
    # Quotient-cell enumeration, exact because filling clone cells preserves
    # the whole open neighborhood. Independently compare actual vertex
    # enumeration for small N by passing the expanded label sequences.
    cells = list(product(*(range(len(p)) for p in parts)))
    weights = [prod(p[c] for p, c in zip(parts, cell)) for cell in cells]
    return enumerate_graph(cells, weights)


def actual(parts):
    labels = [[j for j, a in enumerate(p) for _ in range(a)] for p in parts]
    vertices = list(product(*labels))
    return enumerate_graph(vertices, [1] * len(vertices))


def enumerate_graph(vertices, weights):
    n = len(vertices)
    N = sum(weights)
    adj = [sum(1 << j for j, v in enumerate(vertices)
               if all(x != y for x, y in zip(u, v))) for u in vertices]
    mass = [0] * (1 << n)
    neighbors = [0] * (1 << n)
    best = [N + 1] * (N + 1)
    for S in range(1 << n):
        if S:
            bit = S & -S
            rest = S ^ bit
            j = bit.bit_length() - 1
            mass[S] = mass[rest] + weights[j]
            neighbors[S] = neighbors[rest] | adj[j]
    for S in range(1 << n):
        m = mass[S]
        best[m] = min(best[m], mass[neighbors[S]])
    return suffix_min(best)


def ferrers(parts):
    a = [max(p) for p in parts]
    b = [sum(p) - aa for p, aa in zip(parts, a)]
    N = prod(sum(p) for p in parts)
    if 0 in b:
        return [0] * (N + 1)
    A = [i for i in range(len(a)) if b[i] <= a[i]]
    B = sorted((i for i in range(len(a)) if b[i] > a[i]),
               key=lambda i: Fraction(b[i], a[i]), reverse=True)

    def weight(group, mask):
        return prod(b[i] if mask >> j & 1 else a[i] for j, i in enumerate(group))

    R, C = 1 << len(A), 1 << len(B)
    row = sorted(range(R), key=lambda m: (-weight(A, m), m.bit_count(), m))
    P, Q = [0], [0]
    for j in range(C):
        P.append(P[-1] + weight(B, j))
        Q.append(Q[-1] + weight(B, (C - 1) ^ j))
    # Independent sparse recurrence; no suffix-min optimization, so every
    # predecessor length is explicitly checked.
    dp = {(C, 0): 0}
    for i in row:
        x, y = weight(A, i), weight(A, (R - 1) ^ i)
        nxt = {}
        for (g, m), cost in dp.items():
            for h in range(g + 1):
                key = (h, m + x * P[h])
                nxt[key] = min(nxt.get(key, N + 1), cost + y * Q[h])
        dp = nxt
    out = [N + 1] * (N + 1)
    for (_, m), cost in dp.items():
        out[m] = min(out[m], cost)
    return suffix_min(out)


def partitions(n, top=None):
    if n == 0:
        yield ()
    else:
        for p in range(min(n, top or n), 1 - 1, -1):
            for rest in partitions(n - p, p):
                yield (p,) + rest


def main():
    # Every ordered product from all integer partitions of orders 2..5,
    # restricted only by exact finite enumeration budget. Include edgeless,
    # tied, strict-majority, balanced, and mixed-bias factors.
    choices = [p for n in range(2, 6) for p in partitions(n)]
    graph_cases = 0
    vertex_cases = 0
    thresholds = 0
    for d in range(1, 5):
        for parts in product(choices, repeat=d):
            if prod(map(len, parts)) > 16 or prod(map(sum, parts)) > 150:
                continue
            N = prod(map(sum, parts))
            # Canonical factor order suffices by coordinate symmetry.
            if tuple(sorted(parts)) != parts:
                continue
            expected = ferrers(parts)
            observed = literal(parts)
            assert expected == observed, (parts, expected, observed)
            graph_cases += 1
            thresholds += N + 1
            if N <= 16:
                assert actual(parts) == expected, parts
                vertex_cases += 1
    p = [(3, 1)] * 3
    out = ferrers(p)
    assert [out[m] for m in (36, 45, 46, 54)] == [4, 7, 10, 10]
    print(f"PASS quotient graphs={graph_cases} literal vertex graphs={vertex_cases} profile thresholds={thresholds}")


if __name__ == '__main__':
    main()
