"""Exact rational certificate for C4 on equal-norm complex diagonal triples.
See accompanying proof; no third-party dependencies.
"""
from fractions import Fraction as Q
from math import isqrt

class I:
    def __init__(self, a, b=None):
        self.a = Q(a); self.b = Q(a if b is None else b)
        assert self.a <= self.b
    @staticmethod
    def get(x): return x if isinstance(x, I) else I(x)
    def __add__(self, x):
        x = self.get(x); return I(self.a+x.a, self.b+x.b)
    __radd__ = __add__
    def __neg__(self): return I(-self.b, -self.a)
    def __sub__(self, x): return self + (-self.get(x))
    def __rsub__(self, x): return self.get(x) + (-self)
    def __mul__(self, x):
        x = self.get(x); v = [self.a*x.a,self.a*x.b,self.b*x.a,self.b*x.b]
        return I(min(v),max(v))
    __rmul__ = __mul__
    def __truediv__(self, x):
        x = self.get(x); assert x.a>0
        return self * I(1/x.b,1/x.a)
    def __pow__(self, n):
        assert n >= 0
        if n == 0: return I(1)
        if n % 2: return I(self.a**n,self.b**n)
        return I(0 if self.a<=0<=self.b else min(self.a**n,self.b**n),max(self.a**n,self.b**n))
    def root4(self):
        assert self.a>=0
        scale=1<<40
        def fl(x): return isqrt(isqrt((x.numerator*scale**4)//x.denominator))
        return I(Q(fl(self.a),scale),Q(fl(self.b)+1,scale))

def bound(m, h):
    # Singles: (m+h,m+h,m-2h); averaged pairs: (m-h/2,m-h/2,m+h).
    u=((2*(m+h)**4+(m-2*h)**4)/3).root4()
    v=((2*(m-h/2)**4+(m+h)**4)/3).root4()
    a=12*m**2-8*m*h+6*h**2
    b=9*m**2-9*m*h+Q(45,8)*h**2
    den=2*b*(u**3+u**2*m+u*m**2+m**3)
    if den.a<=0: return None
    return a*(u**3+u**2*v+u*v**2+v**3)/den

def certify(cap=Q(7336,5000)):
    leaves=0; maxdepth=0; maxupper=Q(0)
    for sign in (-1,1):
        stack=[(Q(0),Q(1),0)]
        while stack:
            lo,hi,depth=stack.pop(); m=I(lo,hi); h=sign*(1-m)
            r=bound(m,h)
            if r is not None and r.b<=cap:
                leaves+=1;maxdepth=max(maxdepth,depth);maxupper=max(maxupper,r.b)
                continue
            assert depth<26, (sign,lo,hi,r.b if r else None)
            mid=(lo+hi)/2
            stack.extend([(lo,mid,depth+1),(mid,hi,depth+1)])
    print('CERTIFIED UPPER',cap,'leaves',leaves,'max_depth',maxdepth,'max_upper approx',float(maxupper))

def witness(t=Q(749,1000), target=Q(14671099,10000000)):
    m=(2-t)/3;h=(1+t)/3
    r=bound(I(m),I(h))
    assert r is not None and r.a>target,(r.a,target)
    print('CERTIFIED LOWER >',target,'witness t=',t,'ratio approx',float(r.a))

if __name__=='__main__':
    witness();certify()
