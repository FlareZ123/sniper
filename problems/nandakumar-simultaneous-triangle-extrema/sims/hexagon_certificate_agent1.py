#!/usr/bin/env python3
"""Exact rational interval certificate for three common maxima in a hexagon.
No floating point, third-party packages, or optimization used.
"""
from fractions import Fraction as F
from itertools import combinations
from math import isqrt

SCALE = 10**12

class I:
    def __init__(self, lo, hi=None):
        self.lo = F(lo)
        self.hi = F(lo if hi is None else hi)
        assert self.lo <= self.hi
    @staticmethod
    def as_i(x):
        return x if isinstance(x, I) else I(x)
    def __add__(self, x):
        x = self.as_i(x)
        return I(self.lo + x.lo, self.hi + x.hi)
    __radd__ = __add__
    def __neg__(self): return I(-self.hi, -self.lo)
    def __sub__(self, x): return self + (-self.as_i(x))
    def __rsub__(self, x): return self.as_i(x) + (-self)
    def __mul__(self, x):
        x = self.as_i(x)
        p = [a*b for a in (self.lo,self.hi) for b in (x.lo,x.hi)]
        return I(min(p),max(p))
    __rmul__ = __mul__
    def __truediv__(self, x):
        x = self.as_i(x)
        assert x.lo*x.hi > 0
        return self * I(1/x.hi,1/x.lo)
    def __rtruediv__(self,x): return self.as_i(x)/self
    def sq(self):
        a,b = self.lo,self.hi
        return I(0 if a<=0<=b else min(a*a,b*b),max(a*a,b*b))
    def sqrt(self):
        assert self.lo >= 0
        def floor_scaled_sqrt(x):
            return isqrt(x.numerator*SCALE*SCALE//x.denominator)
        return I(F(floor_scaled_sqrt(self.lo),SCALE),F(floor_scaled_sqrt(self.hi)+1,SCALE))
    def outward(self, den=1000000):
        """Integer numerators of an outward interval on the 1/den grid."""
        l = self.lo*den; u = self.hi*den
        return l.numerator//l.denominator, -((-u.numerator)//u.denominator)

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def mul(s,a): return tuple(s*x for x in a)
def norm(a): return (a[0].sq()+a[1].sq()).sqrt()
def cross(a,b): return a[0]*b[1]-a[1]*b[0]

AREA = F(13,20)
PERIM = F(1899,500)
P = [(I(0),I(0)),(I(1),I(0)),(I(F(113,100)),I(F(99,100)))]

# For a directed base U,V, h=2A/b, a=(L-b)/2,
# q^2=a^2-b^2/4, x=sign*a*sqrt(1-h^2/q^2).
# The apex lies h to the left of the base and x along it.
for u,v,sgn in [(0,1,-1),(0,2,-1),(1,2,+1)]:
    d = sub(P[v],P[u]); b = norm(d)
    e = mul(1/b,d); n = (-e[1],e[0])
    h = 2*AREA/b; a = (PERIM-b)/2; q2 = a.sq()-b.sq()/4
    rad = 1-h.sq()/q2
    assert (a-b/2).lo>0 and q2.lo>0 and rad.lo>0
    x = sgn*a*rad.sqrt()
    apex = add(add(mul(F(1,2),add(P[u],P[v])),mul(x,e)),mul(h,n))
    P.append(apex)

print('Apex coordinate bounds, units 1/1000000:')
for i in range(3,6): print(i,*(z.outward() for z in P[i]))

# Every ordered triple is positive; all nonselected triples are strictly worse.
# The selected ties themselves follow exactly from the geometric construction.
S = {(0,1,3),(0,2,4),(1,2,5)}
max_other_area=F(0); max_other_perim=F(0); min_area=F(100)
mins={}
print('Triple: signed area interval, perimeter interval (units 1/1000000):')
for t in combinations(range(6),3):
    i,j,k=t
    a = cross(sub(P[j],P[i]),sub(P[k],P[i]))/2
    lengths = [norm(sub(P[v],P[u])) for u,v in combinations(t,2)]
    l = sum(lengths)
    assert a.lo>0
    min_area = min(min_area,a.lo)
    if t not in S:
        assert a.hi<AREA and l.hi<PERIM
        max_other_area=max(max_other_area,a.hi);max_other_perim=max(max_other_perim,l.hi)
    else:
        assert a.lo <= AREA <= a.hi and l.lo <= PERIM <= l.hi
        mins[t] = I(min(z.lo for z in lengths),min(z.hi for z in lengths))
    print(''.join(map(str,t)),a.outward(),l.outward(),'*' if t in S else '')
for t,u in combinations(sorted(S),2):
    assert mins[t].hi < mins[u].lo or mins[u].hi < mins[t].lo
# Convenient coarse exact margins for the manuscript.
assert min_area>F(48,1000)
assert max_other_area<F(602,1000)
assert max_other_perim<F(3732,1000)
for t in sorted(S): print('shortest',t,mins[t].outward())
print('PASS: all 20 triples, 17 strict gaps in both objectives, strict convexity, three distinct shapes')
