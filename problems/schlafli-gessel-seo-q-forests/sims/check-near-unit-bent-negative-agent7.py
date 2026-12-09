#!/usr/bin/env python3
"""Outward interval certificate, uniform negative-mixed bent-contour band.
Imports the interval arithmetic from the pure bent-contour certificate.
All computations are standard-library Decimal or exact integer arithmetic.
"""
from pathlib import Path
from importlib.util import spec_from_file_location, module_from_spec
from functools import lru_cache
from decimal import Decimal as D
import sys
spec=spec_from_file_location('bent', Path(__file__).with_name('check-near-unit-bent-contour-agent7.py'))
b=module_from_spec(spec); spec.loader.exec_module(b)
I,LO,HI,NE,exp,log,sin,cos,atan,PI,poly=(getattr(b,k) for k in ('I','LO','HI','NE','exp','log','sin','cos','atan','PI','poly'))
A0=I('.68'); S=sin(I('.5')).sq(); TAN=sin(I('.5'))/cos(I('.5'))
ZR=I('.3','.475'); CR=I(0,1)

def ratio(w): return 1-1/(1+w)
def rangle(w): return 1-2/(1+w)
def logquot(x):
    # -log(1-x)/x is increasing for 0<=x<1.
    if x.l<0 or x.h>=1: raise ValueError('logquot range')
    def at(y): return I(1) if not y else -log(1-I(y))/I(y)
    return I(at(x.l).l,at(x.h).h)

HS=[]
for j in range(8):
    h0=I(j)/16; h1=I(j+1)/16
    sinc2=I(1) if j==0 else (sin(h0)/h0).sq()
    HS.append((h1,sinc2,sin(h1).sq(),sin(h1)/cos(h1)))

@lru_cache(maxsize=131072)
def li2point(x):
    assert 0<=x<1
    a=I(x)
    if x==0: return I(0)
    if x>D('.5'):
        return PI.sq()/6-log(a)*log(1-a)-li2(1-a)
    v=I(0); power=I(1)
    for k in range(1,37):
        power*=a; v+=power/(k*k)
    tail=power*a/(37*37*(1-a))
    return v+I(0,tail.h)
def li2(a):
    if a.l<0 or a.h>=1: raise ValueError('dilog range')
    return I(li2point(a.l).l,li2point(a.h).h)

# Forward interval differentiation for centered mean-value enclosures.
# The gradient is evaluated on the whole box; the function value is
# evaluated at its midpoint. This preserves cancellation in cutoff bounds.
class AD:
    __slots__=('v','g')
    def __init__(self,v,g): self.v,self.g=I(v),tuple(g)
    def lift(self,x): return x if isinstance(x,AD) else AD(x,(I(0),)*len(self.g))
    def __add__(a,b):
        b=a.lift(b); return AD(a.v+b.v,[x+y for x,y in zip(a.g,b.g)])
    __radd__=__add__
    def __neg__(a):return AD(-a.v,[-x for x in a.g])
    def __sub__(a,b):return a+-a.lift(b)
    def __rsub__(a,b):return a.lift(b)+-a
    def __mul__(a,b):
        b=a.lift(b);return AD(a.v*b.v,[x*b.v+a.v*y for x,y in zip(a.g,b.g)])
    __rmul__=__mul__
    def __truediv__(a,b):
        b=a.lift(b);v=a.v/b.v;return AD(v,[(x-v*y)/b.v for x,y in zip(a.g,b.g)])
    def __rtruediv__(a,b):return a.lift(b)/a
    def sq(a):return AD(a.v.sq(),[2*a.v*x for x in a.g])

def ae(a):
    v=exp(a.v);return AD(v,[v*x for x in a.g])
def al(a):return AD(log(a.v),[x/a.v for x in a.g])
def at(a):return AD(atan(a.v),[x/(1+a.v.sq()) for x in a.g])
def ad2(a):return AD(li2(a.v),[logquot(a.v)*x for x in a.g])
def apoly(a):
    y=a.lift(0)
    for k in range(20,0,-1): y=y*a+b.COEFF[k-1]
    return a*y

def ad_param(z,c):
    B=z*c; A=2-B*'.8'; V=z*'-.23'+'.827'+B*'.16'+B.sq()*'.04'; M=z*'.652'+'.245'-B*'.75'-B.sq()*'.28'
    wA=z*ae(A); RA=1-1/(1+wA); LA=al(1+wA)
    return B,A,V,M,wA,RA,LA

