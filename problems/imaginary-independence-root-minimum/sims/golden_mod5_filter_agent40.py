#!/usr/bin/env python3
"""Exact mod-5 necessary filter for the order-23 golden-root reduction.

The graph is represented by two clique shores K and Q and a remainder Z.
Edges inside K and Q are complete; all other edges are supplied as bitmasks.
No external packages are required.
"""
from __future__ import annotations

from math import comb
import random


def quartic_residue(coeffs: list[int]) -> tuple[int, int, int, int]:
    """Return P mod (x^4 + 3*x^2 + 1) in the basis 1,x,x^2,x^3."""
    if not coeffs:
        return (0, 0, 0, 0)
    powers = [(1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)]
    for n in range(4, len(coeffs)):
        u, v = powers[n - 4], powers[n - 2]
        powers.append(tuple(-u[j] - 3 * v[j] for j in range(4)))
    out = [0, 0, 0, 0]
    for coefficient, vector in zip(coeffs, powers):
        for j in range(4):
            out[j] += coefficient * vector[j]
    return tuple(out)


def mod5_signature(coeffs: list[int]) -> tuple[int, int, int, int]:
    """Return (P(1), P(-1), P'(1), P'(-1)) modulo 5."""
    p1 = pm1 = dp1 = dpm1 = 0
    for n, c in enumerate(coeffs):
        p1 += c
        pm1 += c * (-1 if n & 1 else 1)
        if n:
            dp1 += n * c
            dpm1 += n * c * (-1 if (n - 1) & 1 else 1)
    return p1 % 5, pm1 % 5, dp1 % 5, dpm1 % 5


def shore_subtracted_mod5_targets(q: int, k: int = 12) -> tuple[int, int, int, int]:
    """Necessary signature of P_H - ((1+x)^k + (1+x)^q - 1)."""
    degree = max(k, q)
    pure = [comb(k, j) + comb(q, j) for j in range(degree + 1)]
    pure[0] -= 1
    signature = mod5_signature(pure)
    return tuple((-value) % 5 for value in signature)


def _is_clique(mask: int, adjacency: list[int]) -> bool:
    remaining = mask
    while remaining:
        bit = remaining & -remaining
        v = bit.bit_length() - 1
        remaining ^= bit
        if remaining & ~adjacency[v]:
            return False
    return True


def cross_four_cycle_count(cross_q_to_k: list[int]) -> int:
    """Count K_{2,2} subgraphs in the cross-shore bipartite graph."""
    return sum(
        comb((cross_q_to_k[i] & cross_q_to_k[j]).bit_count(), 2)
        for i in range(len(cross_q_to_k))
        for j in range(i + 1, len(cross_q_to_k))
    )


def cross_four_cycle_degree_upper(cross_q_to_k: list[int], k: int) -> int:
    """Upper bound C4 <= sum_{j>=2}(j-1)*binom(d_j,2) for sorted K degrees."""
    degrees = [sum((mask >> v) & 1 for mask in cross_q_to_k) for v in range(k)]
    degrees.sort(reverse=True)
    return sum(j * comb(degrees[j], 2) for j in range(1, len(degrees)))


def _partitions(total: int, slots: int, max_part: int):
    """Yield nonincreasing integer degree sequences of the given total."""
    if total == 0:
        yield ()
        return
    if slots == 0 or max_part == 0:
        return
    for first in range(min(total, max_part), 0, -1):
        for tail in _partitions(total - first, slots - 1, first):
            yield (first,) + tail


def max_degree_sequence_c4_upper(total_edges: int, q: int, k: int = 12) -> int:
    """Exhaust the degree partitions to maximize the C4 upper bound."""
    best = 0
    for e in range(total_edges + 1):
        for part in _partitions(e, k, q):
            degrees = part + (0,) * (k - len(part))
            bound = sum(j * comb(degrees[j], 2) for j in range(1, k))
            best = max(best, bound)
    return best


