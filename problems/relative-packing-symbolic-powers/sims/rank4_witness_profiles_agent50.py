#!/usr/bin/env python3
"""Exhaustive rank-4 five-witness profile reduction for the k=3 packing problem.

This enumerates only the five-generator incidence profiles forced by the
minimal-counterexample reduction. It does NOT test whether a profile can be
completed by additional generators, so it is not a proof that rank 4 is settled.
No third-party packages are required.
"""
from itertools import combinations, combinations_with_replacement, permutations

RANK = 4
MAX_VERTICES = 12
MAX_DOUBLE = 2 * RANK - 4
EDGE_COUNT = 5
P_BITS = (0, 1)
X_BITS = (2, 3, 4)

MASKS = tuple(
    s for s in range(1, 1 << EDGE_COUNT)
    if (s & 3).bit_count() <= 1
    and (
        (s.bit_count() <= 2 and (s & 28).bit_count() <= 1)
        or (
            s.bit_count() >= 3
            and (s & 3).bit_count() == 1
            and (s & 28).bit_count() >= 2
        )
    )
)
TRIPLES = tuple(combinations(range(EDGE_COUNT), 3))
ALL_TRIPLES = (1 << len(TRIPLES)) - 1
BAD = {
    s: sum(
        1 << j
        for j, triple in enumerate(TRIPLES)
        if sum((s >> i) & 1 for i in triple) > (s.bit_count() + 1) // 2
    )
    for s in MASKS
}
GENERATOR_PERMUTATIONS = tuple(
    tuple(p) + tuple(q)
    for p in permutations(P_BITS)
    for q in permutations(X_BITS)
)


def bit_values(mask):
    while mask:
        bit = mask & -mask
        yield bit
        mask -= bit


def is_cover(edges, vertices):
    return all(edge & vertices for edge in edges)


def is_antichain(edges):
    return all(
        (left & right) != left
        for i, left in enumerate(edges)
        for j, right in enumerate(edges)
        if i != j
    )


def has_three_packing(edges, singles, doubles):
    for e, f, g in combinations_with_replacement(edges, 3):
        single_conflict = ((e & f) | (f & g) | (g & e)) & singles
        double_conflict = (e & f & g) & doubles
        if not single_conflict and not double_conflict:
            return True
    return False


def minimal_capacity_witness(edges, singles, doubles):
    """tau_a >= 3 and every vertex lies in a weight-3 cover."""
    vertices = singles | doubles
    if any(is_cover(edges, v) for v in bit_values(vertices)):
        return False
    if any(
        is_cover(edges, u | v)
        for u, v in combinations(bit_values(singles), 2)
    ):
        return False

    covered = 0
    for d in bit_values(doubles):
        for s in bit_values(singles):
            cover = d | s
            if is_cover(edges, cover):
                covered |= cover
    for u, v, w in combinations(bit_values(singles), 3):
        cover = u | v | w
        if is_cover(edges, cover):
            covered |= cover
    return covered == vertices


def residual_cover_rule(edges, singles, doubles):
    """Every witness edge has a residual cover of cost at most one."""
    for edge in edges:
        zero = edge & singles
        ones = (singles ^ zero) | (edge & doubles)
        if is_cover(edges, zero):
            continue
        if not any(is_cover(edges, zero | v) for v in bit_values(ones)):
            return False
    return True


def canonical(rows):
    for permutation in GENERATOR_PERMUTATIONS:
        transformed = tuple(sorted(
            sum(1 << permutation[i] for i in range(EDGE_COUNT) if row >> i & 1)
            for row in rows
        ))
        if transformed < rows:
            return False
    return True


def enumerate_profiles():
    profiles = set()

    def visit(rows, last, degrees, doubles, p_singles, q_singles, bad):
        n = len(rows)
        if (
            n >= 5
            and 1 <= doubles <= MAX_DOUBLE
            and p_singles >= 2
            and q_singles >= 2
            and bad == ALL_TRIPLES
            and canonical(rows)
        ):
            singles = sum(
                1 << i for i, row in enumerate(rows) if row.bit_count() <= 2
            )
            double_vertices = ((1 << n) - 1) ^ singles
            edges = tuple(
                sum(1 << j for j, row in enumerate(rows) if row >> i & 1)
                for i in range(EDGE_COUNT)
            )
            vertex_bound = 12 if doubles == 1 else 11
            if (
                n <= vertex_bound
                and is_antichain(edges)
                and not has_three_packing(edges, singles, double_vertices)
                and minimal_capacity_witness(edges, singles, double_vertices)
                and residual_cover_rule(edges, singles, double_vertices)
            ):
                profiles.add(rows)

        if n >= MAX_VERTICES:
            return
        for j in range(last, len(MASKS)):
            row = MASKS[j]
            next_doubles = doubles + int(row.bit_count() >= 3)
            if next_doubles > MAX_DOUBLE:
                continue
            next_degrees = tuple(
                degrees[i] + ((row >> i) & 1) for i in range(EDGE_COUNT)
            )
            if max(next_degrees) > RANK:
                continue
            single = row.bit_count() <= 2
            next_p = p_singles + int(single and bool(row & 1))
            next_q = q_singles + int(single and bool(row & 2))
            if next_p + RANK - next_degrees[0] < 2:
                continue
            if next_q + RANK - next_degrees[1] < 2:
                continue
            next_n = n + 1
            if next_n > (12 if next_doubles == 1 else 11):
                continue
            yield from visit(
                rows + (row,), j, next_degrees, next_doubles,
                next_p, next_q, bad | BAD[row]
            )

    for _ in visit((), 0, (0,) * EDGE_COUNT, 0, 0, 0, 0):
        pass
    return tuple(sorted(profiles))


if __name__ == "__main__":
    profiles = enumerate_profiles()
    print(f"canonical rank-4 witness profiles: {len(profiles)}")
    for i, rows in enumerate(profiles, 1):
        print(f"{i}: rows={rows}")
    if len(profiles) != 116:
        raise SystemExit("Unexpected profile count: inspect the reduction or implementation")
