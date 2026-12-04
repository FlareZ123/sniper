#!/usr/bin/env python3
"""Outward interval certificate for the 11/20 near-unit q-SGS bound.
Python 3 standard library only. Every accepted interval is closed.
"""
from decimal import Decimal as D, Context, ROUND_FLOOR, ROUND_CEILING, ROUND_HALF_EVEN, getcontext
from functools import lru_cache

getcontext().prec=100  # exact raw signs, absolute values, and small integer products
LO=Context(prec=40,rounding=ROUND_FLOOR)
HI=Context(prec=40,rounding=ROUND_CEILING)
NEAR=Context(prec=40,rounding=ROUND_HALF_EVEN)
Z=D(0); O=D(1)
class I:
    __slots__=('l','h')
    def __init__(self,l,h=None):
        if isinstance(l,I): self.l,self.h=l.l,l.h;return
        self.l=D(l);self.h=self.l if h is None else D(h)
        assert self.l<=self.h
    def __add__(a,b):
        b=I(b);return I(LO.add(a.l,b.l),HI.add(a.h,b.h))
    __radd__=__add__
    def __neg__(a):return I(a.h.copy_negate(),a.l.copy_negate())
    def __sub__(a,b):return a+-I(b)
    def __rsub__(a,b):return I(b)+-a
    def __mul__(a,b):
        b=I(b);p=(a.l,a.h);q=(b.l,b.h)
        return I(min(LO.multiply(x,y) for x in p for y in q),max(HI.multiply(x,y) for x in p for y in q))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=I(b);assert b.l*b.h>0,(a,b)
        return a*I(LO.divide(O,b.h),HI.divide(O,b.l))
    def __rtruediv__(a,b):return I(b)/a
    def sq(a):
        l=Z if a.l<=0<=a.h else min(LO.multiply(a.l,a.l),LO.multiply(a.h,a.h))
        return I(l,max(HI.multiply(a.l,a.l),HI.multiply(a.h,a.h)))
    def __repr__(a):return f'[{a.l},{a.h}]'
    def exp(a):return I(LO.next_minus(NEAR.exp(a.l)),HI.next_plus(NEAR.exp(a.h)))
    def log(a):
        assert a.l>0,a
        return I(LO.next_minus(NEAR.ln(a.l)),HI.next_plus(NEAR.ln(a.h)))
    def sqrt(a):
        assert a.l>=0,a
        return I(max(Z,LO.next_minus(NEAR.sqrt(a.l))),HI.next_plus(NEAR.sqrt(a.h)))
    def abs(a):return I(Z if a.l<=0<=a.h else min(abs(a.l),abs(a.h)),max(abs(a.l),abs(a.h)))
    def split(a):
        # The rounded midpoint is used as a common endpoint. Coverage is exact.
        mid=NEAR.divide(NEAR.add(a.l,a.h),D(2));assert a.l<mid<a.h
        return I(a.l,mid),I(mid,a.h)
    def width(a):return HI.subtract(a.h,a.l)

def pt(x):return I(x)
@lru_cache(maxsize=8192)
def sincos_point(x):
    # Alternating Taylor terms; |x|<=1.4 so terms decrease after the first.
    a=I(x);a2=a.sq();s=a;c=I(1);u=a;v=I(1)
    for k in range(1,21):
        u=-u*a2/((2*k)*(2*k+1)); v=-v*a2/((2*k-1)*(2*k));s+=u;c+=v
    e=u.abs()*a2/(42*43);f=v.abs()*a2/(41*42)
    return s+I(-e.h,e.h),c+I(-f.h,f.h)

def trig(a):
    # Only use on [0,1.4]. Sin increases, cos decreases there.
    assert 0<=a.l<=a.h<=D('1.4')
    sl,cl=sincos_point(a.l);sh,ch=sincos_point(a.h)
    return I(sl.l,sh.h),I(ch.l,cl.h)

def atan_point(x):
    # |x|<=.6, alternating series. At Machin arguments as well.
    assert abs(x)<=D('.6')
    a=I(x);a2=a.sq();v=a;s=v
    for k in range(1,41):v=-v*a2;s+=v/(2*k+1)
    e=v.abs()*a2/83
    return s+I(-e.h,e.h)

