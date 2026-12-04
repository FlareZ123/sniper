#!/usr/bin/env python3
"""Outward interval certificate for the 39/50 quantile-grid q-SGS bound.
Three ordered shifted Gaussian profiles; adapted from Agent62's exact checker.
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

# Quantile-grid potential comparison, outward Decimal replay.
C1=I('2.4066'); C2=I('.7519'); C3=I('.5477'); NET=C1-C2-C3
S2=I('.3695'); S3=I('.96')
assert NET.l>1 and S3.l>S2.h>0
PI=16*atan(I(1)/5)-4*atan(I(1)/239)
PI2=PI.sq()/12; LOG2=I(2).log(); LOG4=2*LOG2
EPS=D('.0002'); ZBAND=I('.7','.78')

def pars(z):
    dz=z-I('.7')
    A=I('1.975')+I('.52')*dz
    a=I('.335')-I('1.28')*dz
    Y=I('1.045')+I('1.12')*dz
    M=I('.9055')+I('1.30')*dz
    return A,a,Y,M,M+S2

def mid(a):
    return I(NEAR.divide(NEAR.add(a.l,a.h),D(2)))

def P0(x):
    assert 0<=x.l<=x.h<=D('.25'),x
    r=(1+(1-4*x).sqrt())/2
    r=I(max(D('.5'),r.l),min(D(1),r.h))
    return li2(1-r)-r.log().sq()/2

def Q(x):
    assert 0<=x.l<=x.h<=D('.25'),x
    r=(1+(1-4*x).sqrt())/2
    r=I(max(D('.5'),r.l),min(D(1),r.h))
    return -r.log()

def hull(*vs):return I(min(v.l for v in vs),max(v.h for v in vs))
@lru_cache(maxsize=16384)
def Wpoint(d):
    x=I(d).exp();quad=I(d).sq()/4-PI2
    if x.h<=D('.25'):return -P0(x)
    if x.l>=D('.25'):return quad
    return hull(-P0(I(x.l,D('.25'))),quad)
@lru_cache(maxsize=16384)
def Wdpoint(d):
    x=I(d).exp();quad=I(d)/2
    if x.h<=D('.25'):return -Q(x)
    if x.l>=D('.25'):return quad
    return hull(-Q(I(x.l,D('.25'))),quad)

def W(d):
    lo=Wpoint(d.l);hi=Wpoint(d.h)
    if d.h<=0:return I(hi.l,lo.h)
    if d.l>=0:return I(lo.l,hi.h)
    return I((-PI2).l,max(lo.h,hi.h))

def Wd(d):
    lo=Wdpoint(d.l);hi=Wdpoint(d.h)
    if d.h<=(-LOG4).l:return I(hi.l,lo.h)
    if d.l>=(-LOG4).h:return I(lo.l,hi.h)
    return I((-LOG2).l,max(lo.h,hi.h))

def Wmix(d):return C1*W(d)-C2*W(d-S2)-C3*W(d-S3)
def Wdmix(d):return C1*Wd(d)-C2*Wd(d-S2)-C3*Wd(d-S3)

def phase(t,z):
    w=z*(-t).exp();l=1/(1+w);r=w/(1+w);ell=(1+w).log()
    y=2*t+ell-t*r; dd=2*l+t*r*l; iv=t.sq()*l
    return w,l,r,y,dd,iv

def cut(z):
    A,a,Y,M1,M2=pars(z);w,l,r,xi,dd,i0=phase(-A,z)
    w0=Wmix(xi-M1)
    return A,a,Y,M1,M2,w,l,r,xi,dd,i0,w0

def cover1(a,ok,maxdepth=30):
    stack=[(a,0)];n=0;deep=0
    while stack:
        t,d=stack.pop()
        if ok(t):n+=1;deep=max(deep,d);continue
        assert d<maxdepth,('fail1',t,d)
        x,y=t.split();stack.extend([(x,d+1),(y,d+1)])
    return n,deep

def cover2(z,u,ok,maxdepth=36,ratio=10):
    stack=[(z,u,0)];n=0;deep=0
    while stack:
        x,y,d=stack.pop()
        if ok(x,y):n+=1;deep=max(deep,d);continue
        assert d<maxdepth,('fail2',x,y,d)
        if x.width()*ratio>=y.width():
            v,w=x.split();stack.extend([(v,y,d+1),(w,y,d+1)])
        else:
            v,w=y.split();stack.extend([(x,v,d+1),(x,w,d+1)])
    return n,deep

# Uniform local phase bound, maximized at largest z and leftmost saddle.
A,a,Y,M1,M2=pars(I('.78'));w=I('.78')*A.exp();r=(w-1)/(w+1);k=1-r.sq();sh,ch=trig(Y/2)
assert (2+(2-A)*w).l>0
assert (2*ch-A*r).l>0
assert r.l>0

def local_ok(h):
    sl,cl=sincos_point(h.l);su,cu=sincos_point(h.h)
    sinc=I(1) if h.l==0 else sl/I(h.l)
    u=k*su.sq();uu=I(u.h)
    f=-(1-uu).log()/uu
    ang=atan(r*su/cu)/(2*I(h.h))
    return (-I('.5')+A*k*sinc.sq()*f/8+ang).h<-EPS
print('local',cover1(I(0,D('.5673')),local_ok),flush=True)

# Global right vertical estimate and monotonicity on [Y,2].
assert (I('.78')*I('.2326').exp()).h<D('.986')
assert (1/I('.78')-I('1.28')).l>0
assert ((1+I('.986'))/(1-I('.986'))).h<142
si,co=trig(I('1.4'));assert (si/co).h<6
assert (I('.335')*6/(8*I('1.4'))).h<D('.22')
assert (I('.335')*I(142).log()/I('2.8').sq()).h<D('.22')
si,co=trig(I(1));assert (si/co).h<2

# Horizontal phase decreases before u=-1.23 and is convex for u>=-1.18.
def hder_ok(z,u):
    A,a,Y,M1,M2,wA,lA,rA,xi,dd,i0,w0=cut(z)
    if u.h<(-A).l:return True
    u=I(max(u.l,(-A).l),u.h)
    sy,cy=trig(Y);w=z*(-u).exp();den=1+2*w*cy+w.sq()
    rr=(w*cy+w.sq())/den
    return (2*u+den.log()/2-u*rr-Y*w*sy/den-xi).h<0

def hconv_ok(z,u):
    A,a,Y,M1,M2=pars(z)
    if u.l>(-a).h:return True
    u=I(u.l,min(u.h,(-a).h))
    sy,cy=trig(Y);w=z*(-u).exp();ar=1+w*cy;ai=w*sy
    nr=2+(2+u)*w*cy+Y*w*sy;ni=Y*w*cy-(2+u)*w*sy
    return (nr*(ar.sq()-ai.sq())-2*ar*ai*ni).l>0
print('horizontal derivative',cover2(ZBAND,I('-2.0166','-1.23'),hder_ok),flush=True)
print('horizontal convexity',cover2(ZBAND,I('-1.18','-.2326'),hconv_ok),flush=True)

# Exact upper bound for the contour-specific penalty. The positive power
# series coefficients c_k*X^k*(C1-C2 exp(-k*S2)-C3 exp(-k*S3)) show that Pi increases
# in X and decreases in alpha. Thus optimize at scalar outer endpoints.
ER=(-S2).exp(); ER3=(-S3).exp()
def qmix(x):return C1*Q(x)-C2*Q(x*ER)-C3*Q(x*ER3)

def penalty_upper(x,alpha):
    x=I(x.h);alpha=I(alpha.l)
    if qmix(x).h<=alpha.l:return I(0)
    lo=D(0);hi=D(1)
    # In log r the objective is strictly concave, with derivative alpha-qmix(r*x).
    for _ in range(25):
        m=NEAR.divide(NEAR.add(lo,hi),D(2));q=qmix(I(m)*x)
        if q.h<alpha.l:lo=m
        elif q.l>alpha.h:hi=m
        else:break
    if lo==0:return I(0,D(10))
    # Drop dependence only on this very narrow enclosing root interval.
    val=alpha*I(hi).log()+C1*(P0(x)-P0(I(lo)*x))-C2*(P0(x*ER)-P0(I(hi)*x*ER))-C3*(P0(x*ER3)-P0(I(hi)*x*ER3))
    return I(0,max(D(0),val.h))

# Small bridge where the penalty need not vanish and D need not be convex.
def bridge_ok(z,u):
    A,a,Y,M1,M2,wA,lA,rA,xi,dd,i0,w0=cut(z)
    X=(xi-M1).exp()
    if X.h>=D('.25') or X.l<=0:return False
    w=z*(-u).exp();sy,cy=trig(Y);sh,ch=trig(Y/2);rr=(w-1)/(w+1)
    ph=u.sq()-Y.sq()+u*(1+2*w*cy+w.sq()).log()/2+Y*(Y/2+atan(rr*sh/ch))
    diff=ph-(A.sq()-A*(1+wA).log())-(u+A)*xi
    return (diff+penalty_upper(X,I('1.18'))).h<-EPS
print('horizontal bridge',cover2(ZBAND,I('-1.23','-1.18'),bridge_ok),flush=True)

def endpoint_ok(z):
    A,a,Y,M1,M2,wA,lA,rA,xi,dd,i0,w0=cut(z)
    X=(xi-M1).exp()
    if X.h>=D('.25') or X.l<=0:return False
    if (M1-LOG4-xi).l<=D('.006'):return False
    if qmix(X).h >=D('1.23'):return False
    # For y>=15 the saddle rate is <=y^2/4, and the difference
    # y^2/4-W(y) is a decreasing quadratic on this tail.
    M3=M1+S3
    Dm=C1*M1-C2*M2-C3*M3;Cm=(C1*M1.sq()-C2*M2.sq()-C3*M3.sq())/4-NET*PI2
    if ((NET-1)*15-Dm).l<=0:return False
    tail=-(NET-1)*I(15).sq()/4+Dm*15/2-Cm
    if (i0-w0-tail).l<=EPS:return False
    # At t>=8: y>=2t-t z exp(-t)>=16-8*.7 exp(-8)>15.
    assert (16-I(8)*I('.78')*I(-8).exp()).l>15
    # Real Bregman at right endpoint and normalized half-angle formula.
    u=-a;dt=A-a;w=z*a.exp();r=(w-1)/(w+1);sh,ch=trig(Y/2);th=sh/ch
    logratio=(1-rA*(1-(-dt).exp())).log()
    G=dt.sq()+u*logratio-A*dt*rA
    pen=penalty_upper(X,a)
    if (G+pen).h >=D('.62'):return False
    den=1-(1-r.sq())*sh.sq()
    vert=-Y.sq()+u*den.log()/2+Y*(Y/2+atan(r*th))
    if (G+pen+vert).h>=-EPS:return False
    return True
print('endpoint and tail',cover1(ZBAND,endpoint_ok),flush=True)

# Main reference-gap certificate via centered mean-value enclosure. All
# derivatives are valid across the two turning points because W is C^1.
def ref_F(z,t):
    A,a,Y,M1,M2,wA,lA,rA,xi,ddA,i0,w0=cut(z)
    w,l,r,y,dd,iv=phase(t,z)
    return i0-w0-iv+Wmix(y-M1)

def ref_ok(z,t):
    A,a,Y,M1,M2,wA,lA,rA,xi,ddA,i0,w0=cut(z)
    if t.h<(-A).l:return True
    t=I(max(t.l,(-A).l),t.h)
    w,l,r,y,dd,iv=phase(t,z)
    if y.h<(M1-LOG4).l:return True
    # F=I0-W(xi0)-I(t)+W(Phi'(t)); only phi' >= M1-log4 needed.
    wd0=Wdmix(xi-M1)
    wd=Wdmix(y-M1)
    xi_z=rA/z*(1+A*lA)-I('.52')*ddA
    i0_z=-A.sq()*rA*lA/z+I('.52')*A*ddA
    y_z=r/z*(1-t*l);iv_z=-t.sq()*r*l/z
    gz=i0_z-wd0*(xi_z-I('1.30'))-iv_z+wd*(y_z-I('1.30'))
    gt=(wd-t)*dd
    zm=mid(z);tm=mid(t)
    lower=ref_F(zm,tm)+gz*(z-zm)+gt*(t-tm)
    return lower.l>EPS
# Subdivide the real half-line up to 8, including both moving turning points.
print('reference',cover2(ZBAND,I('-2.0166','8'),ref_ok,maxdepth=38,ratio=10),flush=True)
print('PASS: all strict margins certified',flush=True)
