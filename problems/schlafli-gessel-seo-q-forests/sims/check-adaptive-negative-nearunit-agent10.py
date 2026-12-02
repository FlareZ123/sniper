"""Exact directed-rounding certificate for the adaptive negative mixed band.
Only integer arithmetic decides every enclosure; floating point is used in prints.
"""
from fractions import Fraction
from math import comb
from functools import lru_cache
import sys
S=1<<48
class I:
    __slots__=('l','h')
    def __init__(self,l,h=None):self.l=l;self.h=l if h is None else h
    def __add__(a,b):
        b=C(b);return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l)
    def __sub__(a,b):return a+-C(b)
    def __rsub__(a,b):return C(b)+-a
    def __mul__(a,b):
        b=C(b);v=(a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h)
        return I(min(v)//S,-(-max(v)//S))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=C(b);assert b.l>0 or b.h<0
        if b.h<0:return (-a)/(-b)
        v=[(u*S,v) for u in (a.l,a.h) for v in (b.l,b.h)]
        return I(min(u//v for u,v in v),max(-(-u//v) for u,v in v))
    def __rtruediv__(a,b):return C(b)/a
    def sq(a):
        h=max(a.l*a.l,a.h*a.h);l=0 if a.l<=0<=a.h else min(a.l*a.l,a.h*a.h)
        return I(l//S,-(-h//S))
    def __repr__(a):return '[%.8g,%.8g]'%(a.l/S,a.h/S)

def C(x):
    if isinstance(x,I):return x
    if isinstance(x,int):return I(x*S)
    f=Fraction(x);u=f.numerator*S;d=f.denominator
    return I(u//d,-(-u//d))

def span(l,h):return I(C(l).l,C(h).h)
def minI(a,b):return I(min(a.l,b.l),min(a.h,b.h))

@lru_cache(maxsize=200000)
def exp_point(x):
    if x<0:return 1/exp_point(-x)
    assert x<=8*S
    v=I(x)/16;t=C(1);r=t
    for k in range(1,19):t=t*v/k;r=r+t
    tail=2*t*v/19 # all later ratios <=1/40
    r=I(r.l,r.h+tail.h)
    for _ in range(4):r=r.sq()
    return r

def exp(x):return I(exp_point(x.l).l,exp_point(x.h).h)

@lru_cache(maxsize=200000)
def log1p_point(x):
    assert -S<x<=2*S
    # Evaluate atanh directly for both signs rather than recursively inverting.
    if x<0:
        u=(-I(x))/(2+I(x));sign=-1
    else:
        u=I(x)/(2+I(x));sign=1
    v=u.sq();t=u;r=t
    for k in range(1,30):t=t*v;r=r+t/(2*k+1)
    tail=2*t*v/(61*(1-v));r=2*r
    rr=I(r.l,r.h+tail.h)
    return rr if sign>0 else -rr

def log1p(x):return I(log1p_point(x.l).l,log1p_point(x.h).h)

@lru_cache(maxsize=200000)
def li2_point(x):
    assert 0<=x<3*S//4
    v=I(x);t=v;r=t
    for k in range(2,33):t=t*v;r=r+t/(k*k)
    tail=t*v/(33*33*(1-v))
    return I(r.l,r.h+tail.h)

def li2(x):return I(li2_point(x.l).l,li2_point(x.h).h)

P=[C(Fraction(comb(2*k,k),2*k*k)) for k in range(1,21)]

def poly(x):
    a=C(0)
    for c in reversed(P):a=(a+c)*x
    return a

def params(b,z):
    A=minI(C('1.2275'),C('1.192')-C('.40')*b-C('.60')*b.sq()+log1p(C('.3')/z-1))
    V=C('.807')+C('.17')*b+C('.24')*b.sq()
    M=C('.353')-C('.81')*b-C('.45')*b.sq()
    return A,V,M

def phase(t,b,z):
    e=exp(-t);w=z*e;l=1/(1+w);r=1-l
    c1=b*l;c2=b/(exp(t)+z)
    ell=log1p(w); L1=log1p(-c1);L2=log1p(-c2)
    J=li2(c2)-li2(c1);D=l*L2+r*L1
    return w,l,r,c1,c2,ell,L1,L2,J,D

def H(t,b,z,V,M):
    _,l,r,c1,c2,ell,L1,L2,J,D=phase(t,b,z)
    psi=2*(1-V)*t+ell-t*r+D-M
    h=(1-V)*t.sq()+t*(ell-M)+J+psi.sq()/(4*V)
    dd=2*l+t*r*l+l*r*(L2-L1)+l.sq()*c2/(1-c2)-r.sq()*c1/(1-c1)
    hp=dd*psi/(2*V)
    return h,hp

MIN=C('0.001').h
n_param=n_t=0;deepest=0;min_margin=10*S;maxx=0;min_slope=10*S

def verify_t(b,z,V,M,cut,a,d,depth=0):
    global n_t,min_margin
    h,hp=H(I(a,d),b,z,V,M)
    if h.l+cut>MIN:
        n_t+=1;min_margin=min(min_margin,h.l+cut);return True
    if hp.l>=0:
        h,_=H(I(a),b,z,V,M)
        if h.l+cut>MIN:n_t+=1;min_margin=min(min_margin,h.l+cut);return True
    if hp.h<=0:
        h,_=H(I(d),b,z,V,M)
        if h.l+cut>MIN:n_t+=1;min_margin=min(min_margin,h.l+cut);return True
    mid=(a+d)//2
    hm,_=H(I(mid),b,z,V,M)
    rad=max(mid-a,d-mid)
    hlow=hm.l-(-(-max(abs(hp.l),abs(hp.h))*rad//S))
    if hlow+cut>MIN:
        n_t+=1;min_margin=min(min_margin,hlow+cut);return True
    if depth>=9:return False
    if hm.h+cut<=MIN:return False # this box needs finer parameter subdivision
    return verify_t(b,z,V,M,cut,a,mid,depth+1) and verify_t(b,z,V,M,cut,mid,d,depth+1)

def certify(b,z):
    global maxx,min_slope,n_param,min_margin
    A,V,M=params(b,z)
    if A.l<=0 or V.l<=0 or V.h>=S:return False
    # Preserve the exact cancellation z exp(log(.3/z)) = .3.
    a0=C('1.192')-C('.40')*b-C('.60')*b.sq()
    w=minI(z*exp(C('1.2275')),C('.3')*exp(a0))
    l=1/(1+w);r=1-l;c1=b*l
    ratio=b/z;ratio=I(ratio.l,min(ratio.h,S));c2=ratio*r
    ell=log1p(w); L1=log1p(-c1);L2=log1p(-c2)
    J=li2(c2)-li2(c1);D=l*L2+r*L1
    # The global contour restriction is proved once in main.
    xi=-2*A+ell+A*r+D
    X=exp(xi-M)
    if X.h>C('.24').l:return False
    Icut=A.sq()*l-J-A*D
    cut=Icut-(C('.823')-poly(X))/V # .823 > pi^2/12
    if cut.l<=MIN:return False
    dx=C(0)
    for k in range(20,0,-1):dx=(dx+k*P[k-1])*X
    slope=A-dx/V
    gslope=(-log1p(X-1)/2-dx)/V
    if min(slope.l,gslope.l)<=C('.01').h:return False
    if (25*(1-V)-5*M-li2(C('.3'))).l<=0 or (10*(1-V)-M).l<=0:return False
    if not verify_t(b,z,V,M,cut.l,-A.h,5*S):return False
    n_param+=1;min_margin=min(min_margin,cut.l);maxx=max(maxx,X.h);min_slope=min(min_slope,slope.l,gslope.l)
    return True

def run(b,z,depth=0):
    global deepest
    if b.l>z.h:return
    b=I(b.l,min(b.h,z.h))
    if certify(b,z):deepest=max(deepest,depth);return
    if depth>=24:raise RuntimeError(('uncertified',b,z,depth))
    if b.h-b.l>=z.h-z.l:
        m=(b.l+b.h)//2;run(I(b.l,m),z,depth+1);run(I(m,b.h),z,depth+1)
    else:
        m=(z.l+z.h)//2;run(b,I(z.l,m),depth+1);run(b,I(m,z.h),depth+1)

if __name__=='__main__':
    assert (Fraction(355,113)**2/12)<Fraction(823,1000)
    assert (C('.3')*exp(C('1.192'))).h<C('.99').l
    for i in range(300):
        b=span(Fraction(i,1000),Fraction(i+1,1000))
        a0=C('1.192')-C('.40')*b-C('.60')*b.sq()
        assert (b+(C('.3')*exp(a0)).sq()).h<C('.995').l
    print('global contour restriction: PASS',flush=True)
    start=int(sys.argv[1]) if len(sys.argv)>1 else 0
    end=int(sys.argv[2]) if len(sys.argv)>2 else 10
    for j in range(start,end):
        zl=Fraction(20+j,100);zh=zl+Fraction(1,100)
        for k in range(30):
            bl=Fraction(k,100);bh=bl+Fraction(1,100)
            if bl>zh:continue
            run(span(bl,bh),span(zl,zh))
        print('z slab',zl,zh,'param',n_param,'t',n_t,'depth',deepest,'margin',min_margin/S,'X',maxx/S,'slope',min_slope/S,flush=True)
    print('PASS',n_param,n_t,deepest, 'min margin',min_margin/S, 'max X',maxx/S,'min slope',min_slope/S)
