#!/usr/bin/env python3
"""Exact certificate for two-point-deleted prescribed-sum triples.
All abelian groups of orders 7..36; independent literal triple enumeration.
No external dependencies. Python 3.8+.
"""
from itertools import product, combinations
from math import prod


def factor_lists(budget, lower=2):
    """All nondecreasing direct cyclic factor lists with product <= budget."""
    yield ()
    for d in range(lower, budget + 1):
        for ds in factor_lists(budget // d, d):
            yield (d,) + ds


def group(ds):
    pts = list(product(*(range(d) for d in ds)))
    idx = {v: i for i, v in enumerate(pts)}
    add = [[idx[tuple((a+b) % d for a, b, d in zip(u, v, ds))]
            for v in pts] for u in pts]
    neg = [idx[tuple(-a % d for a, d in zip(u, ds))] for u in pts]
    dbl = [add[i][i] for i in range(len(pts))]
    tpl = [add[i][dbl[i]] for i in range(len(pts))]
    return add, neg, dbl, tpl, set(dbl), dbl.count(0)


def predicted(ds, a, x, add, neg, dbl, tpl, H, q):
    n, h = prod(ds), len(H)
    x_pair = x in (0, a)
    a2 = dbl[a] == 0
    xm = add[x][neg[a]]
    return (
        (h == 1 and x_pair)
        or (h == 2 and a in H and x_pair)
        or (q == 2 and h >= 9 and a2 and a not in H and x_pair
            and all(6 % d == 0 for d in ds))
        or (n == 8 and h == 2 and a in H and dbl[x] == a)
        or (n == 8 and h == 2 and a2 and a not in H
            and ((x in H and x != 0) or (xm in H and x != a)))
        or (n == 8 and q == 2 and a in H
            and (dbl[x] == a or (a2 and x_pair)))
        or (n == 12 and tpl[a] == 0 and dbl[dbl[x]] == 0 and x not in H)
    )


def verify(ds):
    n = prod(ds)
    add, neg, dbl, tpl, H, q = group(ds)
    profiles = cells = triples = positive = 0
    for a in range(1, n):
        allowed = [y for y in range(1, n) if y != a]
        inc = [[0] * n for _ in range(n)]
        for u, v, w in combinations(allowed, 3):
            x = add[add[u][v]][w]
            for y in (u, v, w):
                inc[x][y] += 1
            triples += 1
        for x in range(n):
            xm = add[x][neg[a]]
            xmm = add[xm][neg[a]]
            vals = []
            for y in allowed:
                delta = ((y == x) + (y == xm) + (y == xmm)
                         + (tpl[y] == x) + (dbl[y] == x) + (dbl[y] == xm))
                assert delta <= 3
                r2 = n - 6 - q * (add[x][neg[y]] in H) + 2 * delta
                assert r2 == 2 * inc[x][y], (ds, a, x, y, r2, inc[x][y])
                vals.append(r2)
                cells += 1
            actual = vals[0] > 0 and min(vals) == max(vals)
            pred = predicted(ds, a, x, add, neg, dbl, tpl, H, q)
            assert actual == pred, (ds, a, x, vals, pred)
            positive += actual
            profiles += 1
    return profiles, cells, triples, positive


def main():
    ds_list = sorted((ds for ds in factor_lists(36) if 7 <= prod(ds) <= 36),
                     key=lambda ds: (prod(ds), ds))
    total = [0, 0, 0, 0]
    for ds in ds_list:
        row = verify(ds)
        total = [a+b for a, b in zip(total, row)]
        if row[-1]:
            print('positive factor list', ds, 'profiles', row[-1])
    print(f'PASS {len(ds_list)} direct cyclic factor lists, {total[0]} profiles, '
          f'{total[1]} forced incidences, {total[2]} literal triples, '
          f'{total[3]} positive profiles (isomorphic lists may repeat)')


if __name__ == '__main__':
    main()
