#!/usr/bin/env python3
"""Exact literal-state replay of the all-terminal first upper ULC theorem."""

from collections import Counter

from terminal_state_obstruction68 import binary_rows, deficits


def admissible(H):
    return all(h <= i for i, h in enumerate(H, 1))


def eligible_pair_count(H):
    count = 0
    for v, c in Counter(H).items():
        if c < 2:
            continue
        K = list(H)
        K.remove(v)
        K.remove(v)
        if admissible(K):
            count += c - 1
    return count


def coefficient(poly, degree):
    return poly[degree] if 0 <= degree < len(poly) else 0


def main():
    rows = []
    total_states = total_lemmas = 0
    for n, states in enumerate(binary_rows(8)):
        row = {deficits(word): p for word, p in states.items()}
        components = {}
        for word in states:
            height = start = 0
            orders = []
            for position, bit in enumerate(word, 1):
                height += 1 if bit == 0 else -1
                if height == 0:
                    orders.append((position - start) // 2)
                    start = position
            components[deficits(word)] = orders
        rows.append(row)
        for H, polynomial in row.items():
            total_states += 1
            if not n:
                continue
            M = H[-1]
            A = H[:-1]
            B = coefficient(rows[n - 1][A], n - 2)
            D = W = 0
            for v, c in Counter(H).items():
                if c < 2:
                    continue
                K = list(H)
                K.remove(v)
                K.remove(v)
                K = tuple(K)
                if not admissible(K):
                    continue
                r = n - M
                values = [coefficient(rows[n - 1][K + (u,)], n - 2)
                          for u in range(M, n)]
                D += (c - 1) * r
                W += (c - 1) * sum(values)
                assert sum(values) <= r * B, (H, v)
                if v < M:
                    bk = coefficient(rows[n - 2][K], n - 3)
                    P = eligible_pair_count(K)
                    a = n - 2 - M
                    assert 2 * (B - bk) >= (a + 1) * P + 4, (H, v)
                    expected = r * bk + (r * (r - 1) // 2 - 1) * P + r - 1
                    assert sum(values) == expected, (H, v)
                    assert r * B - sum(values) >= P + r + 1, (H, v)
                    total_lemmas += 1
            b1 = coefficient(polynomial, n - 1)
            b2 = coefficient(polynomial, n - 2)
            assert b1 == B + D
            assert W <= D * B
            assert b2 == coefficient(rows[n - 1][A], n - 3) + W
            if n >= 2:
                reduced_margin = (n - 2) * b1 * b1 - 2 * (n - 1) * b2
                full_margin = (n - 1) * b1 * b1 - 2 * n * b2
                assert reduced_margin >= 0, H
                assert (n - 1) * full_margin >= b1 * b1, H
                if n >= 3 and b1 > 0:
                    assert reduced_margin > 0, H
            orders = components[H]
            N = n - len(orders)
            if N:
                component_margin = (N - 1) * b1 * b1 - 2 * N * b2
                assert component_margin >= 0, H
                assert (component_margin == 0) == all(size <= 2 for size in orders), H
            else:
                assert b1 == b2 == 0
        print(f"n={n} terminal_states={len(row)} all_inequalities=PASS")
    print(f"PASS: {total_states} terminal states; {total_lemmas} strict insertion lemmas")


if __name__ == "__main__":
    main()
