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


def quotient_rank_columns(n: int, m: int, rng: random.Random) -> list[int]:
    q = 8 - m
    singleton_count = n - 2*m
    quotient_length = m + singleton_count
    if m == 7:
        codewords = [0b111]
    elif m == 6:
        codewords = [0b0000000111, 0b0001110000]
    elif m == 5:
        codewords = []
        for bit in range(3):
            word = 0
            for coord in range(7):
                if ((coord + 1) >> bit) & 1:
                    word |= 1 << coord
            codewords.append(word)
    else:
        raise ValueError(m)
    assert len(codewords) == q
    def lift(word: int) -> int:
        out = 0
        for coord in range(quotient_length):
            if (word >> coord) & 1:
                if coord < m:
                    out |= 1 << (2*coord)
                else:
                    out |= 1 << (2*m + coord - m)
        return out
    basis = [(1 << (2*k)) | (1 << (2*k+1)) for k in range(m)]
    basis.extend(lift(word) for word in codewords)
    assert len(basis) == 8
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


def rank4(values: list[int]) -> int:
    pivot = [0, 0, 0, 0]
    result = 0
    for value in values:
        x = value
        for bit in range(3, -1, -1):
            if (x >> bit) & 1:
                if pivot[bit]:
                    x ^= pivot[bit]
                else:
                    pivot[bit] = x
                    result += 1
                    break
    return result


def check(columns: list[int], n: int) -> tuple[int, bool]:
    assert len(columns) == 8 and rank(columns, n) == 8
    edges = pair_edges(columns, n)
    matching = is_matching(edges)
    if matching:
        assert len(edges) <= 8
        if len(edges) >= 5:
            rr = rows(columns, n)
            differences = [(rr[i] & 0xF) ^ (rr[j] & 0xF) for i, j in edges]
            assert rank4(differences) <= 8 - len(edges), (n, len(edges), differences)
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
        for target in (5, 6, 7):
            reps = 64 if target == 7 else 32
            for _ in range(reps):
                e = quotient_rank_columns(n, target, rng)
                m, ok = check(e, n)
                assert ok and m == target
        for _ in range(64):
            cols = []
            while rank(cols, n) != 8:
                cols = [rng.getrandbits(n) for _ in range(8)]
            m, ok = check(cols, n)
            if ok:
                assert m <= 8
    print("PASS: 128 constructed 8-edge cases, 256 constructed 5-7-edge cases, and 128 random full-rank matrices (n=16,17)")


if __name__ == "__main__":
    main()
