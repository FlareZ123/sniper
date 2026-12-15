#!/usr/bin/env python3
"""Independent exact checks for Agent99's corank-one and conference lemmas.

Uses edge-subset enumeration, parity-constrained linear solves, and direct
quadratic Gauss sums rather than the author's symplectic-basis routine.
"""
from itertools import combinations
from fractions import Fraction


def rank(rows, n):
    a = list(rows)
    r = 0
    for col in range(n):
        pivot = next((i for i in range(r, len(a)) if (a[i] >> col) & 1), None)
        if pivot is None:
            continue
        a[r], a[pivot] = a[pivot], a[r]
        for i in range(r + 1, len(a)):
            if (a[i] >> col) & 1:
                a[i] ^= a[r]
        r += 1
    return r


def matvec(rows, x):
    return sum((((row & x).bit_count() & 1) << i) for i, row in enumerate(rows))


def qval(rows, x, b=0):
    return (b * x.bit_count() + sum(
        (rows[i] & x & ((1 << i) - 1)).bit_count()
        for i in range(len(rows)) if (x >> i) & 1
    )) & 1


def solve_with_even_parity(rows, rhs):
    n = len(rows)
    augmented = [rows[i] | (((rhs >> i) & 1) << n) for i in range(n)]
    augmented.append((1 << n) - 1)
    pivot_cols = []
    r = 0
    for col in range(n):
        pivot = next((i for i in range(r, len(augmented))
                      if (augmented[i] >> col) & 1), None)
        if pivot is None:
            continue
        augmented[r], augmented[pivot] = augmented[pivot], augmented[r]
        for i in range(len(augmented)):
            if i != r and ((augmented[i] >> col) & 1):
                augmented[i] ^= augmented[r]
        pivot_cols.append(col)
        r += 1
    assert r == n, (rows, rhs, augmented)
    x = 0
    for i, col in enumerate(pivot_cols):
        if (augmented[i] >> n) & 1:
            x |= 1 << col
    assert x.bit_count() % 2 == 0 and matvec(rows, x) == rhs
    return x


def all_regular_graphs(n, k):
    edges = list(combinations(range(n), 2))
    target_edges = n * k // 2
    for chosen in combinations(edges, target_edges):
        degree = [0] * n
        rows = [0] * n
        for i, j in chosen:
            degree[i] += 1
            degree[j] += 1
            rows[i] |= 1 << j
            rows[j] |= 1 << i
        if all(d == k for d in degree):
            yield rows


def toggle(rows, i, j):
    out = list(rows)
    out[i] ^= 1 << j
    out[j] ^= 1 << i
    return out


def is_true_twin(rows, i, j):
    return (rows[i] ^ rows[j]) == ((1 << i) | (1 << j))


