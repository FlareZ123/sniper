#!/usr/bin/env python3
"""Independent exact graph replay of A45 and improved cyclic schedules.

No numerical optimization or prior checker dependency.  Each actual step tests
all six K4 edges and deletes exactly the specified disjoint matching.  The
symbolic schedules are proved for all n in the companion manuscript.
"""
from itertools import combinations
from math import gcd
import argparse


def norm(n, a):
    a %= n
    return min(a, n-a)


def edge(n, a, b):
    a, b = a % n, b % n
    assert a != b
    return tuple(sorted((a, b)))


class Peeler:
    def __init__(self, n, actual):
        self.n = n
        self.m = (n-1)//2
        self.live = set(range(1, self.m+1))
        self.antipodal = n//2 if n % 2 == 0 else 0
        self.extra = 0
        self.g = set(combinations(range(n), 2)) if actual else None
        self.steps = 0

    def cut(self, a, b, c, d):
        # Delete ab and cd from a currently complete induced set of four.
        v = tuple(x % self.n for x in (a, b, c, d))
        assert len(set(v)) == 4
        assert all(edge(self.n, x, y) in self.g for x,y in combinations(v,2))
        self.g.remove(edge(self.n,a,b))
        self.g.remove(edge(self.n,c,d))
        self.steps += 1

    def pair(self, a, b):
        n = self.n
        c, d = norm(n,a+b), norm(n,a-b)
        assert len({a,b,c,d}) == 4 and {a,b,c,d} <= self.live
        if self.g is not None:
            for x in range(n):
                self.cut(x,x+a+b,x+a,x+b)
        self.live.difference_update((c,d))

    def ap(self, d):
        n = self.n
        assert {d,2*d,3*d} <= self.live and d>0
        g = gcd(n,d)
        length = n//g
        if self.g is not None:
            # Starting-index orbits under x -> x+d, all pairwise disjoint.
            for i in range(g):
                for j in range(0,length-1,2):
                    x = i+j*d
                    self.cut(x,x+2*d,x+d,x+3*d)
        self.extra += g*(length%2)
        self.live.remove(2*d)

    def remove_antipodal(self,d=1):
        n = self.n
        r = n//2
        assert n%2==0 and self.antipodal==r
        assert {norm(n,d),norm(n,r-d)}<=self.live
        g=gcd(r,d)
        length=r//g
        if self.g is not None:
            for i in range(g):
                for j in range(0,length-1,2):
                    x=(i+j*d)%r
                    self.cut(x,x+r,x+d,x+d+r)
        self.extra += g*(length%2)
        self.antipodal=0

    def antipodal_side(self,a):
        n = self.n
        r=n//2
        b=r-a
        assert n%2==0 and self.antipodal==r
        assert a!=b and {a,b}<=self.live
        if self.g is not None:
            for x in range(r):
                self.cut(x,x+a+r,x+a,x+r)
        self.live.remove(b)

    def check(self):
        remaining=len(self.live)*self.n+self.antipodal+self.extra
        if self.g is not None:
            assert len(self.g)==remaining
            assert self.n*(self.n-1)//2-2*self.steps==remaining
            for a in self.live:
                assert all(edge(self.n,x,x+a) in self.g for x in range(self.n))
            if self.antipodal:
                assert all(edge(self.n,x,x+self.antipodal) in self.g for x in range(self.antipodal))
        return remaining


def reduce_hole(P):
    m=P.m
    P.pair(m-2,2)
    L=m-1
    assert P.live==set(range(1,L+1))-{L-3}
    while L>=12:
        P.pair(L-1,1)
        P.pair(L-4,3)
        L-=4
        assert P.live==set(range(1,L+1))-{L-3}
    return L


def original(n,actual):
    P=Peeler(n,actual)
    m=P.m
    if m>=9:
        L=reduce_hole(P)
        schedules={8:[(1,3),(1,7)],9:[(1,8),(3,5),(1,4)],
                   10:[(1,5),(1,9),(2,3)],11:[(1,10),(2,5),(4,6),(1,5)]}
        for a,b in schedules[L]:P.pair(a,b)
    elif m in (4,5):P.pair(1,3)
    elif m==6:P.pair(1,5);P.pair(2,3)
    elif m==7:P.pair(1,3);P.pair(1,6)
    elif m==8:
        for a,b in ([(1,4),(6,7),(8,2)] if n==17 else [(1,4),(6,8),(1,7)]):P.pair(a,b)
    d=P.check()
    if n>=5:assert d<=n*(2 if m%2==0 else 3)+P.antipodal
    assert 2*d<=7*n
    return d


def improved(n,actual):
    P=Peeler(n,actual)
    m=P.m
    if n==16:
        # Exceptional small order; use antipodal sides first, then remove
        # the antipodal matching on the four length-two starting orbits.
        for a in (1,2,3):P.antipodal_side(a)
        P.remove_antipodal(4)
        P.pair(1,3)
    else:
        if n%2==0 and n>=4:P.remove_antipodal()
        if m>=9:
            L=reduce_hole(P)
            if L==8:P.ap(1);P.pair(1,7);P.pair(3,4)
            elif L==9:P.pair(1,8);P.pair(3,5);P.pair(1,4)
            elif L==10:P.pair(4,5);P.ap(2);P.pair(2,8);P.pair(3,5)
            elif L==11:
                for a,b in ((1,10),(2,5),(4,6),(1,5)):P.pair(a,b)
            else:raise AssertionError(L)
        elif m==3:P.ap(1)
        elif m==4:P.pair(1,3)
        elif m==5:P.ap(1);P.pair(1,4)
        elif m==6:P.pair(1,5);P.pair(2,3)
        elif m==7:
            assert n==15
            P.ap(1);P.pair(4,5);P.pair(3,7)
        elif m==8:
            for a,b in ([(1,4),(6,7),(8,2)] if n==17 else [(1,4),(6,8),(1,7)]):P.pair(a,b)
    d=P.check()
    assert d<=2*n+1
    if n>=5:assert d==2*n+(n*(n-1)//2)%2
    return d


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--actual',type=int,default=150)
    ap.add_argument('--symbolic',type=int,default=2000)
    args=ap.parse_args()
    for n in range(1,args.symbolic+1):
        a=original(n,n<=args.actual)
        b=improved(n,n<=args.actual)
        assert b<=a or n<7 # new bounds need not optimize tiny orders
    print(f'PASS both schedules: actual K4 traces n=1..{min(args.actual,args.symbolic)}, symbolic n=1..{args.symbolic}')