def two_clique_shore_polynomial(
    q: int,
    k: int,
    cross_q_to_k: list[int],
    mark_q: list[int],
    mark_k: list[int],
    mark_adjacency: list[int],
) -> list[int]:
    """Compute the exact clique polynomial by unique (Q,Z,K) decomposition.

    Bit i of cross_q_to_k[j] says that q_j is adjacent to k_i.
    mark_q[z] and mark_k[z] are the Q/K neighborhoods of mark z.
    mark_adjacency[z] is the Z-neighborhood bitmask of z.
    """
    h = len(mark_q)
    if len(cross_q_to_k) != q or len(mark_k) != h or len(mark_adjacency) != h:
        raise ValueError("inconsistent shore dimensions")
    if any(mask >> k for mask in cross_q_to_k + mark_k):
        raise ValueError("K-neighborhood mask exceeds K shore")
    if any(mask >> q for mask in mark_q):
        raise ValueError("Q-neighborhood mask exceeds Q shore")
    if any(mask >> h for mask in mark_adjacency):
        raise ValueError("Z-neighborhood mask exceeds Z shore")
    for z in range(h):
        if mark_adjacency[z] & (1 << z):
            raise ValueError("mark adjacency has a loop")
        for w in range(h):
            if bool(mark_adjacency[z] >> w & 1) != bool(mark_adjacency[w] >> z & 1):
                raise ValueError("mark adjacency is not symmetric")

    coefficients = [0] * (q + k + h + 1)
    all_k = (1 << k) - 1
    all_z = (1 << h) - 1
    for q_mask in range(1 << q):
        common_k = all_k
        common_z = all_z
        for qv in range(q):
            if q_mask >> qv & 1:
                common_k &= cross_q_to_k[qv]
        for z in range(h):
            if mark_q[z] & q_mask != q_mask:
                common_z &= ~(1 << z)
        q_size = q_mask.bit_count()

        z_sub = common_z
        while True:
            if _is_clique(z_sub, mark_adjacency):
                common_k_z = common_k
                remaining_z = z_sub
                while remaining_z:
                    bit = remaining_z & -remaining_z
                    z = bit.bit_length() - 1
                    remaining_z ^= bit
                    common_k_z &= mark_k[z]
                d = common_k_z.bit_count()
                start = q_size + z_sub.bit_count()
                for j in range(d + 1):
                    coefficients[start + j] += comb(d, j)
            if z_sub == 0:
                break
            z_sub = (z_sub - 1) & common_z
    return coefficients


def two_clique_shore_mod5_signature(
    q: int,
    k: int,
    cross_q_to_k: list[int],
    mark_q: list[int],
    mark_k: list[int],
    mark_adjacency: list[int],
) -> tuple[int, int, int, int]:
    """Compute the four evaluations directly, without forming coefficients.

    For each clique pair (A,T) on Q and Z, let s=|A|+|T| and let d be
    the number of common K-neighbors. Its clique contribution is
    x^s(1+x)^d. At x=-1 only d=0 terms survive; in the derivative,
    only d=0 or d=1 terms survive.
    """
    h = len(mark_q)
    all_k = (1 << k) - 1
    all_z = (1 << h) - 1
    values = [0, 0, 0, 0]
    for q_mask in range(1 << q):
        common_k = all_k
        common_z = all_z
        for qv in range(q):
            if q_mask >> qv & 1:
                common_k &= cross_q_to_k[qv]
        for z in range(h):
            if mark_q[z] & q_mask != q_mask:
                common_z &= ~(1 << z)
        q_size = q_mask.bit_count()
        z_sub = common_z
        while True:
            if _is_clique(z_sub, mark_adjacency):
                common_k_z = common_k
                remaining_z = z_sub
                while remaining_z:
                    bit = remaining_z & -remaining_z
                    z = bit.bit_length() - 1
                    remaining_z ^= bit
                    common_k_z &= mark_k[z]
                d = common_k_z.bit_count()
                s = q_size + z_sub.bit_count()
                values[0] += pow(2, d, 5)
                values[2] += s * (2 ** d) + (d * (2 ** (d - 1)) if d else 0)
                if d == 0:
                    values[1] += (-1) ** s
                    if s:
                        values[3] += s * ((-1) ** (s - 1))
                elif d == 1:
                    values[3] += (-1) ** s
            if z_sub == 0:
                break
            z_sub = (z_sub - 1) & common_z
    return tuple(value % 5 for value in values)


