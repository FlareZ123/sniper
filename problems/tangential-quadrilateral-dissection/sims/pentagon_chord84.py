"""Exact rational interval certificate for the residual four-piece pentagon.
No floating point operation affects an assertion. Python 3 standard library.
"""
from fractions import Fraction as Q
from math import isqrt
from itertools import combinations
from dataclasses import dataclass

SCALE = 10**12

@dataclass(frozen=True)
class I:
    lo: Q
    hi: Q
    def __init__(self, lo, hi=None):
        object.__setattr__(self, 'lo', Q(lo))
        object.__setattr__(self, 'hi', Q(lo if hi is None else hi))
        assert self.lo <= self.hi
    def __add__(a, b):
        b = iv(b)
        return I(a.lo+b.lo, a.hi+b.hi)
    __radd__ = __add__
    def __neg__(a): return I(-a.hi, -a.lo)
    def __sub__(a, b): return a + (-iv(b))
    def __rsub__(a, b): return iv(b) + (-a)
    def __mul__(a, b):
        b = iv(b)
        z = [a.lo*b.lo, a.lo*b.hi, a.hi*b.lo, a.hi*b.hi]
        return I(min(z), max(z))
    __rmul__ = __mul__
    def __truediv__(a, b):
        b = iv(b)
        assert b.lo*b.hi > 0
        return a * I(1/b.hi, 1/b.lo)
    def sq(a):
        vals = [a.lo*a.lo, a.hi*a.hi]
        return I(0 if a.lo <= 0 <= a.hi else min(vals), max(vals))
    def sqrt(a):
        assert a.lo >= 0
        def floor_root(x):
            return isqrt(x.numerator*SCALE*SCALE//x.denominator)
        return I(Q(floor_root(a.lo), SCALE), Q(floor_root(a.hi)+1, SCALE))
    def strict_pos(a): assert a.lo > 0, a
    def strict_neg(a): assert a.hi < 0, a

def iv(x): return x if isinstance(x, I) else I(x)
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def scale(a,s): return tuple(x*s for x in a)
def normsq(a): return sum(iv(x).sq() for x in a)
def dist(a,b): return normsq(sub(a,b)).sqrt()
def cross(a,b): return a[0]*b[1]-a[1]*b[0]
def mix(a,b,t): return add(a,scale(sub(b,a),t))
def hull_int(a): return (a.lo.numerator//a.lo.denominator, -((-a.hi.numerator)//a.hi.denominator))

V = [(0,0),(100,0),(18,128),(-200,30),(-12,1)]
P = [tuple(map(iv,p)) for p in V]
for i in range(5):
    for j in range(5):
        if j not in (i,(i+1)%5):
            assert cross(sub(V[(i+1)%5],V[i]),sub(V[j],V[i])) > 0
length = [dist(P[i],P[(i+1)%5]) for i in range(5)]
s = [sum((-1)**j*length[(i+j)%5] for j in range(5))/2 for i in range(5)]
for r in s: r.strict_pos()
diagonals = [(a,b) for a,b in combinations(range(5),2) if (a-b)%5 not in (1,4)]
gaps = [(dist(P[a],P[b])-s[a]-s[b])/2 for a,b in diagonals]
for g in gaps: g.strict_pos()
print('positive radius bounds:', [hull_int(x) for x in s])
print('positive diagonal half-gap bounds:', [hull_int(x) for x in gaps])

def blocked_margin(p,r,a,b,c):
    d=dist(p[a],p[b]); m=(d-r[a]-r[b])/2
    m.strict_pos()
    M=mix(p[a],p[b],(r[a]+m)/d)
    # Squared distance minus squared expanded blocker radius; negative is failure.
    return normsq(sub(M,p[c]))-(r[c]+m).sq()

# One boundary edge in each of the five triples. The named failed pair is enough.
central = [((0,1,3),(1,2,0)), ((0,2,3),(0,1,2)), ((0,2,4),(0,1,2)),
           ((1,2,4),(1,2,0)), ((1,3,4),(0,1,2))]
for t,abc in central:
    z=blocked_margin([P[i] for i in t],[s[i] for i in t],*abc); z.strict_neg()
    print('central blocked',t,abc,hull_int(z))

# All five star triangles (A,C, X=contact of DE), indexed cyclically.
star_pairs = [(1,2,0),(0,1,2),(0,2,1),(1,2,0),(0,2,1)]
for i,abc in enumerate(star_pairs):
    a,b,c,d,e=[(i+j)%5 for j in range(5)]
    X=mix(P[d],P[e],s[d]/length[d]);p=[P[a],P[c],X];r=[s[a],s[c],I(0)]
    z=blocked_margin(p,r,*abc);z.strict_neg()
    print('star blocked',i,abc,hull_int(z))

# A26 two-piece criterion: given the longer opposite sides indexed (0,2),
# choose U on Q0Q1 at distance t from Q0 and V on Q3Q2 at distance S-t
# from Q3, where Delta=(a+c-b-d)/2 and S=d+Delta. Interior witnesses
# with UV<Delta imply a root by the strict endpoint triangle inequalities.
def split_certificate(p,t):
    a,b,c,d=[dist(p[i],p[(i+1)%4]) for i in range(4)]
    delta=(a+c-b-d)/2;delta.strict_pos();S=d+delta
    t=iv(t);y=S-t
    for z in (t,a-t,y,c-y): z.strict_pos()
    U=mix(p[0],p[1],t/a);W=mix(p[3],p[2],y/c)
    margin=normsq(sub(U,W))-delta.sq();margin.strict_neg()
    return hull_int(delta),hull_int(margin)
X=mix(P[2],P[3],Q(4,25))
print('split ABCX:',split_certificate([P[1],P[2],X,P[0]],100))
print('split AXDE:',split_certificate([P[0],X,P[3],P[4]],35))
print('PASS: no ear, all 5 central and 5 star tests fail, both chord-side splits exist')
