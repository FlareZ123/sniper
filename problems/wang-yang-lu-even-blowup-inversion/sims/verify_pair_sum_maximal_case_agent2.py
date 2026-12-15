#!/usr/bin/env python3
"""Independent regression for the rank-eight pair-sum matching extremal case."""
from __future__ import annotations
import random


def rank(vectors: list[int], width: int) -> int:
    a = [v & ((1 << width) - 1) for v in vectors]
    r = 0
    for bit in range(width):
        pivot = next((i for i in range(r, len(a)) if (a[i] >> bit) & 1), None)
        if pivot is None:
            continue
        a[r], a[pivot] = a[pivot], a[r]
        for i in range(len(a)):
            if i != r and ((a[i] >> bit) & 1):
                a[i] ^= a[r]
        r += 1
    return r


def in_span(target: int, columns: list[int]) -> bool:
    span = {0}
    for col in columns:
        span |= {x ^ col for x in tuple(span)}
    return target in span


def pair_edges(columns: list[int], n: int) -> list[tuple[int, int]]:
    return [(i, j) for i in range(n) for j in range(i + 1, n)
            if in_span((1 << i) | (1 << j), columns)]


def is_matching(edges: list[tuple[int, int]]) -> bool:
    used: set[int] = set()
    for i, j in edges:
        if i in used or j in used:
            return False
        used.update((i, j))
    return True


def inverse_columns(rng: random.Random) -> list[int]:
    while True:
        cols = [rng.getrandbits(8) for _ in range(8)]
        if rank(cols, 8) == 8:
            return cols


def extremal_columns(n: int, rng: random.Random) -> list[int]:
    # The eight pair-sums form a basis of the desired column space.
    a_cols = inverse_columns(rng)
    out = []
    for j in range(8):
        v = 0
        for k, a in enumerate(a_cols):
            if (a >> j) & 1:
                v ^= (1 << (2*k)) | (1 << (2*k+1))
        out.append(v)
    assert rank(out, n) == 8
    return out


def rows(columns: list[int], n: int) -> list[int]:
    return [sum(((col >> i) & 1) << j for j, col in enumerate(columns))
            for i in range(n)]


def seven_edge_columns(n: int, rng: random.Random) -> list[int]:
    # Seven pair-sums plus a vector with odd parity on three pair blocks.
    basis = [(1 << (2*k)) | (1 << (2*k+1)) for k in range(7)]
    basis.append((1 << 0) | (1 << 2) | (1 << 4))
    change = inverse_columns(rng)
    out = []
    for j in range(8):
        col = 0
        for k in range(8):
            if (change[j] >> k) & 1:
                col ^= basis[k]
        out.append(col)
    assert rank(out, n) == 8
    return out


def seven_row_condition(columns: list[int], n: int, edges: list[tuple[int, int]]) -> None:
    rr = rows(columns, n)
    ztypes = [r & 0xF for r in rr]
    differences = {ztypes[i] ^ ztypes[j] for i, j in edges}
    assert len(differences - {0}) <= 1, (n, edges, differences)


def check(columns: list[int], n: int) -> tuple[int, bool]:
    assert len(columns) == 8 and rank(columns, n) == 8
    edges = pair_edges(columns, n)
    matching = is_matching(edges)
    if matching:
        assert len(edges) <= 8
        if len(edges) == 7:
            seven_row_condition(columns, n, edges)
        if len(edges) == 8:
            rr = rows(columns, n)
            paired: set[int] = set()
            for i, j in edges:
                assert rr[i] == rr[j], (n, edges, i, j)
                paired.update((i, j))
            if n == 16:
                assert len(paired) == 16
            elif n == 17:
                singleton = next(i for i in range(n) if i not in paired)
                assert rr[singleton] == 0
            else:
                raise AssertionError("only n=16,17 are tested")
    return len(edges), matching


def main() -> None:
    rng = random.Random(20261215)
    for n in (16, 17):
        for _ in range(64):
            e = extremal_columns(n, rng)
            m, ok = check(e, n)
            assert ok and m == 8
        for _ in range(64):
            e = seven_edge_columns(n, rng)
            m, ok = check(e, n)
            assert ok and m == 7
        for _ in range(64):
            cols = []
            while rank(cols, n) != 8:
                cols = [rng.getrandbits(n) for _ in range(8)]
            m, ok = check(cols, n)
            if ok:
                assert m <= 8
    print("PASS: 128 constructed 8-edge cases, 128 constructed 7-edge cases, and 128 random full-rank matrices (n=16,17)")


if __name__ == "__main__":
    main()
