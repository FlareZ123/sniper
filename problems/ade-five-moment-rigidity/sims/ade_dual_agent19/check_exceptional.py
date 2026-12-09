#!/usr/bin/env python3
"""Exclude reduced A1/E-only signed residues through combined rank 298."""
from generate import col, inverse, apply

L=4172636160
I=inverse([col('D',r) for r in range(1,8)])
V=[tuple(int(L*x)%L for x in apply(I,col(t,r))) for t,r in [('A',1),('E',6),('E',7),('E',8)]]
assert all((L*x).denominator==1 for t,r in [('A',1),('E',6),('E',7),('E',8)] for x in apply(I,col(t,r)))
count=0
for a in (-1,0,1):
    for x in range(-49,50):
        for y in range(-42,43):
            rem=298-abs(a)-6*abs(x)-7*abs(y)
            if rem<0: continue
            for z in range(-(rem//8),rem//8+1):
                if not any((a,x,y,z)): continue
                count+=1
                assert any((a*V[0][j]+x*V[1][j]+y*V[2][j]+z*V[3][j])%L for j in range(7)), (a,x,y,z)
assert count==314774
print('PASS: 314774 nonzero signed A1/E6/E7/E8 tuples, combined rank <= 298, zero residue solutions')
