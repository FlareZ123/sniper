#!/usr/bin/env python3
"""Exact coefficient certificate for the unbounded weighted Farey-jet lemma.

All arithmetic is integral and all polynomial products are expanded, without
floating point, CAS simplification, or a numerical bound on the ray sizes.
"""
from collections import defaultdict

class Poly:
    def __init__(self, value=0):
        if isinstance(value, int):
            value = {(0,0,0): value}
        self.terms = {m:c for m,c in value.items() if c}

    @staticmethod
    def coerce(x):
        return x if isinstance(x, Poly) else Poly(x)

    def __add__(self, other):
        out = defaultdict(int, self.terms)
        for m,c in self.coerce(other).terms.items():
            out[m] += c
        return Poly(out)

    __radd__=__add__

    def __neg__(self):
        return Poly({m:-c for m,c in self.terms.items()})

    def __sub__(self, other):
        return self + (-self.coerce(other))

    def __rsub__(self, other):
        return self.coerce(other) + (-self)

    def __mul__(self, other):
        out=defaultdict(int)
        for (i,j,k),c in self.terms.items():
            for (p,q,r),d in self.coerce(other).terms.items():
                out[(i+p,j+q,k+r)] += c*d
        return Poly(out)

    __rmul__=__mul__

    def __pow__(self, n):
        assert isinstance(n, int) and n>=0
        out=Poly(1)
        for _ in range(n):
            out=out*self
        return out

def polynomials():
    A,B,E=(Poly({m:1}) for m in ((1,0,0),(0,1,0),(0,0,1)))
    a,b=A+1,B+1
    s=a+b
    t=s+2+E
    C,D=a*t+1,b*t-1
    for label,alpha,beta in [('old',b**3,a**3),('new',D**3,C**3)]:
        p=((alpha*(C**4-C**2*s**2)+beta*(D**4-D**2*s**2))*(s**2-1)
           -s**2*(alpha*(a**4-a**2)+beta*(b**4-b**2))*t**2*(t**2-1))
        yield label,p

def check():
    for (label,p),(size,constant,degree) in zip(polynomials(),[(238,1710,11),(533,59400,14)]):
        assert len(p.terms)==size
        assert min(p.terms.values())==1
        assert p.terms[(0,0,0)]==constant
        assert max(sum(m) for m in p.terms)==degree
        assert all(c>0 for c in p.terms.values())
        print(f'{label}: {size} strictly positive coefficients, constant={constant}, degree={degree}')
    print('PASS: unbounded positive-polynomial certificate (not a ray census).')

if __name__=='__main__':
    check()
