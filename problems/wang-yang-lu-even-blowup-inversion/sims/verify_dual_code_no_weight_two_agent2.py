#!/usr/bin/env python3
"""Verify the dual-code no-weight-two condition for a pair-sum matching."""
from __future__ import annotations
import random

def rank(vectors: list[int], width: int) -> int:
    a = [v & ((1 << width) - 1) for v in vectors]
    r = 0
    for bit in range(width):
        pivot = next((i for i in range(r, len(a)) if (a[i] >> bit) & 1), None)
        if pivot is None: continue
        a[r], a[pivot] = a[pivot], a[r]
        for i in range(len(a)):
            if i != r and ((a[i] >> bit) & 1): a[i] ^= a[r]
        r += 1
    return r

def in_span(target: int, columns: list[int]) -> bool:
    span = {0}
    for col in columns: span |= {x ^ col for x in tuple(span)}
    return target in span

def pair_edges(columns: list[int], n: int) -> list[tuple[int, int]]:
    span = {0}
    for col in columns:
        span |= {x ^ col for x in tuple(span)}
    return [(i, j) for i in range(n) for j in range(i + 1, n)
            if ((1 << i) | (1 << j)) in span]

def collapsed_classes(n: int, edges: list[tuple[int, int]]) -> list[tuple[int, ...]]:
    used: set[int] = set()
    classes = []
    for i, j in edges:
        if i in used or j in used: raise ValueError("pair-sum graph is not a matching")
        used.update((i, j)); classes.append((i, j))
    classes.extend((i,) for i in range(n) if i not in used)
    return classes

def no_weight_two_z_relations(columns: list[int], n: int,
                              edges: list[tuple[int, int]]) -> None:
    """Every nonzero combination of Z columns has collapsed weight != 2."""
    classes = collapsed_classes(n, edges)
    for a in range(1, 16):
        weight = 0
        for cls in classes:
            parity = 0
            for i in cls:
                zrow = sum(((col >> i) & 1) << bit for bit, col in enumerate(columns[:4]))
                parity ^= (zrow & a).bit_count() & 1
            weight += parity
        assert weight != 2, (n, edges, a, weight)

def inverse_columns(rng: random.Random) -> list[int]:
    while True:
        cols = [rng.getrandbits(8) for _ in range(8)]
        if rank(cols, 8) == 8: return cols

def quotient_rank_columns(n: int, m: int, rng: random.Random) -> list[int]:
    q, singleton_count = 8 - m, n - 2*m
    quotient_length = m + singleton_count
    if m == 7: codewords = [0b111]
    elif m == 6: codewords = [0b0000000111, 0b0001110000]
    elif m == 5:
        codewords = []
        for bit in range(3):
            word = 0
            for coord in range(7):
                if ((coord + 1) >> bit) & 1: word |= 1 << coord
            codewords.append(word)
    elif m == 8: codewords = []
    else: raise ValueError(m)
    assert len(codewords) == q
    def lift(word: int) -> int:
        out = 0
        for coord in range(quotient_length):
            if (word >> coord) & 1:
                if coord < m: out |= 1 << (2*coord)
                else: out |= 1 << (2*m + coord - m)
        return out
    basis = [(1 << (2*k)) | (1 << (2*k+1)) for k in range(m)]
    basis.extend(lift(word) for word in codewords)
    assert len(basis) == 8 and rank(basis, n) == 8
    change = inverse_columns(rng)
    out = []
    for j in range(8):
        col = 0
        for k in range(8):
            if (change[j] >> k) & 1: col ^= basis[k]
        out.append(col)
    return out

def selftest() -> None:
    rng = random.Random(20261216)
    constructed = random_matching = 0
    for n in (16, 17):
        for m in (5, 6, 7, 8):
            for _ in range(64):
                cols = quotient_rank_columns(n, m, rng)
                edges = pair_edges(cols, n)
                assert len(edges) == m, (n, m, len(edges))
                no_weight_two_z_relations(cols, n, edges)
                constructed += 1
        for _ in range(256):
            while True:
                cols = [rng.getrandbits(n) for _ in range(8)]
                if rank(cols, n) == 8: break
            edges = pair_edges(cols, n)
            try: collapsed_classes(n, edges)
            except ValueError: continue
            assert len(edges) <= 8
            no_weight_two_z_relations(cols, n, edges)
            random_matching += 1
    print(f"PASS: {constructed} constructed m=5..8 cases; {random_matching} random full-rank matching cases; all 15 nonzero Z-combinations avoid collapsed weight two")

if __name__ == "__main__":
    selftest()
