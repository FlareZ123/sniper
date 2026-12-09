#!/usr/bin/env python3
"""Exact certificate for cyclic six-coordinate parity code Laplacian positivity."""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter
from math import prod

# Each target is (a,b,c,d); evaluation weights act on ordinary orbit sums.
# Compact digit notation: 'a'=-1, 'b'=-2; other digits nonnegative.
DATA = [
 ('0 0 0 0', [('120','a00000'),('6','a00a00'),('12','a0a000'),('12','aa0000')]),
 ('0 0 1 0', [('96','a00000'),('30','a00a00'),('3','aa0a10'),('3','aa0aa0')]),
 ('0 1 0 0', [('48','a00000'),('48','a0a000'),('8','a0a0a0'),('3/2','aaaaa1'),('1/2','aaaaaa')]),
 ('1/2 0 0 0', [('96','a00000'),('30','aa0000'),('6','aaaa00')]),
 ('1/2 1/2 1 -1/2', [('18','a00000'),('24','a00a00'),('18','a0a000'),('18','aa0000'),('3','aa0a10'),('6','aaaa01')]),
 ('3/4 1/4 0 0', [('18','a00000'),('93/4','aa0000'),('15/2','aaa000'),('1/4','aaaa00'),('9/8','aaaaa1'),('3/8','aaaaaa'),('3/8','ba00a0'),('3/8','b0a00a'),('1/4','baa00a'),('1/4','ba00aa')]),
 ('1 1 1 -1/2', [('42/5','a00000'),('12/5','a00a00'),('24/5','a0a0a0'),('48/5','aa0a00'),('48/5','aa00a0'),('72/5','aaa000'),('3','aa0a10'),('6/5','aaa0a0'),('6/5','aaaa00'),('6','aaaa01')]),
 ('1 1 1 1', [('12','a00a00'),('8','a0a0a0'),('24','aaa000'),('12','aa0aa0'),('2','aaaaaa')]),
]
CUTS=[((-1,1,1,0),1),((1,1,-1,0),1),((2,-2,1,0),1),
      ((-1,0,0,1),0),((-1,0,0,-1),0),((0,-1,0,1),0),((0,-1,0,-1),0),
      ((0,0,-1,1),0),((0,0,-1,-2),0)]
C={0,27,45,54}

def solve(a,b):
    m=[[F(x) for x in row]+[F(y)] for row,y in zip(a,b)]
    n=len(m)
    for i in range(n):
        p=next((j for j in range(i,n) if m[j][i]),None)
        if p is None: return None
        m[i],m[p]=m[p],m[i]
        v=m[i][i];m[i]=[x/v for x in m[i]]
        for j in range(n):
            if i!=j:
                v=m[j][i];m[j]=[x-v*y for x,y in zip(m[j],m[i])]
    return tuple(row[-1] for row in m)

def compositions(n,d):
    if n==1:
        yield (d,);return
    for k in range(d+1):
        for e in compositions(n-1,d-k):yield (k,)+e

def basis(d):
    orbs=set()
    for e in compositions(6,d):
        if sum((a%2)<<i for i,a in enumerate(e)) in C:
            orbs.add(tuple(sorted({e[i:]+e[:i] for i in range(6)})))
    return sorted(orbs)

def lap(orb):
    ans=Counter()
    for e in orb:
        for i,k in enumerate(e):
            if k>=2:
                u=list(e);u[i]-=2;ans[tuple(u)]+=k*(k-1)
    return ans

def value(orb,y):return sum(prod(v**e for v,e in zip(y,u)) for u in orb)

def main():
    vertices=set()
    for ii in combinations(range(len(CUTS)),4):
        x=solve([CUTS[i][0] for i in ii],[CUTS[i][1] for i in ii])
        if x is not None and all(sum(v*w for v,w in zip(a,x))<=b for a,b in CUTS):vertices.add(x)
    assert vertices=={tuple(map(F,v.split())) for v,_ in DATA}
    b6,b4=basis(6),basis(4)
    assert len(b6)==13 and len(b4)==5
    assert [len(q) for q in b4]==[6,6,6,3,3]
    for v,atoms in DATA:
        q=(F(1),*map(F,v.split()))
        for orb in b6:
            target=sum(lap(orb)[r[0]]*len(r)*c for r,c in zip(b4,q))
            lhs=0
            for w,s in atoms:
                y=tuple({'a':-1,'b':-2}.get(ch,int(ch) if ch.isdigit() else 0) for ch in s)
                assert len(y)==6 and any(y) and F(w)>0
                lhs+=F(w)*value(orb,y)
            assert lhs==target,(v,orb,lhs,target)
    print('PASS: 8 exact vertices, 13 sextic orbit basis elements, 104 positive quadrature identities,',sum(len(a) for _,a in DATA),'atoms')

if __name__=='__main__':main()