def gauss_arf_on_even_space(rows):
    n = len(rows)
    total = 0
    for x in range(1 << n):
        if x.bit_count() % 2 == 0:
            total += 1 if qval(rows, x) == 0 else -1
    expected = 1 << ((n - 1) // 2)
    assert abs(total) == expected, (n, total, expected)
    return 0 if total > 0 else 1


def gauss_arf_on_radical_quotient(rows, b, z):
    n = len(rows)
    assert qval(rows, z, b) == 0
    total = sum(1 if qval(rows, x, b) == 0 else -1 for x in range(1 << n))
    expected = 1 << ((n + 1) // 2)
    assert abs(total) == expected, (n, total, expected)
    return 0 if total > 0 else 1


def verify_corank_one(rows):
    n = len(rows)
    ones = (1 << n) - 1
    k = rows[0].bit_count()
    if n % 2 == 0 or k == 0 or k == n - 1 or rank(rows, n) != n - 1:
        return False
    assert all(r.bit_count() == k for r in rows)
    assert k % 2 == 0
    assert len(set(rows)) == n and all(rows)
    duals = [solve_with_even_parity(rows, ones ^ (1 << i)) for i in range(n)]
    colors = [qval(rows, u) for u in duals]
    p = (sum(r.bit_count() for r in rows) // 2) & 1
    b = 1 ^ p
    assert qval(rows, ones, b) == 1
    alpha = gauss_arf_on_even_space(rows)
    witness = {(c, e): None for c in (0, 1) for e in (0, 1)}
    for i, j in combinations(range(n), 2):
        d = (duals[i] >> j) & 1
        assert d == ((duals[j] >> i) & 1)
        if is_true_twin(rows, i, j):
            assert colors[i] == colors[j]
        edge = (rows[i] >> j) & 1
        if colors[i] == colors[j] and not (edge and is_true_twin(rows, i, j)):
            witness[(colors[i], edge)] = witness[(colors[i], edge)] or (i, j)
        z = duals[i] ^ duals[j] ^ (ones if d == 0 else 0)
        assert (z >> i) & 1 and (z >> j) & 1
        changed = toggle(rows, i, j)
        assert matvec(changed, z) == 0
        assert rank(changed, n) == n - 1
        assert qval(changed, z, b) == (colors[i] ^ colors[j])
        assert all(changed[a] != 0 for a in range(n))
        for a, c in combinations(range(n), 2):
            if changed[a] == changed[c]:
                assert edge == 1 and (a, c) == (i, j) and is_true_twin(rows, i, j)
        if colors[i] == colors[j]:
            new_alpha = gauss_arf_on_radical_quotient(changed, b, z)
            assert new_alpha == (alpha ^ colors[i]), (n, i, j, alpha, colors[i], new_alpha)
    color = next((c for c in (0, 1)
                  if witness[(c, 0)] is not None and witness[(c, 1)] is not None), None)
    assert color is not None, (n, rows, colors, witness)
    return True


def cycle_clique_blowup(base_order, bag_size):
    n = base_order * bag_size
    rows = [0] * n
    for a in range(base_order):
        for u in range(bag_size):
            i = a * bag_size + u
            for v in range(bag_size):
                j = a * bag_size + v
                if i != j:
                    rows[i] |= 1 << j
            for b in ((a - 1) % base_order, (a + 1) % base_order):
                for v in range(bag_size):
                    rows[i] |= 1 << (b * bag_size + v)
    return rows


def verify_twin_color_structure(rows):
    n = len(rows)
    ones = (1 << n) - 1
    k = rows[0].bit_count()
    assert n % 2 == 1 and k % 2 == 0
    assert all(r.bit_count() == k for r in rows)
    assert rank(rows, n) == n - 1
    duals = [solve_with_even_parity(rows, ones ^ (1 << i)) for i in range(n)]
    colors = [qval(rows, u) for u in duals]
    witnesses = {(c, e): None for c in (0, 1) for e in (0, 1)}
    for i, j in combinations(range(n), 2):
        edge = (rows[i] >> j) & 1
        twin = is_true_twin(rows, i, j)
        if twin:
            assert colors[i] == colors[j]
        if colors[i] == colors[j] and not (edge and twin):
            witnesses[(colors[i], edge)] = witnesses[(colors[i], edge)] or (i, j)
    assert any(witnesses[(c, 0)] and witnesses[(c, 1)] for c in (0, 1))
    return n, k, len(set(colors))


def field_mul(x, y, p, nonsquare):
    a, b = x % p, x // p
    c, d = y % p, y // p
    return ((a*c + nonsquare*b*d) % p) + p*((a*d + b*c) % p)


def paley_square(p):
    nonsquares = set(range(1, p)) - {x*x % p for x in range(1, p)}
    ns = min(nonsquares)
    q = p*p
    residues = {field_mul(x, x, p, ns) for x in range(1, q)}
    return [
        sum(1 << j for j in range(q) if i != j and
            (((i % p - j % p) % p) + p*((i // p - j // p) % p)) in residues)
        for i in range(q)
    ]


def affine_restriction(rows):
    n = len(rows)
    return [
        sum(((((rows[i+1] >> (j+1)) & 1) ^
               ((rows[i+1] >> 0) & 1) ^
               ((rows[0] >> (j+1)) & 1)) << j)
            for j in range(n-1))
        for i in range(n-1)
    ]


def nullspace_basis(equations, n):
    a = list(equations)
    pivots = []
    r = 0
    for col in range(n):
        pivot = next((i for i in range(r, len(a)) if (a[i] >> col) & 1), None)
        if pivot is None:
            continue
        a[r], a[pivot] = a[pivot], a[r]
        for i in range(len(a)):
            if i != r and ((a[i] >> col) & 1):
                a[i] ^= a[r]
        pivots.append(col)
        r += 1
    free = [c for c in range(n) if c not in pivots]
    basis = []
    for f in free:
        x = 1 << f
        for i, c in enumerate(pivots):
            if (a[i] >> f) & 1:
                x |= 1 << c
        basis.append(x)
    assert all(sum((((row & x).bit_count() & 1) << i)
                   for i, row in enumerate(equations)) == 0 for x in basis)
    return basis


def coordinate_image(basis, i, j):
    image = {0}
    for x in basis:
        value = ((x >> i) & 1) | (((x >> j) & 1) << 1)
        image |= {v ^ value for v in tuple(image)}
    return image


def verify_even_conference(p):
    rows = paley_square(p)
    n = len(rows)
    t = (n - 1) // 4
    assert t % 2 == 0
    assert all(r.bit_count() == 2*t for r in rows)
    for i, j in combinations(range(n), 2):
        common = (rows[i] & rows[j]).bit_count()
        assert common == t - ((rows[i] >> j) & 1)
    r = rank(rows, n)
    assert rank(affine_restriction(rows), n-1) == r
    square = [matvec(rows, rows[i]) for i in range(n)]
    assert square == rows
    assert all(qval(rows, rows[i]) == 0 for i in range(n))
    kernel_basis = nullspace_basis(rows, n)
    even_kernel_basis = nullspace_basis(rows + [(1 << n) - 1], n)
    assert len(kernel_basis) >= 2 and len(even_kernel_basis) >= 2
    assert all(qval(rows, x) == 0 for x in kernel_basis)
    for i, j in combinations(range(n), 2):
        assert coordinate_image(kernel_basis, i, j) == {0, 1, 2, 3}
        assert coordinate_image(even_kernel_basis, i, j) == {0, 1, 2, 3}
        changed = toggle(rows, i, j)
        assert rank(changed, n) == r + 2
        assert rank(affine_restriction(changed), n-1) == r + 2
    return n, t, r


def verify_boundary_arithmetic():
    s = Fraction(6083, 1000)
    assert s*s > 37
    A = Fraction(7, 12) + Fraction(1, 2)/s
    B = Fraction(70, 3) + s
    C = Fraction(35*35, 3) - 35 - 48
    margin = C - B*B/(4*A)
    assert margin == Fraction(13781818639, 48581000000)
    assert margin > 0
    return margin


def main():
    total = eligible = 0
    for n in (5, 7):
        for k in range(2, n-1, 2):
            for rows in all_regular_graphs(n, k):
                total += 1
                eligible += verify_corank_one(rows)
    print(f'independent edge-subset enumeration: {total} regular graphs; {eligible} corank-one theorem instances')
    for base, size in ((5,3),(7,3),(9,3),(5,5),(7,5),(9,5)):
        print('independent true-twin blowup:', verify_twin_color_structure(cycle_clique_blowup(base, size)))
    for p in (3, 5, 7):
        print('even-t Paley conference:', verify_even_conference(p))
    print('Section 4.1 exact h=37 margin:', verify_boundary_arithmetic())


if __name__ == '__main__':
    main()
