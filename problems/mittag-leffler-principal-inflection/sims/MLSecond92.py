#!/usr/bin/env python3
"""Exact directed-rounding interval certificate, no floating-point predicates.

Certifies the two coefficient inequalities on 1.01 <= alpha <= 2.
The near-1 analytic portion is proved separately in the manuscript.
All arithmetic endpoints are integers in units 2^-160. The log-gamma series,
zeta bounds, Euler constant integral bounds, exponential series and the
power-series tails are enclosed by elementary rational bounds.
"""
from dataclasses import dataclass
from fractions import Fraction
from math import factorial
from time import monotonic

Q = 1 << 160

def ceildiv(a,b):
    assert b > 0
    return -((-a)//b)

@dataclass(frozen=True, slots=True)
class I:
    l: int
    u: int
    def __post_init__(self):
        assert self.l <= self.u
    def __add__(a,b):
        b=iv(b); return I(a.l+b.l,a.u+b.u)
    __radd__=__add__
    def __neg__(a): return I(-a.u,-a.l)
    def __sub__(a,b): return a + (-iv(b))
    def __rsub__(a,b): return iv(b) + (-a)
    def __mul__(a,b):
        b=iv(b); p=(a.l*b.l,a.l*b.u,a.u*b.l,a.u*b.u)
        return I(min(p)//Q,ceildiv(max(p),Q))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=iv(b); assert b.l>0
        p=((a.l*Q,b.l),(a.l*Q,b.u),(a.u*Q,b.l),(a.u*Q,b.u))
        return I(min(x//y for x,y in p),max(ceildiv(x,y) for x,y in p))
    def __rtruediv__(a,b): return iv(b)/a
    def __pow__(a,n):
        assert n>=0
        if n==0: return iv(1)
        if n==1: return a
        if n%2==0:
            h=a**(n//2)
            if h.l>=0:return I(h.l*h.l//Q,ceildiv(h.u*h.u,Q))
            if h.u<=0:return I(h.u*h.u//Q,ceildiv(h.l*h.l,Q))
            return I(0,ceildiv(max(h.u*h.u,h.l*h.l),Q))
        return a*(a**(n-1))
    def display(a):return (a.l/Q,a.u/Q) # diagnostics only

def iv(a):
    if isinstance(a,I):return a
    f=Fraction(a)
    return I(f.numerator*Q//f.denominator,ceildiv(f.numerator*Q,f.denominator))

def hull(a,b):return I(a.l,b.u)
ZERO=iv(0); ONE=iv(1)

# Integral comparison yields H_N-log N-1/N < gamma < H_N-log N.
# ln 2=2*atanh(1/3); bound the series by a geometric tail.
def euler_const():
    N=16384
    H=I(sum(Q//n for n in range(1,N+1)),sum(ceildiv(Q,n) for n in range(1,N+1)))
    J=40
    log2=sum((iv(Fraction(2,(2*j+1)*3**(2*j+1))) for j in range(J)),ZERO)
    tail=iv(Fraction(2, (2*J+1)*3**(2*J+1))*Fraction(9,8))
    log2=I(log2.l,log2.u+tail.u)
    t=H-14*log2
    return I((t-iv(Fraction(1,N))).l,t.u)
GAMMA=euler_const()
M=32; NS=512
ZETA={}
for m in range(2,M+1):
    s=I(sum(Q//n**m for n in range(1,NS+1)),sum(ceildiv(Q,n**m) for n in range(1,NS+1)))
    lo=iv(Fraction(1,(m-1)*(NS+1)**(m-1)))
    hi=iv(Fraction(1,(m-1)*NS**(m-1)))
    ZETA[m]=I(s.l+lo.l,s.u+hi.u)
LOGTAIL=iv(2*Fraction(3,5)**(M+1)/((M+1)*Fraction(2,5))).u
EXPN=28
EXPTAIL=iv(Fraction(2**(EXPN+1),factorial(EXPN+1))/(1-Fraction(2,EXPN+2))).u

# exp(v), |v| <= 2, using the Taylor polynomial and geometric tail.
def expi(v):
    if v.l < -2*Q or v.u>2*Q:return None
    t=ONE;s=ONE
    for n in range(1,EXPN+1):
        t=t*v/n;s=s+t
    return I(s.l-EXPTAIL,s.u+EXPTAIL)

# Reciprocal gamma for a positive interval. Reduce to y close to 1.
def rgamma(x):
    if x.l<=0:return None
    m=((x.l+x.u)//2 - Q//2)//Q
    y=x-m;u=y-1
    if max(-u.l,u.u)*5>3*Q:return None
    # log Gamma(1+u) = -gamma*u + sum_{j>=2} (-1)^j zeta(j)*u^j/j.
    v=-GAMMA*u;p=u
    for j in range(2,M+1):
        p=p*u;term=ZETA[j]*p/j
        v=v+term if j%2==0 else v-term
    v=I(v.l-LOGTAIL,v.u+LOGTAIL)
    e=expi(-v)
    if e is None or e.l<=0:return None
    if m==-1:return x*e
    if m<0:return None
    for j in range(m):e=e/(y+j)
    return e

# H(r)=sum_{n>=1} b_n r^n, r<=1/2. For all n>=N+1 the
# arguments (n+1)*alpha-2 are >=2; Gamma is increasing there.
# The tail is at most b[N+1]*r^(N+1)/(1-r).
N=14
J=10
MAXB=max(N+1,6+J+2)

def h_at(b,r):
    p=ZERO
    for n in range(N,0,-1):p=(p+b[n])*r
    tail=b[N+1]*r**(N+1)/(1-r)
    return I(p.l,p.u+tail.u)

def root_box(a,b):
    hi=Q//2
    if h_at(b,I(hi,hi)).l<=a.u:return None
    # Lower endpoint: H upper below a lower. Upper endpoint: H lower above a upper.
    l,u=0,hi
    for _ in range(23):
        mid=(l+u)//2
        if h_at(b,I(mid,mid)).u<a.l:l=mid
        else:u=mid
    rlo=l
    l,u=0,hi
    for _ in range(23):
        mid=(l+u)//2
        if h_at(b,I(mid,mid)).l>a.u:u=mid
        else:l=mid
    return I(rlo,u)

# c_m=sum_{j>=0} b_{m+j+1} R^j, tail as above.
def c_coeffs(b,R):
    c=[]
    for m in range(7):
        s=ZERO
        for j in range(J,-1,-1):s=s*R+b[m+j+1]
        tail=b[m+J+2]*R**(J+1)/(1-R)
        c.append(I(s.l,s.u+tail.u))
    return c

# We check 4 c0 c3 < c1 c2 (equiv r=2c0/c1 < c2/(2c3)).
# At r, the alternating remainder after term six is nonpositive.
# P6/c0 = -1 + c2*r^2/c0 - c3*r^3/c0 + ... + c6*r^6/c0.
# Use c0/c1 = L, and  c1*r = 2*c0 exactly (avoid cancellation).
def check(alpha):
    delta=alpha-1
    g=rgamma(1+delta)
    if g is None:return None
    a=delta*(1-delta)*g
    a=I(max(0,a.l),a.u)
    b=[None]
    for n in range(1,MAXB+1):
        bn=rgamma((n+1)*alpha-2)
        if bn is None or bn.l<=0:return None
        b.append(bn)
    R=root_box(a,b)
    if R is None:return None
    c=c_coeffs(b,R)
    if c[0].l<=0 or c[1].l<=0:return None
    v=(4*c[0]*c[3])/(c[1]*c[2])
    if v.u>=Q:return None
    r=2*c[0]/c[1]
    # Horner form, all outward-rounded.
    p=c[6]
    for i in range(5,1,-1):p=p*(-r)+c[i]
    p=p*r*r/c[0]-1
    if p.u>=0:return None
    return v.u,p.u,R.l,R.u

def run():
    # Exact rational coverage: start with [101/100, 2], stored as outward interval.
    # Split dyadically at fixed-point midpoints; no gaps.
    A=I(iv(Fraction(101,100)).l,2*Q)
    stack=[(A,0)]; accepted=0;bad=0;maxdepth=0
    vmax=-Q;pmax=-10*Q;maxw=0;start=monotonic(); depths=[]
    while stack:
        a,depth=stack.pop();result=check(a)
        if result is None:
            bad+=1
            if depth>=24:raise RuntimeError(('uncertified',a.display(),depth))
            mid=(a.l+a.u)//2
            assert a.l<mid<a.u
            stack.append((I(mid,a.u),depth+1));stack.append((I(a.l,mid),depth+1))
        else:
            v,p,rl,ru=result;accepted+=1;maxdepth=max(maxdepth,depth);depths.append(depth)
            vmax=max(vmax,v);pmax=max(pmax,p);maxw=max(maxw,ru-rl)
            if accepted%1000==0:print('checkpoint',accepted,'failed parents',bad,'depth',depth,'alpha',a.display(),'seconds',monotonic()-start,flush=True)
    assert accepted==bad+1
    print('PASS: closed cover [101/100, 2], leaves',accepted,'split parents',bad,'max depth',maxdepth)
    print('maximum exact ratio upper numerator',vmax,'scale',Q)
    print('maximum exact sextic upper numerator',pmax,'scale',Q)
    print('diagnostic ratio/sextic maxima',vmax/Q,pmax/Q,'max root interval width',maxw/Q)
    print('Euler gamma enclosure',GAMMA.display())
    print('leaf depths',','.join(map(str,depths)))
    print('elapsed seconds',monotonic()-start)
if __name__=='__main__':run()
