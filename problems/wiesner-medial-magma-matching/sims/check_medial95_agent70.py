#!/usr/bin/env python3
"""Exact 95-element commutative medial magma. Standard library only.
Output labels in the table are relative to the 31 image elements.
"""
from collections import Counter
from itertools import product, combinations
from hashlib import sha256

A = list(product(range(4), repeat=3))
MUL = ((0,0,0,0),(0,1,2,3),(0,2,3,1),(0,3,1,2))
INV = (0,1,3,2)
def dot(a,b):
    return MUL[a[0]][b[0]] ^ MUL[a[1]][b[1]] ^ MUL[a[2]][b[2]]
def normal(a):
    t = next(x for x in a if x)
    return tuple(MUL[x][INV[t]] for x in a)
P = sorted({normal(a) for a in A[1:]})
D = [a for a in P if max(a) <= 1]
F = [1,0,3,3,3,2,4,1,1,6,5,5,5,0,4,2,6,0,4,6,2]
PERM = [19,13,27,22,8,0,16,14,6,29,30,17,2,9,21,20,11,15,10,1,28,4,12,3,24,7,26,25,18,23,5]
CENTERS = [19,20,15,26,0,9,20,22,13,11,1,27,10,2,16,29,1,15,11,29,22,27,23,3,24,14,18,9,30,18,13,5,0,30,26,8,25,6,7,1,16,21,12,17,19,0,28,10,8,23,5,24,28,12,6,17,14,2,21,4,3,4,25,7]
PATCHES = [(0,92,12),(4,58,8),(5,19,22),(5,67,24),(6,11,7),(7,18,13),(7,38,29),(7,64,3),(7,93,9),(11,31,0),(11,52,16),(11,84,23),(11,87,11),(14,70,30),(15,66,22),(24,34,27),(24,75,9),(24,85,14),(25,29,18),(27,70,11),(27,85,10),(29,81,12),(30,54,25),(32,47,2),(37,40,1),(47,79,24),(56,70,13),(61,81,4)]
STAR = PERM[0]
Q = [(1,x,y) for x in range(5) for y in range(5)] + [(0,1,y) for y in range(5)] + [(0,0,1)]
def incident(a,b):
    return sum(x*y for x,y in zip(Q[a],Q[b]))%5 == 0

def construct():
    assert len(A)==64 and len(P)==21 and len(D)==7 and len(Q)==31
    assert sorted(PERM)==list(range(31))
    assert len(CENTERS)==64 and all(0<=c<31 for c in CENTERS)
    assert all(dot(p,D[f])==0 for p,f in zip(P,F))
    assert Counter(F)==dict.fromkeys(range(7),3)
    table = [[STAR]*95 for _ in range(95)]
    for i,j in product(range(64), repeat=2):
        if i!=j:
            f = F[P.index(normal(tuple(x^y for x,y in zip(A[i],A[j]))))]
            table[i][j] = PERM[1+4*f+dot(A[i],D[f])]
    for a,b in product(range(64),range(31)):
        lines = [i for i in range(31) if incident(i,CENTERS[a]) and incident(i,b)]
        assert len(lines)==(6 if CENTERS[a]==b else 1)
        table[a][64+b]=table[64+b][a]=min(lines)
    for a,b,z in PATCHES:
        assert 0<=a<64 and a<=b<95 and 0<=z<31
        table[a][b]=table[b][a]=z
    return table

def verify(table):
    assert len(table)==95 and all(len(row)==95 for row in table)
    assert set(x for row in table for x in row)==set(range(31))
    assert all(table[i][j]==table[j][i] for i,j in product(range(95),repeat=2))
    assert all(table[i][j]==STAR for i,j in product(range(64,95),repeat=2))
    # Full operation is mu(i,j)=64+table[i][j]. The image-square collapse
    # proves the medial law for all 95^4 quadruples.
    raw = [Counter(row) for row in table]
    best = [(-1,None) for _ in range(3)]
    for a,b in combinations(range(95),2):
        ca = Counter(table[a][:b]+table[a][b+1:])
        cb = Counter(table[b][:a]+table[b][a+1:])
        r = sum((ca&cb).values())
        assert r==sum((raw[a]&raw[b]).values())-1
        typ = int(a>=64)+int(b>=64)
        if r>best[typ][0]: best[typ]=(r,(a,b))
        assert r < (95-1)//2, (a,b,r)
    assert [r for r,_ in best]==[46,46,44]
    digest = sha256(bytes(z for row in table for z in row)).hexdigest()
    assert digest == "e42f872d6fbb8edc650133f57a3da4e7769a87038c6a952bba7ebdb490b559f8"
    print('PASS 95-element table, 4465 distinct row pairs; maxima',best)
    print('row-major relative-label SHA256',digest)
    return digest

if __name__=='__main__':
    verify(construct())
