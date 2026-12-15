#!/usr/bin/env python3
"""Exact rational/dyadic certificate for global Qi--Li critical-point geometry.
All inequalities use outward integer rounding, no floats. Analytic bridge in
accompanying proof. The computation bounds y=h/(x+tau) at every possible zero,
including y=0 at the limiting-domain boundary. It does NOT sample tau.
"""
from fractions import Fraction as Q
from functools import lru_cache
from math import factorial

S=1<<32
NLOG=8
BISECT=12

def ceil(a,b):
    assert b>0
    return -((-a)//b)

class I:
    __slots__=('a','b')
    def __init__(self,a,b):
        assert isinstance(a,int) and isinstance(b,int) and a<=b
        self.a,self.b=a,b
    @staticmethod
    def of(x):
        if isinstance(x,I):return x
        x=Q(x); return I(x.numerator*S//x.denominator,ceil(x.numerator*S,x.denominator))
    @staticmethod
    def point(a): return I(a,a)
    def __add__(self,other):
        z=I.of(other); return I(self.a+z.a,self.b+z.b)
    __radd__=__add__
    def __neg__(self):return I(-self.b,-self.a)
    def __sub__(self,other):return self+-I.of(other)
    def __rsub__(self,other):return I.of(other)+-self
    def __mul__(self,other):
        z=I.of(other); pp=(self.a*z.a,self.a*z.b,self.b*z.a,self.b*z.b)
        return I(min(pp)//S,ceil(max(pp),S))
    __rmul__=__mul__
    def inv(self):
        if self.b<0:return -(-self).inv()
        assert self.a>0,(self.a,self.b)
        return I(S*S//self.b,ceil(S*S,self.a))
    def __truediv__(self,other):return self*I.of(other).inv()
    def __rtruediv__(self,other):return I.of(other)*self.inv()
    def __pow__(self,n):
        assert n>=0
        z=I.of(1)
        for _ in range(n):z=z*self
        return z

# Log bounds for 1<=r<=2, u=(r-1)/(r+1) <= 1/3.
def log_reduced(p,q):
    assert q<=p<=2*q
    u=I.of(Q(p-q,p+q)); u2=u*u; z=u; ans=I.of(0)
    for j in range(NLOG):
        ans+=z*Q(2,2*j+1); z*=u2
    return ans+I(0,ceil(S,3**(2*NLOG)))

LOG2=log_reduced(2,1)
@lru_cache(maxsize=200000)
def log_grid(a):
    assert a>0
    e=a.bit_length()-S.bit_length()
    p,q=(a,S<<e) if e>=0 else (a<<(-e),S)
    assert q<=p<2*q
    return log_reduced(p,q)+e*LOG2

def log(x):
    x=I.of(x);assert x.a>0
    return I(log_grid(x.a).a,log_grid(x.b).b)

# 8 terms of Machin's identity, with exact alternating remainders.
def atan_bounds(n):
    a=sum((Q((-1)**j,(2*j+1)*n**(2*j+1)) for j in range(8)),Q(0))
    return I(I.of(a).a,I.of(a+Q(1,17*n**17)).b)
PI=16*atan_bounds(5)-4*atan_bounds(239)
C=log(2*PI)/2

# First two Stirling terms and first omitted signed term, differentiated
# under Binet's integral. For x>=3 these bounds easily resolve all signs.
BERN=[Q(1,6),Q(-1,30),Q(1,42)]
@lru_cache(maxsize=20000)
def gamma_point(a):
    x=I.point(a); w=x.inv(); lx=log(x)
    ans=[(x-Q(1,2))*lx-x+C, lx-w/2, w+w*w/2, -w*w-w*w*w]
    for r in range(4):
        for j,b in enumerate(BERN,1):
            c=b*Q((-1)**r*factorial(2*j-2+r),factorial(2*j))
            term=c*w**(2*j-1+r)
            if j<3:ans[r]+=term
            else:ans[r]+=I(min(0,term.a),max(0,term.b))
    return tuple(ans)

def gamma_box(x):
    a,b=gamma_point(x.a),gamma_point(x.b)
    # L, P, P'' increasing; P' decreasing on x>=3.
    return tuple(I(b[j].a,a[j].b) if j==2 else I(a[j].a,b[j].b) for j in range(4))

@lru_cache(maxsize=200000)
def chi(a):
    # chi(y)=(1+y)log(1+y)/y, with chi(0)=1.
    assert a>=0
    if not a:return I.of(1)
    y=I.point(a)
    return (1+y)*log(1+y)/y

def y_bounds(x,q):
    """Return guaranteed enclosure for all roots q(x)*chi(y)+y=2x-1,
    0<=y<=x-1, or None when no root is possible. q here = h*psi/logGamma.
    Monotonicity of chi and interval arithmetic justify each cut.
    """
    if q.a>2*x.b-S:return None
    maxy=x.b-S
    low,high=0,maxy
    for _ in range(BISECT):
        m=(low+high)//2
        if (I.point(q.b)*chi(m)).b+m<=2*x.a-S:low=m
        else:high=m
    lower=low
    low,high=0,maxy
    for _ in range(BISECT):
        m=(low+high)//2
        if (I.point(q.a)*chi(m)).a+m>=2*x.b-S:high=m
        else:low=m
    return I(lower,high)

# h=x(x-1), K=2x-1-y, p=2h(1+y)+y((1+y)^2-4x^2).
# At a root, sign G_x = sign S1. At a stationary root, sign G_xx = sign S2.
def cell(a,b,mode):
    x=I(a,b);L,P,P1,P2=gamma_box(x);h=x*(x-1)
    if mode=='domain':
        J=L*(2*x-1)-h*P
        return J.a if J.a>0 else None
    q=h*P/L
    y=y_bounds(x,q)
    if y is None:return 0
    k=2*x-1-y;v=1+y
    if mode in ('left','right'):
        p=2*h*v+y*(v*v-4*x*x)
        s=P1*h*v*k-P*p
        if mode=='left':return -s.b if s.b<0 else None
        return s.a if s.a>0 else None
    assert mode=='middle'
    # P''/P - D'''/D' > 0, after multiplying positive denominators.
    s=P2*h*h*v*v*k-P*y*(4*x*((x*x+3*x)*y-3*h)-2*y*v*v*v)
    return s.a if s.a>0 else None

def band(lo,hi,mode):
    todo=[(I.of(lo).a,I.of(hi).b,0)]; accepted=[]
    while todo:
        a,b,d=todo.pop(); val=cell(a,b,mode)
        if val is not None:accepted.append((a,b,val))
        else:
            assert d<18 and b-a>=2,(a,b,mode,d)
            m=(a+b)//2;todo.extend(((a,m,d+1),(m,b,d+1)))
    accepted.sort(); assert accepted[0][0]==I.of(lo).a and accepted[-1][1]==I.of(hi).b
    assert all(accepted[i][1]==accepted[i+1][0] for i in range(len(accepted)-1))
    positive=[t[2] for t in accepted if t[2]>0]
    print(mode, 'cells',len(accepted),'no-root',len(accepted)-len(positive),'least positive scaled margin',min(positive) if positive else None,flush=True)
    return accepted

def main():
    assert I.of(Q(693,1000)).b<LOG2.a and LOG2.b<I.of(Q(694,1000)).a
    assert Q(63,64)-Q(1000,5*693)>Q(694,1000)
    out={}
    for mode,lo,hi in [('domain',6,32),('left',3,Q(17,2)),('middle',Q(17,2),Q(19,2)),('right',Q(19,2),32)]:
        out[mode]=band(lo,hi,mode)
    print('PASS: exact all-parameter critical-point sign certificate',flush=True)
    return out

if __name__=='__main__':main()
