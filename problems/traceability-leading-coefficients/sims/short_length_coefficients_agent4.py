from itertools import combinations, product
from collections import Counter


def construct(t, q):
    n = t + 1
    m = max(q, n * (q - 1) // t)
    if m == q:
        return [tuple([i] * n) for i in range(q)]
    group_sizes = [m - q + 1] * n
    group_sizes[0] += m - sum(group_sizes)
    assert all(v >= 2 for v in group_sizes)
    typ = [i for i, size in enumerate(group_sizes) for _ in range(size)]
    rows = [[0] * n for _ in typ]
    for i in range(n):
        a = 1
        for j, tp in enumerate(typ):
            if tp != i:
                rows[j][i] = a
                a += 1
        assert a <= q
    return [tuple(row) for row in rows]


def check_private(code, q, t):
    n = len(code[0])
    assert len(set(code)) == len(code)
    freqs = [Counter(x[i] for x in code) for i in range(n)]
    assert all(0 <= v < q for x in code for v in x)
    assert all(sum(freqs[i][x[i]] > 1 for i in range(n)) <= 1 for x in code)
    assert n > t


def check_literal(code, t):
    num = 0
    for k in range(1, min(len(code), t) + 1):
        for coal in combinations(range(len(code)), k):
            c = set(coal)
            if len(c) == len(code):
                continue
            opts = [set(code[j][i] for j in c) for i in range(len(code[0]))]
            for z in product(*opts):
                a = [sum(u == v for u, v in zip(x, z)) for x in code]
                assert max(a[j] for j in c) > max(a[j] for j in range(len(code)) if j not in c), (code, coal, z, a)
                num += 1
    return num


def arithmetic():
    count = 0
    for t in range(3, 201):
        for f in range(1, 2*t):
            assert max(0, f-2) <= 2*(t-1)
            assert max(0, f-2) <= 2*(t-2)+1
            count += 1
        assert 1+2*(t-2) >= t
        assert 2*(t-2) >= t-1
        assert 1+(t-2) == t-1
    return count


def main():
    n_models = n_desc = 0
    for t in range(2, 12):
        for q in range(1, 101):
            c = construct(t, q)
            check_private(c, q, t)
            assert len(c) == max(q, (t+1)*(q-1)//t)
            n_models += 1
    for t, qmax in [(2, 10), (3, 8), (4, 6), (5, 5)]:
        for q in range(1, qmax+1):
            c = construct(t, q)
            n_desc += check_literal(c, t)
            n_desc += check_literal([x+(0,) for x in c], t)
    print(f'PASS: {n_models} construction parameter pairs, {n_desc} literal descendants, {arithmetic()} capacity cases')


if __name__ == '__main__':
    main()
