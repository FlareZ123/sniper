#!/usr/bin/env python3
"""Exact Gaussian-rational counterexample to Brunat--Montes Conj. 14."""
from fractions import Fraction as Q
from math import gcd, lcm
from collections import deque

class Z:
    def __init__(self, re=0, im=0):
        self.re, self.im = Q(re), Q(im)
    def __add__(self, y):
        return Z(self.re+y.re, self.im+y.im)
    def __neg__(self):
        return Z(-self.re,-self.im)
    def __sub__(self,y):
        return self+-y
    def __mul__(self,y):
        return Z(self.re*y.re-self.im*y.im,self.re*y.im+self.im*y.re)
    def __truediv__(self,y):
        n=y.re*y.re+y.im*y.im
        if not n: raise ZeroDivisionError
        z=self*Z(y.re,-y.im)
        return Z(z.re/n,z.im/n)
    def __eq__(self,y):
        return (self.re,self.im)==(y.re,y.im)
    def __hash__(self):
        return hash((self.re,self.im))
    def triple(self):
        d=lcm(self.re.denominator,self.im.denominator)
        return int(self.re*d),int(self.im*d),d
    def __repr__(self):
        return str(self.triple())

ONE=Z(1)
ZERO=Z()
# f(x)=(a*x+1)/(c*x-a), with symmetric factor c*x*y-a*(x+y)-1.
MAPS=((Z(2),Z(-4,1)),(Z(1),Z(1)),(Z(2,-1),Z(-5,4)))

def image(j,x):
    a,c=MAPS[j]
    return (a*x+ONE)/(c*x-a)

def factor(j,x,y):
    a,c=MAPS[j]
    return c*x*y-a*(x+y)-ONE

def bfs(seed,expected):
    points=[seed]
    seen={seed:0}
    rows=[]
    for x in points:
        targets=[image(j,x) for j in range(3)]
        assert len(set(targets))==3 and x not in targets
        assert all(factor(j,x,y)==ZERO for j,y in enumerate(targets))
        assert all(image(j,y)==x for j,y in enumerate(targets))
        row=[]
        for y in targets:
            if y not in seen:
                seen[y]=len(points)
                points.append(y)
                assert len(points)<=expected
            row.append(seen[y])
        rows.append(row)
    assert len(points)==expected
    assert len(rows)==expected
    assert all(any(j<i for j in rows[i]) for i in range(1,expected))
    return points,rows

def main():
    assert all(-a*a-c!=ZERO for a,c in MAPS)
    assert len(set(MAPS))==3
    A,ar=bfs(Z(0),6)
    B,br=bfs(Z(Q(1,2)),24)
    assert set(A).isdisjoint(B)
    print('PASS: disjoint connected nonsingular components of orders',len(A),len(B))
    for label,pts,rows in [('A',A,ar),('B',B,br)]:
        print(label)
        for j,(p,row) in enumerate(zip(pts,rows)):
            print(j,p.triple(),tuple(row))

if __name__=='__main__':main()