def atan(a):return I(atan_point(a.l).l,atan_point(a.h).h)

def li2(a):
    assert 0<=a.l<=a.h<=D('.5'),a
    s=I(0)
    for k in range(40,0,-1):s=(s+I(1)/(k*k))*a
    # All terms positive. Bound the omitted tail by a_h^41/(41^2(1-a_h)).
    v=I(1)
    for _ in range(41):v*=I(a.h)
    e=v/(41*41*(I(1)-I(a.h)))
    return s+I(0,e.h)

def P(x):
    assert 0<x.l<=x.h<D('.25'),x
    r=(1+(1-4*x).sqrt())/2
    return li2(1-r)-r.log().sq()/2

def parameters(z):
    A=I('2.08')+I('3.22')*(z-I('.5'))
    a=I('.58');Y=I('.855');V=I('.705')-I('.05')*(z-I('.5'));M=I('.574')+I('.65')*(z-I('.5'))
    return A,a,Y,V,M

def phase(t,z):
    w=z*(-t).exp();r=w/(1+w);ell=(1+w).log()
    return t.sq()+t*ell,2*t+ell-t*r

PI_UP=I('.822468'); EPS=D('.0001')
# Decimal operators used only for ordering/exact small input constants; all
# arithmetic bounding real quantities is performed by I.
pi=16*atan(I(1)/5)-4*atan(I(1)/239)
assert pi.l>D('3.14') and pi.h<D('3.141593')
assert (I('3.141593').sq()/12).h<PI_UP.l

# Global right vertical estimate and its monotonicity on [Y,2].
a=I('.58');Y=I('.855');sy,cy=trig(Y);sh,ch=trig(Y/2);th=sh/ch
wmax=I('.55')*a.exp();assert wmax.h<D('.983')
s,c=trig(I('1.4'));assert (s/c).h<6
assert (a*6/(8*I('1.4'))).h<D('.36')
assert (a*((I(1)+I('.983'))/(1-I('.983'))).log()/I('2.8').sq()).h<D('.36')
s,c=trig(I(1));assert (s/c).h<2

# Real convexity; monotonic local expression in A and r.
A,_,_,V,M=parameters(I('.55'));w=I('.55')*A.exp();r=(w-1)/(w+1);k=1-r.sq()
assert (2+(2-A)*w).l>0
assert (2*ch-A*r).l>0 # sufficient for 2 h cos h - A r sin h > 0
assert r.l>0

# At fixed z=.55 the maximum local vertical normalized gap bounds every z.
# Monotonicity of sinc, f(v)=-log(1-v)/v and atan(r tan h)/h gives the enclosure.
def local_ok(h):
    sl,cl=sincos_point(h.l);su,cu=sincos_point(h.h)
    sinc=I(1) if h.l==0 else sl/I(h.l)
    u=k*su.sq()
    # u>0 for nondegenerate h; monotone f, evaluate at upper endpoint only.
    uu=I(u.h);f=-(1-uu).log()/uu
    ang=atan(r*su/cu)/(2*I(h.h))
    upper=-I('.5')+A*k*sinc.sq()*f/8+ang
    return upper.h < -EPS

def cover1(a,ok,maxdepth=30):
    stack=[(a,0)];n=0;deep=0
    while stack:
        t,d=stack.pop()
        if ok(t):n+=1;deep=max(deep,d);continue
        assert d<maxdepth,('fail1',t,d)
        x,y=t.split();stack.extend([(x,d+1),(y,d+1)])
    return n,deep
print('local',cover1(I(0,D('.4275')),local_ok),flush=True)

# Verify D_h'(u)<0 on [-A,-1.6] and Re Phi''>0 on [-1.6,-a].
# The first region has Pi(-u)=0; on the second, both D_h and Pi(-u) are convex.
def cover2(z,u,ok,maxdepth=36):
    stack=[(z,u,0)];n=0;deep=0
    while stack:
        x,y,d=stack.pop()
        if ok(x,y):n+=1;deep=max(deep,d);continue
        assert d<maxdepth,('fail2',x,y,d)
        if x.width()*20>=y.width():
            v,w=x.split();stack.extend([(v,y,d+1),(w,y,d+1)])
        else:
            v,w=y.split();stack.extend([(x,v,d+1),(x,w,d+1)])
    return n,deep

