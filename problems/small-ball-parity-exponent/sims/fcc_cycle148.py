#!/usr/bin/env python3
"""Exact finite checks for the FCC exclusion; no floating point."""
from itertools import product, combinations
from fractions import Fraction as F

ROOTS=[tuple(1 if k==i else s if k==j else 0 for k in range(3))
       for i,j in combinations(range(3),2) for s in (-1,1)]
EDGES={'A':{0,1},'B':{0,2},'C':{1,2}}

def parity_masks():
    critical=[]
    for mask in range(64):
        if mask.bit_count()%2: continue
        x=tuple(sum(v[k] for j,v in enumerate(ROOTS) if mask>>j&1) for k in range(3))
        if all(z%2==0 for z in x) and sum(x)%4==2:
            critical.append(mask)
    assert critical==[3,12,48,63]
    print("PASS: FCC critical even parity masks",critical)

def check_decomp(copies,decomps):
    seen_anchor=set()
    normal_words=set()
    all_words=set()
    for anchor,words in decomps:
        seen_anchor.add(anchor)
        normal=next(iter(set(range(3))-EDGES[anchor[0]]))
        used=[anchor]
        for x,y,i in words:
            assert i in EDGES[x[0]]&EDGES[y[0]]
            used += [x,y]
            word=(tuple(sorted([x,y])),i)
            all_words.add(word)
            if i==normal: normal_words.add(word)
        assert sorted(used)==sorted(copies)
    assert seen_anchor==set(copies)
    assert all_words<=normal_words
    return len(decomps),len(all_words)

def decompositions():
    d3=[('A',[('B','C',2)]),
        ('B',[('A','C',1)]),
        ('C',[('A','B',0)])]
    d5=[('A',[('B1','C1',2),('B2','C2',2)]),
        ('B1',[('A','C1',1),('B2','C2',2)]),
        ('B2',[('A','C2',1),('B1','C1',2)]),
        ('C1',[('A','B1',0),('B2','C2',2)]),
        ('C2',[('A','B2',0),('B1','C1',2)])]
    assert check_decomp(['A','B','C'],d3)==(3,3)
    assert check_decomp(['A','B1','B2','C1','C2'],d5)==(5,6)
    print("PASS: all eight anchor decompositions and nine word types")

def covering_radius():
    # In the integer-coordinate D3 lattice, use a nearest-integer cube
    # about either an even or an odd center. Exact nearest-site formula.
    # Grid check supports the general analytic proof.
    points=0
    for parity in (0,1):
        for t in product([F(j,16) for j in range(-8,9)],repeat=3):
            M=max(map(abs,t))
            d=sum(x*x for x in t)
            if parity: d+=1-2*M
            assert d<=1
            assert (d==1)==(parity==1 and M==0)
            points+=1
    print(f"PASS: {points} exact nearest-site grid cases, unique deepest class")

def fcc_basis():
    # Standard shortest primitive FCC basis has Gram matrix
    # diagonal one and off-diagonal one-half.
    cols=((1,1,0),(1,0,1),(0,1,1))
    G=tuple(tuple(F(sum(x*y for x,y in zip(a,b)),2) for b in cols) for a in cols)
    assert all(G[i][j]==(1 if i==j else F(1,2)) for i,j in product(range(3),repeat=2))
    print("PASS: FCC primitive basis Gram matrix")

if __name__=="__main__":
    parity_masks()
    decompositions()
    covering_radius()
    fcc_basis()