def _brute_clique_polynomial(
    q: int, k: int, cross: list[int], mark_q: list[int], mark_k: list[int], mark_adj: list[int]
) -> list[int]:
    """Independent vertex-subset oracle, used only for small regression graphs."""
    h = len(mark_q)
    n = q + k + h
    adjacency = [0] * n
    for i in range(k):
        for j in range(k):
            if i != j:
                adjacency[q + i] |= 1 << (q + j)
    for i in range(q):
        for j in range(q):
            if i != j:
                adjacency[i] |= 1 << j
    for i in range(q):
        for j in range(k):
            if cross[i] >> j & 1:
                adjacency[i] |= 1 << (q + j)
                adjacency[q + j] |= 1 << i
    for z in range(h):
        zv = q + k + z
        for i in range(q):
            if mark_q[z] >> i & 1:
                adjacency[zv] |= 1 << i
                adjacency[i] |= 1 << zv
        for j in range(k):
            if mark_k[z] >> j & 1:
                adjacency[zv] |= 1 << (q + j)
                adjacency[q + j] |= 1 << zv
        for w in range(h):
            if mark_adj[z] >> w & 1:
                adjacency[zv] |= 1 << (q + k + w)

    out = [0] * (n + 1)
    for subset in range(1 << n):
        if _is_clique(subset, adjacency):
            out[subset.bit_count()] += 1
    return out


def self_test() -> None:
    f = [1, 0, 3, 0, 1]
    assert quartic_residue(f) == (0, 0, 0, 0)
    assert shore_subtracted_mod5_targets(7) == (2, 1, 1, 0)
    assert shore_subtracted_mod5_targets(8) == (4, 1, 0, 0)
    rng = random.Random(40)
    for _ in range(250):
        quotient = [rng.randint(-5, 5) for _ in range(rng.randint(1, 12))]
        product = [0] * (len(quotient) + 4)
        for i, a in enumerate(quotient):
            for j, b in enumerate(f):
                product[i + j] += a * b
        assert quartic_residue(product) == (0, 0, 0, 0)
        assert mod5_signature(product) == (0, 0, 0, 0)

    # The filter is necessary, not sufficient.
    assert mod5_signature([5]) == (0, 0, 0, 0)
    assert quartic_residue([5]) == (5, 0, 0, 0)

    # Compare the compact decomposition with a separate exhaustive oracle.
    for _ in range(100):
        q, k, h = 3, 4, 2
        cross = [rng.randrange(1 << k) for _ in range(q)]
        mark_q = [rng.randrange(1 << q) for _ in range(h)]
        mark_k = [rng.randrange(1 << k) for _ in range(h)]
        mark_adj = [2, 1] if rng.randrange(2) else [0, 0]
        fast = two_clique_shore_polynomial(q, k, cross, mark_q, mark_k, mark_adj)
        slow = _brute_clique_polynomial(q, k, cross, mark_q, mark_k, mark_adj)
        assert fast == slow, (cross, mark_q, mark_k, mark_adj, fast, slow)
        assert two_clique_shore_mod5_signature(q, k, cross, mark_q, mark_k, mark_adj) == mod5_signature(fast)

    # Verify the direct signature against the coefficient census in both
    # order-23 geometries, including arbitrary (not necessarily independent) Z.
    for q, h in ((7, 4), (8, 3)):
        k = 12
        for _ in range(250):
            cross = [rng.randrange(1 << k) for _ in range(q)]
            mark_q = [rng.randrange(1 << q) for _ in range(h)]
            mark_k = [rng.randrange(1 << k) for _ in range(h)]
            mark_adj = [0] * h
            for z in range(h):
                for w in range(z + 1, h):
                    if rng.randrange(2):
                        mark_adj[z] |= 1 << w
                        mark_adj[w] |= 1 << z
            coeffs = two_clique_shore_polynomial(q, k, cross, mark_q, mark_k, mark_adj)
            direct = two_clique_shore_mod5_signature(q, k, cross, mark_q, mark_k, mark_adj)
            assert direct == mod5_signature(coeffs)
            assert cross_four_cycle_count(cross) <= cross_four_cycle_degree_upper(cross, k)
            if quartic_residue(coeffs) == (0, 0, 0, 0):
                assert direct == (0, 0, 0, 0)

    # Exact partition enumeration corroborates the degree-sequence case split.
    assert max_degree_sequence_c4_upper(7, 7) == 3
    assert max_degree_sequence_c4_upper(9, 8) == 9
    print("PASS: quartic residue, mod-5 evaluations, two-shore census, and C4 degree bound")


if __name__ == "__main__":
    self_test()