def hder_ok(z,u):
    A,a,Y,V,M=parameters(z)
    if u.h<(-A).l:return True # outside the required domain
    u=I(max(u.l,(-A).l),u.h)
    w=z*(-u).exp();den=1+2*w*cy+w.sq()
    rr=(w*cy+w.sq())/den
    _,xi=phase(-A,z)
    der=2*u+den.log()/2-u*rr-Y*w*sy/den-xi
    return der.h<0

def hconv_ok(z,u):
    A,a,Y,V,M=parameters(z)
    w=z*(-u).exp();ar=1+w*cy;ai=w*sy
    nr=2+(2+u)*w*cy+Y*w*sy
    ni=Y*w*cy-(2+u)*w*sy
    # denominator (ar^2+ai^2)^2 positive; sign of numerator suffices
    return (nr*(ar.sq()-ai.sq())-2*ar*ai*ni).l>0

zband=I('.5','.55')
print('horizontal derivative',cover2(zband,I('-2.241','-1.6'),hder_ok),flush=True)
print('horizontal convexity',cover2(zband,I('-1.6','-.58'),hconv_ok),flush=True)
assert (I('1.6')*I('.7025')).l>I(2).log().h

# Reference H(t)=Phi-t Phi'+(Phi'-M)^2/(4V).
# H'=Phi'' psi/(2V), psi=Phi'-M-2Vt.
# For t<=0, psi'<0 since Phi''<=2/(1+z)<=4/3<2V.
# For 0<=t<=.5 verify psi<0. For t>=.5, psi'>.08, so the
# strongly convex F=Phi-Vt^2-Mt gives H>=F(t0)-psi(t0)^2/.16.
assert (2/(1+I('.55')*I('-.5').exp())-2*I('.705')).l>D('.08')
assert (2*I('.7025')-I(4)/3).l>0

def psi_ok(z,t):
    A,a,Y,V,M=parameters(z);_,d=phase(t,z)
    return (d-M-2*V*t).h<0
print('reference psi',cover2(zband,I(0,'.5'),psi_ok),flush=True)

# At X<.25 the function log(X)^2/4-pi^2/12+P(X) decreases to zero.
# Certify its positive value at X=.249; division by V<1 only increases it.
x=I('.249');assert (x.log().sq()/4-PI_UP+P(x)).l>EPS

# For each z certify remaining endpoint, cutoff and reference inequalities.
# At alpha=a the penalty maximum occurs at xc=e^(-aV)(1-e^(-aV)).
# Here it is strictly below X0 over the entire z band, so no case split.
def check_z(z):
    A,a,Y,V,M=parameters(z)
    wA=z*A.exp();lA=(1+wA).log();rA=wA/(1+wA)
    xi=-2*A+lA+A*rA;X=(xi-M).exp()
    if X.h>=D('.249') or X.l<=0:return False
    PX=P(X);C=A.sq()/(1+wA)-(PI_UP-PX)/V
    if C.l<=EPS:return False
    t0=I('.926')+I('1.28')*(z-I('.5'))
    f,d=phase(t0,z);F=f-V*t0.sq()-M*t0;psi=d-M-2*V*t0
    if (F-psi.sq()/I('.16')+C).l<=EPS:return False
    # Real Bregman at right endpoint u=-a using stable exact cancellation.
    u=-a;dt=A-a;w=z*a.exp();r=(w-1)/(w+1)
    logratio=(1-rA*(1-(-dt).exp())).log()
    G=dt.sq()+u*logratio-A*dt*rA
    e=(-a*V).exp();xc=e*(1-e)
    if xc.h>=X.l or xc.l<=0:return False
    # Pi(a) = a log(xc/X) + (P(X)-P(xc))/V.
    pen=a*(xc/X).log()+(PX-P(xc))/V
    if (G+pen).h>=D('.35'):return False
    den=1-(1-r.sq())*sh.sq()
    vert=-Y.sq()+u*den.log()/2+Y*(Y/2+atan(r*th))
    if (G+pen+vert).h>=-EPS:return False
    return True
print('endpoint and reference',cover1(zband,check_z),flush=True)
print('PASS: all strict margins at least 1e-4 where stated',flush=True)
