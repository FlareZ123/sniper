"""Literal finite diagnostics for the spike-penalty counterexample (not a limit proof)."""
from fractions import Fraction as Q
from random import Random


def value(row, col):
    if row[0] == 'm':
        n = row[1]
        if col is None:
            return Q(1, n)
        k, j = col
        return Q(k, n) if k <= n <= j else Q(0)
    _, k, j, l = row
    return Q(int(col == (k, j) and 1 <= l <= j))


def main():
    cap = 24
    cols = [(k, j) for j in range(1, cap + 1) for k in range(1, j + 1)]
    mainrows = [('m', n) for n in range(1, cap + 1)]
    spikes = [('s', k, j, l) for k, j in cols for l in range(1, j + 1)]
    for r in mainrows:
        assert value(r, (r[1], r[1])) == 1
    for k, j in cols:
        assert all(0 <= value(r, (k, j)) <= 1 for r in mainrows)
        assert sum(value(r, (k, j)) for r in mainrows) <= j
    for r in spikes:
        assert value(r, (r[1], r[2])) == 1 and value(r, None) == 0
    rng = Random(80)
    for _ in range(150):
        y = {c: Q(rng.randrange(-5, 6), rng.randrange(1, 8)) for c in rng.sample(cols, 12)}
        m = sum(abs(sum(a * value(r, c) for c, a in y.items())) for r in mainrows)
        s = sum(j * abs(a) for (k, j), a in y.items())
        assert m <= s
    for _ in range(250):
        a = {r: Q(rng.randrange(-7, 8), rng.randrange(1, 10))
             for r in rng.sample(mainrows + spikes, 32)}
        base = sum(t * value(r, None) for r, t in a.items())
        for k in range(1, cap + 1):
            j = cap + k  # beyond every sampled main and spike index
            esc = sum(t * value(r, (k, j)) for r, t in a.items())
            tail = sum(t / r[1] for r, t in a.items() if r[0] == 'm' and r[1] >= k)
            head = sum(t / r[1] for r, t in a.items() if r[0] == 'm' and r[1] < k)
            assert esc == k * tail and base == head + tail
            assert abs(base) <= abs(head) + abs(esc) / k
    print(f'PASS {len(cols)} columns, {len(spikes)} spike rows, 150 mass tests, 6000 escaping-column identities')


if __name__ == '__main__':
    main()