def ad_cut(z,c,p):
    B,A,V,M,wA,RA,LA=p;l=1-RA; C1=B*l;C2=c*RA
    J=ad2(C2)-ad2(C1);Jp=l*al(1-C2)+RA*al(1-C1)
    xi=-2*A+LA+A*RA+Jp
    II=A.sq()*l-J-A*Jp;X=ae(xi-M)
    Ccut=II-(X.lift('.823')-apoly(X))/V
    left=(al(X).sq()/4-X.lift('.823')+apoly(X))/V
    t0=z*'.2'+'.825'-B*'.15';w=z*ae(-t0);l=1/(1+w);r=1-l
    J0=ad2(c*r)-ad2(B*l);Jp0=l*al(1-c*r)+r*al(1-B*l)
    F=(1-V)*t0.sq()+t0*(al(1+w)-M)+J0
    psi=2*(1-V)*t0+al(1+w)-t0*r+Jp0-M
    Fbound=F-psi.sq()/'.2'+Ccut
    return X,Ccut,left,Fbound

def ad_right(z,c,p):
    B,A,V,M,wA,RA,LA=p; d=A-'.68'; u=d-A
    bg=d.sq()+u*al(1-RA*(1-ae(-d)))-A*d*RA+B*d.sq()*'.3'
    gap=1/(1+z*ae(A.lift('.68')))-A.lift('.68')*'.14'-bg
    return bg,gap

def ad_horiz(z,c,x):
    B,A,V,M,wA,RA,LA=ad_param(z,c); d=(A-'.68')*x; u=d-A;w=wA*ae(-d);r=1-2/(1+w);k=1-r.sq()
    return d.sq()+u*al(1-RA*(1-ae(-d)))-A*d*RA-'.5'+u*al(1-k*S)/2+at(r*TAN)+B*d.sq()*'.3'

def centered(fn,box):
    n=len(box)
    def args(xs):return [AD(x,[I(int(i==j)) for j in range(n)]) for i,x in enumerate(xs)]
    full=fn(*args(box)); point=fn(*args(tuple(I(x.mid()) for x in box)))
    scalar=isinstance(full,AD)
    if scalar:full,point=(full,),(point,)
    result=[]
    for f,m in zip(full,point):
        val=m.v
        for x,g in zip(box,f.g):val+=g*(x-I(x.mid()))
        result.append(I(max(val.l,f.v.l),min(val.h,f.v.h)))
    return result[0] if scalar else tuple(result)

def param(z,c):
    B=z*c; A=2-I('.8')*B; V=I('.827')-I('.23')*z+I('.16')*B+I('.04')*B.sq(); M=I('.245')+I('.652')*z-I('.75')*B-I('.28')*B.sq()
    wA=z*exp(A); RA=ratio(wA); LA=log(1+wA)
    return B,A,V,M,wA,RA,LA

def mixed_u(z,c,w,N):
    # Upper bound on normalized mixed vertical variation, uniformly w'<=w
    # (provided w<=2+sqrt(3)); pair each factor and integrate in d=B*tau.
    # k_b-k_a divided by d, multiplied by B, has the expression below.
    total=D(0)
    ww=w.sq()-z; zz=1-z
    for j in range(N):
        tau=I(LO.divide(D(j),D(N)),HI.divide(D(j+1),D(N)))
        v=1-c*tau
        v=I(max(D(0),v.l),min(D(1),v.h))
        k=4*w*c*(1+z*v)*(ww*v-zz)/((1+w*v).sq()*(zz+z*v+w).sq())
        upper=HI.multiply(k.h,D('1.30') if k.h>=0 else D('.919'))
        total=HI.add(total,upper)
    return I(max(D(0),HI.divide(total,D(8*N))))

def local_test(z,c,p,U):
    B,A,V,M,w,RA,LA=p; r=rangle(w); k=1-r.sq()
    if r.l<0 or r.h>1 or k.l<=0: return False
    for h,sinc,ss,tan in HS:
        bound=-I('.5')+A*k*sinc*logquot(k*ss)/8+atan(r*tan)/(2*h)+U
        if bound.h>=D('-.004'): return False
    return True

