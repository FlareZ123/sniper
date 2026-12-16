#!/usr/bin/env python3
"""Exact rational interval certificate for the sharp axial degree-one threshold.
No external dependencies. All arithmetic intervals have outward rounding to 10^-45.
The logarithm uses a finite atanh series and a geometric tail.
"""
from fractions import Fraction as Q
from dataclasses import dataclass

SCALE = 10**45

def down(x):
    x = Q(x)*SCALE
    return Q(x.numerator//x.denominator, SCALE)
def up(x):
    return -down(-Q(x))

@dataclass(frozen=True)
class I:
    lo: Q
    hi: Q
    def __init__(self, lo, hi=None):
        lo, hi = Q(lo), Q(lo if hi is None else hi)
        assert lo <= hi
        object.__setattr__(self, 'lo', down(lo))
        object.__setattr__(self, 'hi', up(hi))
    def __add__(self, y):
        if isinstance(y, D): return NotImplemented
        y=ii(y); return I(self.lo+y.lo,self.hi+y.hi)
    __radd__=__add__
    def __neg__(self): return I(-self.hi,-self.lo)
    def __sub__(self,y):
        if isinstance(y,D): return NotImplemented
        return self+-ii(y)
    def __rsub__(self,y): return ii(y)+-self
    def __mul__(self,y):
        if isinstance(y,D): return NotImplemented
        y=ii(y); a=[x*z for x in (self.lo,self.hi) for z in (y.lo,y.hi)]
        return I(min(a),max(a))
    __rmul__=__mul__
    def inv(self):
        assert self.lo*self.hi>0
        return I(1/self.hi,1/self.lo)
    def __truediv__(self,y):
        if isinstance(y,D): return NotImplemented
        return self*ii(y).inv()
    def __rtruediv__(self,y): return ii(y)*self.inv()
    def __pow__(self,n):
        assert isinstance(n,int) and n>=0
        a=I(1)
        for _ in range(n): a=a*self
        return a
    def absmax(self):return max(abs(self.lo),abs(self.hi))

def ii(x):return x if isinstance(x,I) else I(x)

def logneg(m):
    """-log(m), 0<m<1. Bound 2 sum q^(2k+1)/(2k+1)."""
    m=ii(m); assert 0<m.lo<=m.hi<1
    q=(1-m)/(1+m); assert 0<q.lo<=q.hi<1
    q2=q*q; p=q; s=I(0); N=100
    for k in range(N):
        s=s+2*p/(2*k+1)
        p=p*q2
    tail=2*p/((2*N+1)*(1-q2))
    assert tail.lo>=0
    return s+I(0,tail.hi)

@dataclass(frozen=True)
class D:
    """First-order automatic differentiation with interval values."""
    v: I
    d: tuple
    def __add__(self,y):
        y=dd(y); return D(self.v+y.v,tuple(a+b for a,b in zip(self.d,y.d)))
    __radd__=__add__
    def __neg__(self):return D(-self.v,tuple(-a for a in self.d))
    def __sub__(self,y):return self+-dd(y)
    def __rsub__(self,y):return dd(y)+-self
    def __mul__(self,y):
        y=dd(y); return D(self.v*y.v,tuple(a*y.v+self.v*b for a,b in zip(self.d,y.d)))
    __rmul__=__mul__
    def inv(self):return D(self.v.inv(),tuple(-a/(self.v*self.v) for a in self.d))
    def __truediv__(self,y):return self*dd(y).inv()
    def __rtruediv__(self,y):return dd(y)*self.inv()
    def __pow__(self,n):
        assert isinstance(n,int) and n>=0
        a=dd(1)
        for _ in range(n):a=a*self
        return a

def dd(x):return x if isinstance(x,D) else D(ii(x),(I(0),)*3)
def dnlog(m):return D(logneg(m.v),tuple(-a/m.v for a in m.d))

def moments(a,m,L,ln):
    c=L*m/(1+a); q=L*m/2
    A=a*(c+1)+(m-c)+q*ln
    B=a*(c*c-1)/2+(m*m-c*c)/2+q*(1-m)
    C=a*a*(c*c-1)/2+(m*m-c*c)/2+q*q*ln
    E=a*a*(c**3+1)/3+(m**3-c**3)/3+q*q*(1-m)
    return A,B,C,E

def system(x):
    v=[D(ii(t),tuple(I(i==j) for j in range(3))) for i,t in enumerate(x)]
    a,m,L=v
    A,B,C,E=moments(a,m,L,dnlog(m))
    return (B-m*A,C-L*m*A,E-m*C)

# Center and box are exact decimal rationals; the box radius is 1e-10.
x0=tuple(map(Q,('0.018408035125814861','0.296477471076682493','0.513067319161550825')))
r=Q('0.0000000001')
X=tuple(I(x-r,x+r) for x in x0)
# An approximate inverse Jacobian, used as an exact rational preconditioner.
P=tuple(tuple(map(Q,row)) for row in (
 ('-1.057496594383058','0','6.952050651223705'),
 ('2.268421086289988','-18.832269651937153','-117.937336185911556'),
 ('3.521104517098229','-20.268478289339599','-63.261167228918587')))

def sumI(xs):return sum(xs,I(0))
G0=system([I(x) for x in x0]); GX=system(X)
step=[sumI(P[i][j]*G0[j].v for j in range(3)) for i in range(3)]
err=max(v.absmax() for v in step)
# Jacobian of T(x)=x-PG(x), in the l-infinity induced norm.
K=[[I(i==k)-sumI(P[i][j]*GX[j].d[k] for j in range(3)) for k in range(3)] for i in range(3)]
Lipschitz=max(sum(v.absmax() for v in row) for row in K)
assert err < Q(1,10**16)
assert Lipschitz < Q(1,1000)
assert err + Lipschitz*r < r
# Invertibility of P (direct determinant, all exact rational).
assert (P[0][0]*(P[1][1]*P[2][2]-P[1][2]*P[2][1])
       -P[0][1]*(P[1][0]*P[2][2]-P[1][2]*P[2][0])
       +P[0][2]*(P[1][0]*P[2][1]-P[1][1]*P[2][0])) != 0

# At the unique root, the entire lower profile is admissible and its
# stationarity gives the global minimum.  Check the required strict signs.
a,m,L=X
c=L*m/(1+a);q=L*m/2
assert 0<a.lo<=a.hi<1
assert a.lo>Q(1,81)
assert 0<L.lo<=L.hi<1
assert 0<c.lo<=c.hi<m.lo<=m.hi<Q(4,5)
assert q.lo>a.hi and (L/2).hi<1
p0=a*a/3; p1=a*(L+a)/2; p2=a*L-L*L/4
p3=L**3*(1-a)/(6*(1+a)**2)+L*L*(3*a-1)/(4*(1+a))+L/2-Q(1,6)
e=L*L/4

def F(x):return p0+p1*x+p2*x*x+(p3+e*logneg(x))*x**3

def F2(x):return 2*p2+6*p3*x+e*x*(6*logneg(x)-5)
assert p0.lo>0
assert F2(m).lo>Q(1,1000)
assert F(I(Q(4,5))).lo>Q(1,1000)
assert e.lo>0
ratio=1/a
assert ratio.lo>Q('54.324102') and ratio.hi<Q('54.324104')
print('PASS: exact rational contraction certificate for the stationary root')
print('bound ||P G(center)||_infty < 1e-16; ||I-P DG(box)||_infty < 1e-3')
print('strict profile feasibility, F(0)>0, F(4/5)>1/1000, F\'\'(m*)>1/1000')
print('54.324102 < R* < 54.324104')
