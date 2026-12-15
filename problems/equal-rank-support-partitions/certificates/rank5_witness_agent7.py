"""Exact lower-bound certificate for feasible real-binary F(5) >= 4."""
from fractions import Fraction
from itertools import product

M = [tuple(map(int, row)) for row in (
    '00001111', '00110011', '10010101', '00101010',
    '01001100', '10001100', '01110000', '10110000',
)]

def rank(rows):
    a = [list(map(Fraction, row)) for row in rows]
    if not a:
        return 0
    k = 0
    for j in range(len(a[0])):
        p = next((p for p in range(k, len(a)) if a[p][j]), None)
        if p is None:
            continue
        a[k], a[p] = a[p], a[k]
        v = a[k][j]
        a[k] = [x / v for x in a[k]]
        for i in range(k + 1, len(a)):
            v = a[i][j]
            if v:
                a[i] = [x - v * y for x, y in zip(a[i], a[k])]
        k += 1
    return k

assert rank(M) == 5
assert any(sum(row) > 1 for row in M)
for side, a in [('row', M), ('column', list(zip(*M)))]:
    valid = {x for x in product((0, 1), repeat=8) if rank(a + [x]) == 5}
    for x in a:
        for u in valid:
            v = tuple(xi - ui for xi, ui in zip(x, u))
            if v in valid:
                assert not any(u) or not any(v), (side, x, u, v)
    ranks = [rank([a[i] for i in range(8) if s >> i & 1]) for s in range(256)]
    assert all(max(ranks[s], ranks[255 ^ s]) >= 4 for s in range(256))
    small = [s for s in range(256) if s.bit_count() >= 4 and ranks[s] <= 3]
    print(side, 'binary vectors in space', len(valid), 'rank<=3 sets of size>=4',
          [tuple(i + 1 for i in range(8) if s >> i & 1) for s in small])
print('PASS: rank five, all contained binary row/column splits trivial, no rank-three pair')
