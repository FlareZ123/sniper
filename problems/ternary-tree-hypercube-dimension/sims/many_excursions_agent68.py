#!/usr/bin/env python3
"""Exact scalar margins and reverse inclusion bounds for A68 multi-turn theorem.
No external dependencies. All arithmetic is rational; decimal output is display only.
"""
from fractions import Fraction as F
from itertools import combinations
from math import comb
import random


class I:
    def __init__(self, lo, hi=None):
        self.lo = F(lo)
        self.hi = F(lo if hi is None else hi)
        assert self.lo <= self.hi
    @staticmethod
    def lift(x):
        return x if isinstance(x, I) else I(x)
    def __add__(self, y):
        y = I.lift(y)
        return I(self.lo+y.lo, self.hi+y.hi)
    __radd__ = __add__
    def __neg__(self):
        return I(-self.hi, -self.lo)
    def __sub__(self, y):
        return self + (-I.lift(y))
    def __rsub__(self, y):
        return I.lift(y) + (-self)
    def __mul__(self, y):
        y = I.lift(y)
        a = [x*z for x in (self.lo,self.hi) for z in (y.lo,y.hi)]
        return I(min(a), max(a))
    __rmul__ = __mul__
    def __truediv__(self, y):
        y = I.lift(y)
        assert y.lo*y.hi > 0
        return self * I(1/y.hi, 1/y.lo)
    def __rtruediv__(self, y):
        return I.lift(y) / self
    def __repr__(self):
        return '[%.12g, %.12g]' % (float(self.lo),float(self.hi))


def unit_log(x):
    assert 1 <= x <= 2
    z = (x-1)/(x+1)
    partial = 2*sum(z**(2*k+1)/F(2*k+1) for k in range(32))
    tail = 2*z**65/(65*(1-z*z))
    return I(partial,partial+tail)


LN2 = unit_log(F(2))


def scalar_log(x):
    x = F(x)
    assert x>0
    k = 0
    while x < 1:
        x *= 2
        k -= 1
    while x > 2:
        x /= 2
        k += 1
    return unit_log(x)+k*LN2


def log(x):
    x = I.lift(x)
    return I(scalar_log(x.lo).lo,scalar_log(x.hi).hi)


def h(x):
    x = I.lift(x)
    return -x*log(x)-(1-x)*log(1-x)


def scalar_margins():
    L = log(3)
    v = (LN2/L-F(1,2))/2
    p = I(F(7,25))
    q = p-v
    z = v/(1-q)
    W = F(1,2)-q
    gamma = z+(1-z)*2*q
    beta = q*(1-p)/(p*(1-q))
    values = [
        ('v/p', v/p, '<', F(1,4)),
        ('peak-valley entropy', h(q)-(p+v)*L, '>', F(13,100)),
        ('E0+vL',2*v*L-p*h(v/p),'<',-F(8,1000)),
        ('Ev+vL',3*v*L-(1-q)*h(v/(1-q)),'<',-F(9,1000)),
        ('EW+vL',(2*v+W)*L-(1-q)*h(W/(1-q)),'<',-F(5,100)),
        ('F(1/2)',(F(1,2)+2*v)*L-LN2+h(q)-p*h(q/p)+q*log(gamma/3),'<',-F(26,1000)),
        ('beta',beta,'<',F(72,100)),
        ('far-terminal gap',h(F(49,100))-(F(49,100)+2*v)*L,'>',F(1,100)),
        ('early gap',3*h(F(1,3))-F(17,10)*L,'>',F(3,100)),
        ('early cutoff',F(3,4)*(1+log(F(8,15)))+F(1,4)*log(F(1,4)),'<',-F(6,100)),
        ('local turn margin',4*h(F(1,4))-2*L,'>',F(5,100)),
    ]
    for name,val,op,bound in values:
        assert (val.hi<bound if op=='<' else val.lo>bound), (name,val,op,bound)
        print(name,val,op,bound)


def masks(n,r):
    return [sum(1<<i for i in a) for a in combinations(range(n),r)]


def reverse_step(dist, n, a, b):
    out = {}
    for X,p in dist.items():
        if b>a:
            choices = [X | (1<<i) for i in range(n) if not X>>i&1]
        else:
            choices = [X ^ (1<<i) for i in range(n) if X>>i&1]
        for Y in choices:
            out[Y] = out.get(Y,F(0))+p/len(choices)
    assert sum(out.values())==1
    return out


def inclusion_checks():
    rng = random.Random(68125)
    checked = 0
    for n in range(4,8):
        for trial in range(40):
            a = rng.randrange(1,n)
            # Uniform upward parents of a fixed target, or downward parents.
            up = rng.randrange(2)==0
            T = (1<<(a+1 if up else a-1))-1
            parents = [X for X in masks(n,a) if ((X&T)==X if up else (X&T)==T)]
            dist = {X:F(1,len(parents)) for X in parents}
            w = [sum(p for X,p in dist.items() if X>>i&1) for i in range(n)]
            for k in range(8):
                for S in range(1<<n):
                    prod = F(1)
                    for i in range(n):
                        if S>>i&1:
                            prod *= w[i]
                    prob = sum(p for X,p in dist.items() if X&S==S)
                    assert prob<=prod,(n,trial,k,S,prob,prod)
                    if S.bit_count()==1:
                        assert prob==prod
                    checked += 1
                if k==7:
                    break
                b = rng.choice([b for b in (a-1,a+1) if 0<=b<=n])
                dist = reverse_step(dist,n,a,b)
                if b<a:
                    w = [x*F(b,a) for x in w]
                else:
                    z = F(1,n-a)
                    w = [z+(1-z)*x for x in w]
                a = b
    print(checked,'exact reverse-subset factorial inequalities PASS')


if __name__ == '__main__':
    scalar_margins()
    inclusion_checks()
