"""Exact rational interval certificate for the saturated Gram counterexample."""
from fractions import Fraction as Q
from math import isqrt
SCALE = 10**40

class I:
    def __init__(self, lo, hi=None):
        if isinstance(lo, I):
            self.lo, self.hi = lo.lo, lo.hi
        else:
            self.lo = Q(lo)
            self.hi = Q(lo if hi is None else hi)
        assert self.lo <= self.hi
    def __add__(self, other):
        other=I(other); return I(self.lo+other.lo,self.hi+other.hi)
    __radd__=__add__
    def __neg__(self): return I(-self.hi,-self.lo)
    def __sub__(self, other): return self+-I(other)
    def __rsub__(self, other): return I(other)+-self
    def __mul__(self, other):
        other=I(other); v=[a*b for a in (self.lo,self.hi) for b in (other.lo,other.hi)]
        return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(self,other):
        other=I(other); assert other.lo>0 or other.hi<0
        return self*I(1/other.hi,1/other.lo)
    def sq(self):
        lo=0 if self.lo<=0<=self.hi else min(self.lo*self.lo,self.hi*self.hi)
        return I(lo,max(self.lo*self.lo,self.hi*self.hi))
    def sqrt(self):
        assert self.lo>=0
        def floor(x): return isqrt(x.numerator*SCALE*SCALE//x.denominator)
        return I(Q(floor(self.lo),SCALE),Q(floor(self.hi)+1,SCALE))

def slack(d1,d2,p1,p2,t=Q(1)):
    assert p1+p2==1
    x,y=p1*d1,p2*d2; g=x+y
    a,b=x+t*d1,y+t*d2
    root_det=I(t*(1+t)*d1*d2).sqrt()
    D=(I(a+b)+2*root_det).sqrt()
    c=I(1+t).sqrt()-I(t).sqrt()
    X11=(I(a)+root_det)/D-I(t*d1).sqrt()
    X22=(I(b)+root_det)/D-I(t*d2).sqrt()
    X12=I(x*y).sqrt()/D
    L=(x*(X11+I(y)/D).sq()+y*(X22+I(x)/D).sq()).sqrt()/c
    norm=(X11.sq()+X22.sq()+2*X12.sq())/c.sq()
    q=sum((I(weight)*I(g).sqrt()/(c*(I(g+t*d).sqrt()+I(t*d).sqrt())) for weight,d in ((x,d1),(y,d2))),I(0))
    return 2*L-norm-q

if __name__=='__main__':
    d1,d2=Q(1024,5119),Q(4096)
    p1,p2=Q(5119,5120),Q(1,5120)
    W=Q(10**6)
    s=slack(d1,d2,p1,p2)+slack(W-d1,W-d2,p1,p2)
    assert s.lo > -Q(1,10) and s.hi < -Q(99,1000)
    print('Exact total slack in (-1/10,-99/1000).')
    print(float(s.lo), float(s.hi))