def pure_breg(p,d):
    B,A,V,M,wA,RA,LA=p; u=d-A
    return d.sq()+u*log(1-RA*(1-exp(-d)))-A*d*RA

def horiz(z,c,p,U,x):
    B,A,V,M,wA,RA,LA=p; d=(A-A0)*x; u=d-A; w=wA*exp(-d); r=rangle(w)
    # y=1: pure tangent gap plus mixed real gap <=.3 B d^2,
    # and mixed vertical <=U. Stable log ratio in pure_breg.
    k=1-r.sq(); dd=1-k*S
    return pure_breg(p,d)-I('.5')+u*log(dd)/2+atan(r*TAN)+I('.3')*B*d.sq()+U

def right_test(z,c,p):
    B,A,V,M,wA,RA,LA=p; d=A-A0
    bg=pure_breg(p,d)+I('.3')*B*d.sq()
    # y in [1,1.5]: theta/y<=w/(1+w), E/y^2<=.14.
    return bg.h<D('.45') and (1/(1+z*exp(A0))-A0*I('.14')-bg).l>D('.02')

def realparts(z,c,p,t):
    B,A,V,M,wA,RA,LA=p; w=z*exp(-t); l=1/(1+w); r=1-l
    C1=B*l; C2=c*r
    J=li2(C2)-li2(C1)
    l1=log(1-C1); l2=log(1-C2)
    Jp=l*l2+r*l1
    d=2*t+log(1+w)-t*r+Jp
    Jpp=l*r*(l2-l1)+l.sq()*C2/(1-C2)-r.sq()*C1/(1-C1)
    phi2=2*l+t*r*l+Jpp
    return l,J,Jp,d,phi2

def cutoff(z,c,p):
    B,A,V,M,wA,RA,LA=p
    # Use exact cutoff wA, not recomputed exp(t).
    l=1-RA; C1=B*l; C2=c*RA
    J=li2(C2)-li2(C1); Jp=l*log(1-C2)+RA*log(1-C1)
    xi=-2*A+LA+A*RA+Jp
    II=A.sq()*l-J-A*Jp
    X=exp(xi-M); Ccut=II-(I('.823')-poly(X))/V
    return X,Ccut

def cutoff_test(p,X,Ccut):
    B,A,V,M,*_=p
    return (0<V.l and V.h<1 and X.h<D('.24') and Ccut.l>D('.005') and
           (A0-poly(X,True)/V).l>D('.01') and ((-log(X)/2-poly(X,True))/V).l>D('.1'))

def psi_parts(z,c,p,t,need_phi2=False):
    B,A,V,M,*_=p; w=z*exp(-t); l=1/(1+w); r=1-l
    C1=B*l; C2=c*r
    l1=log(1-C1); l2=log(1-C2)
    Jp=l*l2+r*l1
    psi=2*(1-V)*t+log(1+w)-t*r+Jp-M
    if not need_phi2: return psi
    Jpp=l*r*(l2-l1)+l.sq()*C2/(1-C2)-r.sq()*C1/(1-C1)
    return 2*l+t*r*l+Jpp-2*V

def reference_test(z,c,p,cut,refs):
    B,A,V,M,*_=p; X,Ccut=cut
    # H' has the sign of psi = Phi' - M - 2 V t (Phi''>0).
    # On [-A,-.4], psi decreases, so H takes its minimum at an endpoint.
    w=z*exp(I('.4')); l=1/(1+w); r=1-l
    if (2*l-I('.4')*r*l+I('.6')*B-2*V).h>=0: return False
    # On [-.4,.4] psi is negative. Use intervals with exact endpoints.
    for j in range(16):
        t=I(LO.divide(D(j-8),D(20)),HI.divide(D(j-7),D(20)))
        if psi_parts(z,c,p,t).h>=0:return False
    # On [.4,1.4] certify strong convexity of F = Phi - V t^2 - M t.
    for j in range(20):
        t=I(LO.divide(D(j+8),D(20)),HI.divide(D(j+9),D(20)))
        if psi_parts(z,c,p,t,True).l<=D('.1'):return False
    # For t>=1.4, w<=z e^-1.4; log difference and C2 term in J'' are nonnegative.
    w=z*exp(I('-1.4')); l=1/(1+w); r=1-l
    if (2*l+I('1.4')*r*l-r.sq()*B/(1-B)-2*V).l<=D('.1'):return False
    # Thus global minimum of H on [-A,infinity) is bounded by the
    # smaller of H(-A) and the minimum of strongly convex F on [.4,infinity).
    left,Fbound=refs
    return left.l>D('.002') and Fbound.l>D('.002')


