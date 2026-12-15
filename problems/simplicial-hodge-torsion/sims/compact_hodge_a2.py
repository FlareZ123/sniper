#!/usr/bin/env python3
"""Exact compact 12-relator construction; independent integral relation check."""
import review_hodge_a2 as base

T,R,S,X=base.T,base.R,base.S,base.X
inv,comm,power=base.inv,base.comm,base.power
W=[T*8,R*2,S*2,X*2,comm(R,S),comm(R,X),comm(S,X),
   R+T+inv(R)+T, S+T+inv(S)+power(T,-3),
   comm(X,T+X+inv(T)),comm(X,T*2+X+inv(T*2)),(X+T*2)*4]
base.WORDS=W
base.GEN=((1,1),(7,0),(3,0),(1,0))
assert len(W)==12 and sum(map(len,W))==68
m=3*sum(map(len,W)); f=(9+m+len(W),12+4*m,3*m)
assert f==(225,828,612)
print('compact base f-vector',f,'cover',tuple(8*a for a in f))
for a in (False,True):
    rows,cols=base.relation_matrix(a)
    assert len(rows)==96 and len(cols)==25
    B,n,first=base.strip_units(rows)
    assert n==5+int(a) and all(v%2==0 for row in B for v in row)
    C,m,second=base.strip_units([[v//2 for v in row] for row in B])
    assert m==0 and len(first)==25-n and len(second)==n
    print(('K' if a else 'H'),'compact Smith',len(first),'units',n,'twos')
print('compact 12-relator pair PASS')
