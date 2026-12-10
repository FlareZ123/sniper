#!/usr/bin/env python3
"""Exact local width-eight witnesses from Table 2 of arXiv:2611.25982v1.

Matrices are stored by columns (hex bytes are vectors in F_2^8).  The script
checks the full eight-dimensional semifield spread sets, their six-dimensional
subspaces, generated associative algebras, and common centralizers.
"""

S1 = [
    [int(x, 16) for x in row] for row in [
        ("01", "02", "04", "08", "10", "20", "40", "80"),
        ("02", "04", "08", "03", "50", "A0", "70", "E0"),
        ("04", "08", "03", "06", "20", "40", "80", "30"),
        ("08", "03", "06", "0C", "A0", "70", "E0", "F0"),
        ("10", "20", "40", "80", "11", "43", "35", "CF"),
        ("20", "40", "80", "30", "55", "7F", "F2", "96"),
        ("40", "80", "30", "60", "22", "86", "6A", "BD"),
        ("80", "30", "60", "C0", "AA", "ED", "D4", "1C"),
    ]
]
S2 = [
    [int(x, 16) for x in row] for row in [
        ("01", "02", "04", "08", "10", "20", "40", "80"),
        ("02", "04", "08", "10", "20", "40", "80", "81"),
        ("04", "33", "C4", "F5", "98", "9F", "1B", "3D"),
        ("08", "3E", "F4", "65", "B0", "AD", "DA", "DC"),
        ("10", "93", "7B", "B4", "85", "47", "39", "46"),
        ("20", "C7", "03", "7E", "34", "71", "7F", "1E"),
        ("40", "0C", "DA", "B0", "0E", "10", "85", "B6"),
        ("80", "EB", "5C", "E3", "4E", "6E", "48", "93"),
    ]
]

I = [1 << i for i in range(8)]
ZERO = [0] * 8


def apply(A, x):
    y = 0
    for i, col in enumerate(A):
        if (x >> i) & 1:
            y ^= col
    return y


def mm(A, B):
    return [apply(A, col) for col in B]


def rank(A):
    pivots = {}
    for col in A:
        x = col
        while x:
            p = x.bit_length() - 1
            if p in pivots:
                x ^= pivots[p]
            else:
                pivots[p] = x
                break
    return len(pivots)


def enc(A):
    return sum(col << (8 * i) for i, col in enumerate(A))


def add(basis, x):
    while x:
        p = x.bit_length() - 1
        if p in basis:
            x ^= basis[p]
        else:
            basis[p] = x
            return True
    return False


def span_dim(matrices):
    basis = {}
    for A in matrices:
        add(basis, enc(A))
    return len(basis)


def combinations(generators):
    values = [ZERO[:]]
    for G in generators:
        values += [[a ^ b for a, b in zip(M, G)] for M in values]
    return values[1:]


def algebra_dim(generators):
    """Span of all words, closed by right multiplication by each generator."""
    basis, queue = {}, []
    for A in [I] + list(generators):
        if add(basis, enc(A)):
            queue.append(A)
    pos = 0
    while pos < len(queue) and len(basis) < 64:
        A = queue[pos]
        pos += 1
        for G in generators:
            B = mm(A, G)
            if add(basis, enc(B)):
                queue.append(B)
    return len(basis)


def to_rows(cols):
    return [sum(((cols[c] >> r) & 1) << c for c in range(8))
            for r in range(8)]


def to_cols(rows):
    return [sum(((rows[r] >> c) & 1) << r for r in range(8))
            for c in range(8)]


def mm_rows(A, B):
    cols = to_cols(B)
    return [sum(((A[r] & cols[c]).bit_count() & 1) << c
                for c in range(8)) for r in range(8)]


def nullspace(equations, n=64):
    rows = [x for x in equations if x]
    pivots, r = [], 0
    for c in range(n):
        j = next((j for j in range(r, len(rows)) if (rows[j] >> c) & 1), None)
        if j is None:
            continue
        rows[r], rows[j] = rows[j], rows[r]
        for k in range(len(rows)):
            if k != r and ((rows[k] >> c) & 1):
                rows[k] ^= rows[r]
        pivots.append(c)
        r += 1
        if r == len(rows):
            break
    free = [c for c in range(n) if c not in pivots]
    result = []
    for f in free:
        x = 1 << f
        for i, p in enumerate(pivots):
            if (rows[i] >> f) & 1:
                x |= 1 << p
        result.append(x)
    return result


def centralizer(generators):
    equations = []
    for G in generators:
        R = to_rows(G)
        for r in range(8):
            for c in range(8):
                e = 0
                for k in range(8):
                    if (R[k] >> c) & 1:  # (XG)[r,c]
                        e ^= 1 << (8 * r + k)
                    if (R[r] >> k) & 1:  # (GX)[r,c]
                        e ^= 1 << (8 * k + c)
                equations.append(e)
    return [
        [sum(((x >> (8 * r + c)) & 1) << c for c in range(8))
         for r in range(8)]
        for x in nullspace(equations)
    ]


def check(name, matrices, expected):
    assert len(matrices) == 8 and span_dim(matrices) == 8
    full = combinations(matrices)
    assert len(full) == 255 and all(rank(A) == 8 for A in full)
    six = matrices[:6]
    local = combinations(six)
    assert span_dim(six) == 6 and len(local) == 63
    assert all(rank(A) == 8 for A in local)
    bdim = algebra_dim(six)
    assert bdim == algebra_dim(matrices) == expected
    cent = centralizer(six)
    assert len(cent) == len(centralizer(matrices))
    print(f"{name}: spread 8D, 255/255 invertible; six-space 6D, "
          f"63/63 invertible; algebra dimension {bdim}; "
          f"centralizer dimension {len(cent)}")
    if name == "S1":
        assert bdim == 64 and len(cent) == 1
        assert cent[0] == to_rows(I)
    else:
        assert name == "S2" and bdim == 32 and len(cent) == 2
        identity = to_rows(I)
        C = next(X for X in cent if X != identity)
        C2 = mm_rows(C, C)
        assert all((C2[i] ^ C[i] ^ identity[i]) == 0 for i in range(8))
        assert all(mm_rows(C, to_rows(A)) == mm_rows(to_rows(A), C)
                   for A in matrices)
        assert len(centralizer([to_cols(C)])) == 32
        print("  C row masks:", " ".join(f"{x:02X}" for x in C))
        print("  C^2 + C + I = 0 and C commutes with all eight matrices;")
        print("  generated algebra = End_F4(F4^4) = M4(F4).")


if __name__ == "__main__":
    check("S1", S1, 64)
    check("S2", S2, 32)
