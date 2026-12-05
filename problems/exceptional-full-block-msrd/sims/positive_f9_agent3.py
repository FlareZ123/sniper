#!/usr/bin/env python3
"""Independent exact F9 verification, using projective F3 lines and row rank.
No external packages. This is diagnostic only; the symbolic proof is unbounded.
"""
from itertools import product, combinations

# Field element a+bt encoded as (a,b), with t^2=-1.
F = tuple(product(range(3), repeat=2))
O, I, T = (0,0), (1,0), (0,1)
def add(a,b): return ((a[0]+b[0])%3,(a[1]+b[1])%3)
def neg(a): return ((-a[0])%3,(-a[1])%3)
def sub(a,b): return add(a,neg(b))
def mul(a,b): return ((a[0]*b[0]-a[1]*b[1])%3,(a[0]*b[1]+a[1]*b[0])%3)
def powf(a,n):
    z=I
    for _ in range(n): z=mul(z,a)
    return z
def rank(rows):
    rows=[list(r) for r in rows]
    r=0
    for j in range(3):
        pivot=next((i for i in range(r,len(rows)) if rows[i][j]!=O),None)
        if pivot is None: continue
        rows[r],rows[pivot]=rows[pivot],rows[r]
        v=powf(rows[r][j],7)
        rows[r]=[mul(v,x) for x in rows[r]]
        for i in range(r+1,len(rows)):
            v=rows[i][j]
            rows[i]=[sub(x,mul(v,y)) for x,y in zip(rows[i],rows[r])]
        r+=1
    return r
a=add(I,T)
assert powf(a,4)==neg(I)
P=[x for x in F if x!=O and x<neg(x)]
assert len(P)==4
B=[[(O,x,mul(a,powf(x,3))) for x in P],
   [(powf(x,3),O,x) for x in P],
   [(x,powf(x,3),O) for x in P]]
# Distinct F3-projective representatives are independent over F3.
assert all(rank(pair)==2 for block in B for pair in combinations(block,2))
n111=n21=0
for triple in product(*B):
    assert rank(triple)==3,triple
    n111+=1
for i,j in product(range(3),repeat=2):
    if i==j: continue
    for pair in combinations(B[i],2):
        for p in B[j]:
            assert rank((*pair,p))==3,(i,j,pair,p)
            n21+=1
assert (n111,n21)==(64,144)
print(f'PASS F9: {n111} (1,1,1) and {n21} (2,1,0) projective selections; 18 same-block pairs rank two')
