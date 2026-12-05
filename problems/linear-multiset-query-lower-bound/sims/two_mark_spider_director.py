from collections import Counter
from itertools import combinations


def spider(m, marks):
    out = [Counter() for _ in range(m + 4)]
    # All connected subsets: long-arm intervals, short-leaf singletons,
    # and center-containing prefixes with 0, 1 or 2 short leaves.
    for a in range(1, m + 1):
        for b in range(a, m + 1):
            out[b - a + 1][sum(a <= x <= b for x in marks)] += 1
    out[1][0] += 2
    for b in range(m + 1):
        for l in range(3):
            out[1 + b + l][sum(0 <= x <= b for x in marks)] += (1, 2, 1)[l]
    return out


def delta(x, y):
    return {i: {j: x[i][j] - y[i][j] for j in x[i].keys() | y[i].keys()
                if x[i][j] != y[i][j]}
            for i in range(1, len(x)) if x[i] != y[i]}


def joined(m, L, marks):
    n = m + 3 + L
    adj = [set() for _ in range(n)]
    def edge(a, b):
        adj[a].add(b); adj[b].add(a)
    for j in range(m): edge(j, j + 1)
    edge(0, m + 1); edge(0, m + 2)
    for a in range(m + 3, n):
        for b in range(a): edge(a, b)
    out = [Counter() for _ in range(n + 1)]
    for s in range(1, n + 1):
        for I in combinations(range(n), s):
            remaining = set(I); todo = [remaining.pop()]
            while todo:
                for v in adj[todo.pop()] & remaining:
                    remaining.remove(v); todo.append(v)
            if not remaining: out[s][sum(x in I for x in marks)] += 1
    return out


if __name__ == '__main__':
    pairs = singles = pads = 0
    for m in range(4, 81):
        supports = []
        for s in range(2, m // 2 + 1):
            a, b = s - 2, m - s - 1
            x, y = spider(m, (a, b)), spider(m, (a + 1, b + 1))
            expected = {s: {0: -1, 1: 1}, m + 1 - s: {1: -1, 2: 1}}
            assert delta(x, y) == expected, (m, s, delta(x, y))
            pairs += 1; supports.extend(expected)
            if m <= 8:
                for L in (1, 2):
                    assert delta(joined(m, L, (a, b)), joined(m, L, (a + 1, b + 1))) == expected
                    pads += 1
        if m % 2:
            j = (m - 3) // 2
            x, y = spider(m, (j,)), spider(m, (j + 1,))
            expected = {(m + 1) // 2: {0: -1, 1: 1}}
            assert delta(x, y) == expected
            supports.extend(expected); singles += 1
        assert len(set(supports)) == len(supports)
    print('PASS spider pair witnesses', pairs, 'central witnesses', singles, 'direct joined witnesses', pads)
