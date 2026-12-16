#!/usr/bin/env python3
"""Independent exact dyadic certificate of the Qi--Li threshold/contact.

No numerical special-function library or floating-point arithmetic is used.
All interval endpoints are integers on the grid 2**-192. The analytic
bridge (Binet first integral, alternating signed derivative bounds, and
strong convexity) is proved in the accompanying manuscript.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import factorial, comb

BITS = 192
S = 1 << BITS
NLOG = 80
NSTIR = 16
SHIFT = 64

def cd(a,b):
    assert b > 0
    return -((-a)//b)

class Box:
    __slots__ = ('lo','hi')
    def __init__(self, lo, hi=None):
        assert isinstance(lo,int) and (hi is None or isinstance(hi,int))
        self.lo, self.hi = lo, lo if hi is None else hi
        assert self.lo <= self.hi
    @classmethod
    def of(cls,v):
        if isinstance(v,cls): return v
        v=F(v)
        return cls(v.numerator*S//v.denominator,cd(v.numerator*S,v.denominator))
    @classmethod
    def hull(cls,a,b):
        return cls(cls.of(a).lo,cls.of(b).hi)
    def __add__(a,b):
        b=Box.of(b)
        return Box(a.lo+b.lo,a.hi+b.hi)
    __radd__=__add__
    def __neg__(a): return Box(-a.hi,-a.lo)
    def __sub__(a,b): return a+-Box.of(b)
    def __rsub__(a,b): return Box.of(b)+-a
    def __mul__(a,b):
        b=Box.of(b)
        p=[x*y for x in (a.lo,a.hi) for y in (b.lo,b.hi)]
        return Box(min(p)//S,cd(max(p),S))
    __rmul__=__mul__
    def inv(a):
        assert a.lo>0 or a.hi<0
        if a.hi<0:return -(-a).inv()
        return Box(S*S//a.hi,cd(S*S,a.lo))
    def __truediv__(a,b):return a*Box.of(b).inv()
    def __rtruediv__(a,b):return Box.of(b)*a.inv()
    def __pow__(a,n):
        assert isinstance(n,int)
        if n<0:return a.inv()**(-n)
        b=Box.of(1)
        while n:
            if n&1:b=b*a
            n//=2
            if n:a=a*a
        return b
    def maxabs(a): return F(max(abs(a.lo),abs(a.hi)),S)
    def low(a):return F(a.lo,S)
    def high(a):return F(a.hi,S)

# log((1+u)/(1-u)): exact atanh partial sum, 0 <= u <= 1/3.
def atanh_log(p,q):
    assert 0<=3*p<=q
    u=Box.of(F(p,q)); v=u*u; a=Box.of(0)
    # Horner form, distinct from forward term-by-term accumulation.
    for j in reversed(range(NLOG)):
        a=Box.of(F(2,2*j+1))+v*a
    return u*a+Box(0,cd(S,3**(2*NLOG)))

LOG2=atanh_log(1,3)
@lru_cache(maxsize=131072)
def logpoint(v):
    assert v>0
    k=v.bit_length()-S.bit_length()
    p,q=(v,S<<k) if k>=0 else (v<<(-k),S)
    assert q<=p<2*q
    return atanh_log(p-q,p+q)+k*LOG2

def log(a):
    a=Box.of(a);assert a.lo>0
    return Box(logpoint(a.lo).lo,logpoint(a.hi).hi)

def atan_recip(q):
    # 80 alternating terms, even number gives a lower partial sum.
    s=sum((F((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(80)),F(0))
    return Box(Box.of(s).lo,Box.of(s+F(1,161*q**161)).hi)

LOG2PI=log(2*(16*atan_recip(5)-4*atan_recip(239)))

# Bernoulli numbers from the defining recurrence.
B=[F(1)]
for m in range(1,2*NSTIR+3):
    B.append(-sum((comb(m+1,j)*B[j] for j in range(m)),F(0))/(m+1))
assert B[2]==F(1,6) and B[4]==F(-1,30) and B[6]==F(1,42)

# Coefficients of d^r/dz^r of the jth Stirling term.
def coef(j,r):
    return B[2*j]*F((-1)**r*factorial(2*j-2+r),factorial(2*j))

@lru_cache(maxsize=131072)
def gam_point(v):
    x=Box(v);z=x+SHIFT;w=z.inv();lz=log(z)
    val=[(z-F(1,2))*lz-z+F(1,2)*LOG2PI,
         lz-F(1,2)*w, w+F(1,2)*w**2, -w**2-w**3]
    for r in range(4):
        for j in range(1,NSTIR+1):
            val[r]+=coef(j,r)*w**(2*j-1+r)
        j=NSTIR+1
        tail=coef(j,r)*w**(2*j-1+r)
        val[r]+=Box(min(0,tail.lo),max(0,tail.hi))
    prod=Box.of(1)
    for j in range(SHIFT):
        u=x+j;v=u.inv();prod*=u
        val[1]-=v;val[2]+=v*v;val[3]-=2*v**3
    val[0]-=log(prod)
    return tuple(val)

def gamma_box(x):
    assert x.lo>=2*S
    a,b=gam_point(x.lo),gam_point(x.hi)
    # L, psi, psi'' increasing; psi' decreasing for x >= 2.
    return tuple(Box(a[j].lo,b[j].hi) if j!=2 else Box(b[j].lo,a[j].hi)
                 for j in range(4))

def jet(x,t):
    L,P,P1,P2=gamma_box(x)
    A=x*x+t;B=x+t
    D=log(A/B);D1=2*x/A-1/B
    D2=2*(t-x*x)/A**2+1/B**2
    D3=4*x*(x*x-3*t)/A**3-2/B**3
    Dt=1/A-1/B;D1t=1/B**2-2*x/A**2
    return (P*D-L*D1, P1*D-L*D2,
            P2*D+P1*D1-P*D2-L*D3, P*Dt-L*D1t)

# Use derivative enclosure in a mean-value estimate on each cell.
def positive_band(a,b,t):
    todo=[(a*S,b*S,0)];n=0;least=None
    while todo:
        l,h,d=todo.pop();x=Box(l,h);J=jet(x,t);y=J[0]
        if y.lo<=0:
            m=(l+h)//2
            y=jet(Box(m),t)[0]+J[1]*Box(l-m,h-m)
        if y.lo>0:
            n+=1;least=y.lo if least is None else min(least,y.lo)
        else:
            assert d<24 and l<h
            m=(l+h)//2;todo.extend(((l,m,d+1),(m,h,d+1)))
    print(f'POSITIVE [{a},{b}] at tau=213: {n} cells, min grid lower {least}',flush=True)
    return n

def convex_rectangle():
    n=0;least=None
    c=F(1,1000)
    for j in range(32):
        t=Box.hull(212+F(j,32),212+F(j+1,32));todo=[(8*S,10*S,0)]
        while todo:
            l,h,d=todo.pop();y=jet(Box(l,h),t)[2]
            if y.low()>c:
                n+=1;least=y.lo if least is None else min(least,y.lo)
            else:
                assert d<24 and l<h
                m=(l+h)//2;todo.extend(((l,m,d+1),(m,h,d+1)))
    print(f'CONVEX [8,10]x[212,213]: G_xx > 1/1000, {n} cells, min grid lower {least}',flush=True)
    return c

# Decimal candidates are rational, not floating-point values.
T0=F('212.437324847311952800326567222603')
T1=F('212.437324847311952800326567222604')
X0=F('8.891410405152421856567693350384')
XL=F('8.8914104051524218565676933503')
XH=F('8.8914104051524218565676933505')
C0=F('0.4007768745698192677433')
C1=F('0.4007768745698192677434')

def point_certificate(c):
    x=Box.of(X0);g,gx,*_=jet(x,Box.of(T0))
    # Strong convexity: G >= G(x0)-G_x(x0)^2/(2c).
    assert 2*c*g.low()>gx.maxabs()**2,(g.low(),gx.maxabs())
    assert g.low()>0
    neg=jet(x,Box.of(T1))[0]
    assert neg.hi<0
    print('THRESHOLD lower/upper grid signs:',g.lo,neg.hi,flush=True)
    print('STRONG CONVEXITY point gradient max scaled:',max(abs(gx.lo),abs(gx.hi)),flush=True)
    t=Box.hull(T0,T1)
    gl=jet(Box.of(XL),t)[1];gh=jet(Box.of(XH),t)[1]
    assert gl.hi<0 and gh.lo>0,(gl.hi,gh.lo)
    print('CONTACT x derivative grid signs:',gl.hi,gh.lo,flush=True)
    x=Box.hull(XL,XH);_,_,gxx,gt=jet(x,t)
    assert gxx.lo>0 and gt.hi<0
    c2=-2*gt/gxx
    assert c2.low()>C0*C0 and c2.high()<C1*C1,(c2.low(),c2.high())
    print('SQRT coefficient squared grid interval:',c2.lo,c2.hi,flush=True)
    print('EXACT tau_* in (212.437324847311952800326567222603, 212.437324847311952800326567222604)',flush=True)
    print('EXACT x_* in (8.8914104051524218565676933503, 8.8914104051524218565676933505)',flush=True)
    print('EXACT sqrt coefficient in (0.4007768745698192677433, 0.4007768745698192677434)',flush=True)

if __name__=='__main__':
    positive_band(2,8,Box.of(213));positive_band(10,64,Box.of(213))
    c=convex_rectangle();point_certificate(c)
    print('PASS: independent dyadic contact certificate',flush=True)
