#!/usr/bin/env python3
"""Illustrative exact F9 moment obstruction for embedded F3^3."""
from itertools import product
ADD=[[((a%3+b%3)%3)+3*((a//3+b//3)%3) for b in range(9)] for a in range(9)]
MUL=[[((a%3*(b%3)-a//3*(b//3))%3)+3*((a%3*(b//3)+a//3*(b%3))%3) for b in range(9)] for a in range(9)]
def add(a,b):return tuple(ADD[x][y] for x,y in zip(a,b))
def mul(t,a):return tuple(MUL[t][x] for x in a)
def moment(points):
    z=0
    for v in points:
        a,b,c=[MUL[x][x] for x in v]
        z=ADD[z][MUL[MUL[a][b]][c]]
    return z
def all_lines():
    for i in range(3):
        for suffix in product(range(9),repeat=2-i):
            v=(0,)*i+(1,)+suffix
            for u in product(range(9),repeat=2):
                a=u[:i]+(0,)+u[i:]
                yield {add(a,mul(t,v)) for t in range(9)}
if __name__=='__main__':
    n=0
    for L in all_lines():
        assert len(L)==9 and moment(L)==0
        n+=1
    assert n==7371
    H=set(product(range(3),repeat=3))
    assert moment(H)==2
    print('PASS:',n,'affine lines, zero moment; 27-point F3^3 moment = -1.')