def one_dim(test,maxdepth=12):
    stack=[(I(0,1),0)]; n=0
    while stack:
        x,d=stack.pop()
        if test(x): n+=1; continue
        if d>=maxdepth: return None
        for xx in x.split(): stack.append((xx,d+1))
    return n

def cert(z,c):
    try:
        p=param(z,c)
        B,A,V,M,wA,RA,LA=p
        if wA.h>=D('3.6') or wA.l<=1:return None
        if not right_test(z,c,p):
            bg,gap=centered(lambda zz,cc:ad_right(zz,cc,ad_param(zz,cc)),(z,c))
            if bg.h>=D('.45') or gap.l<=D('.02'):return None
        X,Ccut,left,Fbound=centered(lambda zz,cc:ad_cut(zz,cc,ad_param(zz,cc)),(z,c))
        cut=(X,Ccut)
        if not cutoff_test(p,*cut): return None
        if not reference_test(z,c,p,cut,(left,Fbound)):return None
        # First certify local gap; increasing quadrature count is cheaper
        # than splitting parameters once their widths are already small.
        U=None
        for N in (32,64,128,256):
            v=mixed_u(z,c,wA,N)
            if local_test(z,c,p,v): U=v; break
        if U is None: return None
        # Limit the inner splits to avoid excessive refinement for a wide
        # parameter rectangle; the outer cover then splits that rectangle.
        def horizontal_ok(x):
            if horiz(z,c,p,U,x).h<D('-.004'):return True
            return (centered(ad_horiz,(z,c,x))+U).h<D('-.004')
        nh=one_dim(horizontal_ok,8)
        if nh is None: return None
        return nh,36
    except (ValueError,AssertionError): return None

if __name__=='__main__':
    assert S.h<D('.23') and (4*S).l>D('.919') and (1/(1-S)).h<D('1.30')
    assert (I('.475')*exp(I(2))).h<D('3.6')
    assert I('3.6').h<D('3.7') and I('1.7').sq().h<3 # 3.6<2+sqrt(3)
    assert (I('.475')*exp(A0)).h<D('.94')
    assert (-log(cos(I('.75')))/I('1.5').sq()).h<D('.14')
    assert (-log(cos(I('1.2')))/I('2.4').sq()).h<D('.18')
    assert ((I('.5')-A0*I('.18'))*I('2.25')).l>D('.46')
    assert (I('.5')*I('2.4').sq()-A0*log(I('1.94')/I('.06'))).l>D('.46')
    assert (PI.sq()/12).h<D('.823')
    # Parameter cover can be distributed by fixed z slabs.
    nslab=int(sys.argv[1]) if len(sys.argv)>1 else 1
    j0=int(sys.argv[2]) if len(sys.argv)>2 else 0
    j1=int(sys.argv[3]) if len(sys.argv)>3 else nslab
    # Exact decimal endpoints; nslab must be power of 2 (or 1).
    assert nslab>0 and nslab&(nslab-1)==0 and 0<=j0<j1<=nslab
    nt=nh=nr=0; maxdepth=0
    for j in range(j0,j1):
        z0=NE.add(ZR.l,NE.divide(NE.multiply(ZR.width(),D(j)),D(nslab)))
        z1=NE.add(ZR.l,NE.divide(NE.multiply(ZR.width(),D(j+1)),D(nslab)))
        stack=[(I(z0,z1),CR,0)]
        while stack:
            z,c,d=stack.pop()
            v=cert(z,c)
            if v is not None:
                nt+=1; nh+=v[0]; nr+=v[1]; maxdepth=max(maxdepth,d)
                if nt%1000==0: print('progress',j,nt,nh,nr,flush=True)
                continue
            assert d<36,(z,c,d)
            if NE.multiply(z.width(),D(6))>=c.width():
                for zz in z.split():stack.append((zz,c,d+1))
            else:
                for cc in c.split():stack.append((z,cc,d+1))
        print('slab',j,'cumulative',nt,nh,nr,'depth',maxdepth,flush=True)
    print('PASS',nslab,j0,j1,nt,nh,nr,maxdepth,flush=True)
