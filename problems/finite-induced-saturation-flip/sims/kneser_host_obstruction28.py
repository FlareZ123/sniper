"""Exact checks for A28's Kneser obstruction; no numerical optimization."""
from itertools import product
from fractions import Fraction


def support_types(r):
    return sorted({
        (a + 2*b + j, h, a + 2*b + int(h > 0))
        for a in range(r)
        for b in range(r-a)
        for j in range(b+1)
        for h in range(3)
    })


def dual_check():
    types = support_types(4)
    assert len(types) == 48
    for s, h, rank in types:
        val = 128*(3048 - 1270*s - 1651*h) + 127*2**rank*(64*s + 160*h)
        assert val >= 0, (s, h, rank, val)
    for k in range(2, 5):
        b = k-1
        assert 3048*b - 1270*9 - 1651*2 + 64*18*b + 160*4*b == 4840*b-14732 < 0
    print("PASS exact rational capacity certificate, 48 types, strict gap 212")


def parity(x):
    return x.bit_count() % 2


def embedding_check(r, k):
    # Finite illustration of the general explicit embedding proof.
    rows = []
    cols = []
    row_core = set(range(4*r, 4*r+k-r))
    col_core = set(range(4*r+k-r, 2*k+3*r-2))
    assignments = list(product(range(4), repeat=r))
    for x in assignments:
        rows.append(row_core | {4*p + z for p,z in enumerate(x)})
    labels = [(p,m,sign) for p in range(r) for m in (1,2,3) for sign in (0,1)]
    for p,m,sign in labels:
        # adjacency iff parity equals sign; nonneighbors are opposite
        cols.append(col_core | {4*p+z for z in range(4) if parity(z&m)!=sign})
    assert all(len(s)==k for s in rows+cols)
    assert len({frozenset(s) for s in rows+cols}) == len(rows)+len(cols)
    # Nonempty cores certify all same-shore intersections.
    assert row_core and col_core and row_core.isdisjoint(col_core)
    for x, row in zip(assignments, rows):
        for (p,m,sign),col in zip(labels,cols):
            assert row.isdisjoint(col) == (parity(x[p]&m)==sign)
    assert len(set.union(*(rows+cols))) == 2*k+3*r-2
    assert 3*k+3*r-7 >= 2*k+3*r-2
    print(f"PASS explicit embedding r={r}, k={k}, {len(rows)} rows, {len(cols)} columns")


if __name__ == "__main__":
    dual_check()
    for r in (4,6,8):
        for k in (r+1,r+3):
            embedding_check(r,k)
