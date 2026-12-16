"""Literal exact optimum-28 certificate for 15 labels (Agent 47)."""
from collections import Counter
from itertools import combinations, product

A = (2, 13, 5, 11, 9, 12, 3, 10, 4, 7, 6, 14, 0, 1, 8)
B = (1, 3, 4, 7, 9, 12, 6, 8, 10, 13, 11, 14, 0, 2, 5)


def triples(row):
    assert sorted(row) == list(range(15))
    ans = {tuple(sorted((row[k + a], row[k + 2 + b], row[k + 4 + c])))
           for k in (0, 6) for a, b, c in product(range(2), repeat=3)}
    ans.add(tuple(sorted(row[12:])))
    assert len(ans) == 17
    return ans


def shift(row, t):
    return tuple(14 if x == 14 else (x + t) % 14 for x in row)


def gap(t):
    a, b, c = t
    v = (b-a, c-b, 14+a-c)
    return min(v, v[1:]+v[:1], v[2:]+v[:2])


def main():
    rows = [shift(row, t) for row in (A, B) for t in range(14)]
    C = Counter(t for row in rows for t in triples(row))
    assert len(rows) == 28 and set(C) == set(combinations(range(15), 3))
    assert Counter(C.values()) == {1: 434, 2: 21}
    assert all(c == 1 for t, c in C.items() if 14 not in t)
    G = [{gap(t) for t in triples(row) if 14 not in t} for row in (A, B)]
    assert len(G[0]) == len(G[1]) == 13 and not (G[0] & G[1])
    assert G[0] | G[1] == {gap(t) for t in combinations(range(14), 3)}
    D = [{min(b-a, 14-b+a) for a, b, c in triples(row) if c == 14}
         for row in (A, B)]
    assert D == [{1, 3, 4, 6}, {2, 4, 5, 7}]
    # All component profiles: -1 denotes no component, t >= 0 a component
    # with t pairs, 3+t active labels and 2**t covered triples.
    for p in product(range(-1, 4), repeat=5):
        if sum(3+t for t in p if t >= 0) <= 15:
            cap = sum(2**t for t in p if t >= 0)
            assert cap <= 17
            if p.count(3) < 2:
                assert cap <= 14
    # 27 blocks would require at least 26 full blocks and at most five
    # outside incidences per palette label, yielding 78 > 75.
    assert 26*17 + 14 >= 455 > 25*17 + 2*14
    assert (27*4-91)//3 == 5 and 26*3 > 15*5
    print('PASS: 28 blocks, 455 triples, multiplicities 434 x 1 + 21 x 2; '
          'component capacity and lower-bound arithmetic checked.')


if __name__ == '__main__':
    main()
