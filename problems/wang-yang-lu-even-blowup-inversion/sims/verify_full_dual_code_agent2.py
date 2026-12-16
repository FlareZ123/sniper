#!/usr/bin/env python3
"""Independent regression for the full eight-column collapsed dual code."""
from __future__ import annotations
import random
import matching_support_agent2_fullcode as patcher
import verify_dual_code_no_weight_two_agent2 as base

def class_row_types(columns: list[int], n: int, edges: list[tuple[int,int]]) -> list[int]:
    out=[]
    for cls in base.collapsed_classes(n, edges):
        value=0
        for bit,col in enumerate(columns):
            parity=sum((col >> i) & 1 for i in cls) & 1
            value |= parity << bit
        out.append(value)
    return out

def counter_accepts(bits: list[int]) -> bool:
    ge1=ge2=ge3=False
    for bit in bits:
        ge3 = ge3 or (bool(bit) and ge2)
        ge2 = ge2 or (bool(bit) and ge1)
        ge1 = ge1 or bool(bit)
    return not ge2 or ge3

def verify_matrix(columns: list[int], n: int) -> None:
    edges=base.pair_edges(columns,n)
    classes=base.collapsed_classes(n,edges)
    rows=class_row_types(columns,n,edges)
    assert len(classes)==n-len(edges)
    assert base.rank(rows,8)==8-len(edges), (n,len(edges),rows)
    for a in range(1,256):
        weight=sum((row & a).bit_count()%2 for row in rows)
        assert weight != 2, (n,edges,a,rows,weight)

def selftest() -> None:
    base.selftest()
    for n in range(0,11):
        for mask in range(1<<n):
            bits=[(mask>>i)&1 for i in range(n)]
            assert counter_accepts(bits)==(sum(bits)!=2),(n,mask,bits)
    rng=random.Random(20261216)
    cases=0
    for n in (16,17):
        for m in (5,6,7,8):
            for _ in range(32):
                columns=base.quotient_rank_columns(n,m,rng)
                verify_matrix(columns,n)
                verify_matrix(base.canonical_section(columns,n),n)
                cases+=2
    assert "for (int a=1; a<256; ++a)" in patcher.FULL_CODE_CUT
    assert "auto add_or_and" in patcher.FULL_CODE_CUT
    assert "if (x == -1 && y == -1) return 0;" in patcher.FULL_CODE_CUT
    for x in (0,1):
        for y in (0,1):
            sx = -1 if x else 0
            sy = -1 if y else 0
            xor = 0 if sx == sy else -1
            assert (xor == -1) == bool(x ^ y)
    assert "if (ge2) s.clause({-ge2, ge3});" in patcher.FULL_CODE_CUT
    print(f"PASS: {cases} full 8-bit row-space matrices; all 255 forms avoid weight two; cardinality counter exhaustive through 10 inputs")

if __name__=="__main__":
    selftest()
