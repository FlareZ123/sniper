"""Exact directed-rounding certificate for a rooted-tree ratio at 4/25+333i/500.
All endpoints are integer multiples of 10^-80; no floating-point arithmetic.
"""
from fractions import Fraction
D = 10**80
class I:
    def __init__(self,l,h):
        assert l<=h
        self.l,self.h=l,h
    @classmethod
    def rat(cls,x):
        x=Fraction(x)*D
        return cls(x.numerator//x.denominator,-(-x.numerator//x.denominator))
    def __add__(a,b): return I(a.l+b.l,a.h+b.h)
    def __neg__(a): return I(-a.h,-a.l)
    def __sub__(a,b): return a+-b
    def __mul__(a,b):
        p=[x*y for x in (a.l,a.h) for y in (b.l,b.h)]
        return I(min(p)//D,-(-max(p)//D))
    def sq(a):
        p=[a.l*a.l,a.h*a.h]
        if a.l<=0<=a.h: p.append(0)
        return I(min(p)//D,-(-max(p)//D))
    def __truediv__(a,b):
        assert b.l>0
        p=[Fraction(x*D,y) for x in (a.l,a.h) for y in (b.l,b.h)]
        l,h=min(p),max(p)
        return I(l.numerator//l.denominator,-(-h.numerator//h.denominator))
    def coarse(a,s=10**6):
        return (a.l*s//D,-(-a.h*s//D))
class C:
    def __init__(self,x,y): self.x,self.y=x,y
    @classmethod
    def rat(cls,x,y=0): return cls(I.rat(x),I.rat(y))
    def __add__(a,b): return C(a.x+b.x,a.y+b.y)
    def __sub__(a,b): return C(a.x-b.x,a.y-b.y)
    def __mul__(a,b): return C(a.x*b.x-a.y*b.y,a.x*b.y+a.y*b.x)
    def abs2(a): return a.x.sq()+a.y.sq()
    def __truediv__(a,b):
        c=a*C(b.x,-b.y); d=b.abs2()
        return C(c.x/d,c.y/d)
    def pow8(a):
        for _ in range(3): a=a*a
        return a
one=C.rat(1)
z=C.rat(Fraction(4,25),Fraction(333,500))
q=one/(one+z)
for _ in range(33):
    w=q.pow8()
    q=(one-w)/(one+z-w)
assert q.abs2().l>D
print('q33 real endpoints on 10^-6 grid:', q.x.coarse())
print('q33 imag endpoints on 10^-6 grid:', q.y.coarse())
print('q33 squared modulus endpoints on 10^-6 grid:', q.abs2().coarse())
print('PASS: all denominators certified nonzero; |q33|>1.')
