#!/usr/bin/env python3
"""Independent direct RREF determinant verification for the width-nine AU witness."""
from itertools import combinations, product
M=9
MOD=529
COLS=((1,0,0),(0,1,0),(0,0,1),(27,79,28),(450,35,37),(493,91,321),(4,372,142))

def poly_mod(a,b):
    while a and a.bit_length()>=b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a

def mul(a,b):
    c=0
    for i in range(b.bit_length()):
        if b>>i&1: c ^= a<<i
    return poly_mod(c,MOD)

def det(a,b,c):
    return (mul(a[0],mul(b[1],c[2])) ^ mul(a[0],mul(b[2],c[1])) ^
            mul(a[1],mul(b[0],c[2])) ^ mul(a[1],mul(b[2],c[0])) ^
            mul(a[2],mul(b[0],c[1])) ^ mul(a[2],mul(b[1],c[0])))

def evalv(v):
    out=[0,0,0]
    for i,col in enumerate(COLS):
        if v>>i&1:
            for j in range(3): out[j]^=col[j]
    return tuple(out)

def rref(n,k):
    # Least nonzero bit is pivot, free columns to its right except other pivots.
    for piv in combinations(range(n),k):
        free=[(i,j) for i in range(k) for j in range(piv[i]+1,n) if j not in piv]
        for bits in range(1<<len(free)):
            rows=[1<<p for p in piv]
            for t,(i,j) in enumerate(free):
                if bits>>t&1: rows[i]^=1<<j
            yield tuple(rows)

def run():
    assert MOD.bit_length()==10
    for d in range(1,M//2+1):
        for p in range(1<<d,1<<(d+1)):
            assert poly_mod(MOD,p)!=0,('reducible',p)
    G=[evalv(v) for v in range(128)]
    assert len(set(G))==128
    n=0;bad=[];hist=[0]*512
    for W in rref(7,3):
        d=det(*(G[v] for v in W));hist[d]+=1;n+=1
        if d==0: bad.append(W)
    assert n==11811 and len(bad)==1
    # Verify all 2-spaces independently (three 2x2 minors).
    count2=0
    for W in rref(7,2):
        a,b=(G[v] for v in W)
        assert any(mul(a[i],b[j])^mul(a[j],b[i]) for i,j in combinations(range(3),2))
        count2+=1
    assert count2==2667
    assert all(G[v]!=(0,0,0) for v in range(1,128))
    print('PASS modulus',MOD,'columns',COLS,'rref 3-spaces',n,'exceptional',bad,'rank-two spaces',count2)
    print('exceptional columns', [G[v] for v in bad[0]])
if __name__=='__main__':run()
