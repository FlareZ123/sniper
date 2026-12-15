#!/usr/bin/env python3
"""Exact interval / integer DP certificate for MO277067 unrestricted optimum.
All inequalities use rational arithmetic or bounded int64 max-plus operations.
The geometric reduction and local matching-family argument are in the manuscript.
"""
from fractions import Fraction as Q
from math import isqrt, factorial
from functools import lru_cache
import numpy as np

S=10**24
W=10**12
L=Q(183,1000); H=Q(212,1000)
THRESH=Q('4.1503796')
TARGET=int(THRESH*W)
NEG=-10**18

def floorq(q): return q.numerator//q.denominator
def ceilq(q): return -floorq(-q)
def ceildiv(n,d):return -((-n)//d)
class I:
    __slots__=('l','u')
    def __init__(self,x=0,y=None):
        if isinstance(x,I): self.l,self.u=x.l,x.u;return
        self.l=floorq(Q(x)*S); self.u=ceilq(Q(x if y is None else y)*S)
        assert self.l<=self.u
    @classmethod
    def raw(cls,l,u):
        assert l<=u
        a=object.__new__(cls);a.l=l;a.u=u;return a
    def __add__(self,b):
        b=I(b);return I.raw(self.l+b.l,self.u+b.u)
    __radd__=__add__
    def __neg__(self):return I.raw(-self.u,-self.l)
    def __sub__(self,b):return self+-I(b)
    def __rsub__(self,b):return I(b)+-self
    def __mul__(self,b):
        b=I(b);a=[x*y for x in (self.l,self.u) for y in (b.l,b.u)]
        return I.raw(min(a)//S,ceildiv(max(a),S))
    __rmul__=__mul__
    def __truediv__(self,b):
        b=I(b);assert b.l*b.u>0
        a=[Q(x*S,y) for x in (self.l,self.u) for y in (b.l,b.u)]
        return I.raw(floorq(min(a)),ceilq(max(a)))
    def __rtruediv__(self,b):return I(b)/self
    def square(self):
        a,b=self.l,self.u
        return I.raw(0 if a<=0<=b else min(a*a,b*b)//S,ceildiv(max(a*a,b*b),S))
    def sqrt(self):
        assert self.l>=0
        return I.raw(isqrt(self.l*S),isqrt(self.u*S)+1)
    def lo(self):return Q(self.l,S)
    def hi(self):return Q(self.u,S)
    def __repr__(self):return f'[{self.lo()},{self.hi()}]'

# Normalize logarithms to [1,2], then use atanh series |z|<=1/3.
NLOG=32
LOGTAIL=2*Q(1,3)**(2*NLOG+1)/((2*NLOG+1)*(1-Q(1,9)))
def log_unit(x):
    assert 1<=x<=2
    z=I((x-1)/(x+1));z2=z.square();v=z;acc=I(0)
    for n in range(NLOG):
        acc+=v/(2*n+1);v*=z2
    return 2*acc+I(0,LOGTAIL)
LOG2=log_unit(Q(2))
@lru_cache(None)
def neglog(u):
    assert 0<u<=1
    if u==1:return I(0)
    x=u;n=0
    while x<1:x*=2;n+=1
    return n*LOG2-log_unit(x)

NEXP=50
EXPTAIL=Q(3**(NEXP+1),factorial(NEXP+1))/(1-Q(3,NEXP+2))
def exppos(z):
    # z encloses a nonnegative argument <=3; lower rounding may be tiny negative
    assert z.l>=0 and z.hi()<=3,z
    v=I(1);acc=v
    for n in range(1,NEXP+1):
        v=v*z/n;acc+=v
    return acc+I(0,EXPTAIL)
def hyper(nu,T):
    if nu.u==0 or T.u==0:return I(0),I(1)
    z=nu*T
    z=I.raw(max(0,z.l),z.u)
    e=exppos(z);inv=1/e
    # tanh z = (e^2-1)/(e^2+1), monotonicity via endpoints.
    e2=e.square();v=I.raw(max(0,e2.l),e2.u)
    tl=(Q(v.l,S)-1)/(Q(v.l,S)+1)
    tu=(Q(v.u,S)-1)/(Q(v.u,S)+1)
    tanh=I(max(Q(0),tl),min(Q(1),tu))
    return tanh,(e+inv)/2

def nu_of(k):
    if isinstance(k,Q):k=I(k)
    a=I(Q(1,4))-1/k
    assert a.u>=0
    a=I.raw(max(0,a.l),a.u)
    if a.u==0:return I(0)
    return a.sqrt()

@lru_cache(None)
def point(k,u):
    # returns phi upper interval, g interval, tanh interval, T (None at zero)
    nu=nu_of(k)
    if u==0:return I(0),I(0),I(1) if k>4 else I(0),None
    T=neglog(u);tv,ch=hyper(nu,T)
    g=I(u).sqrt()/ch
    phi=(1-I(k)/4)*u+I(u*u/2)+I(u*u*u/(3*k))-I(k)*nu*u*tv
    return phi,g,tv,T

LAM=[Q(x) for x in ['4','4.01','4.025','4.05','4.1','4.15','4.2','4.25','4.3','4.35','4.4','4.45','4.488','4.55','4.6','4.7','4.8','4.9','5','5.25','5.5','6','6.5','7','8','10']]

def matrices(k,den,mn,mx):
    # Bins [i/den,(i+1)/den], mn<=i<=mx. phi max at interval endpoints;
    # pair penalty min via separated endpoint intervals and monotonicity.
    ed=[Q(i,den) for i in range(mn,mx+2)]
    pts=[point(k,u) for u in ed]
    N=len(ed)-1
    phi=[max(pts[i][0].u,pts[i+1][0].u) for i in range(N)]
    gl=[p[1].l for p in pts];gu=[p[1].u for p in pts];tv=[p[2].u for p in pts]
    TL=[None if p[3] is None else p[3].u for p in pts]
    nu=nu_of(k).l;kl=I(k).l
    a=np.empty((N,N),dtype=np.int64);b=np.empty((N,N),dtype=np.int64)
    for i in range(N):
        for j in range(i,N):
            v=ceildiv(phi[i]+phi[j],2)
            dg=max(0,gl[j]-gu[i+1],gl[i]-gu[j+1])
            if dg==0:pa=0
            else:
                if k==4:
                    kap=0 if TL[i] is None or TL[j] is None else S*S//(TL[i]+TL[j])
                else:
                    assert tv[i]+tv[j]>0
                    kap=nu*S//(tv[i]+tv[j])
                pa=kl*kap*dg*dg//(S**3)
            du=max(Q(0),ed[j]-ed[i+1],ed[i]-ed[j+1])
            c=Q(1,2)+k/(4*(ed[i+1]+ed[j+1]))+(ed[i]+ed[j])/(4*k)
            pb=floorq(c*du*du*S)
            aa=ceildiv((v-pa)*W,S);bb=ceildiv((v-pb)*W,S)
            assert abs(aa)<10**15 and abs(bb)<10**15
            a[i,j]=a[j,i]=aa;b[i,j]=b[j,i]=bb
    return a,b

def upper(a,b,i,j,k):
    # Fix vertex0 in min bin i (color-preserving cycle symmetry), track whether max bin j seen.
    kw=ceilq(k*W)
    if i==j:return kw+4*(int(a[i,i])+int(b[i,i]))
    a=a[i:j+1,i:j+1];b=b[i:j+1,i:j+1];n=j-i+1
    p=np.full((2,n),NEG,dtype=np.int64);p[0,0]=0
    for step in range(7):
        M=a if step%2==0 else b
        q=np.max(p[:,:,None]+M[None,:,:],axis=1)
        q[1,-1]=max(q[0,-1],q[1,-1]);q[0,-1]=NEG
        p=q
    val=kw+int(np.max(p[1,:]+b[:,0]))
    # Any sentinel-derived path stays below -9.9e17; valid paths in +/-8e15.
    assert abs(val)<10**16
    return val

def outside_certificate():
    den=100;pairs={(i,j) for i in range(den) for j in range(i,den)}
    for level in range(3):
        local={(i,j) for i,j in pairs if Q(i,den)>=L and Q(j+1,den)<=H}
        pairs-=local
        if not pairs:
            print('PASS: outside local cube exhausted at denominator',den);return
        mn=min(i for i,j in pairs);mx=max(j for i,j in pairs)
        nstart=len(pairs)
        for k in LAM:
            if not pairs:break
            a,b=matrices(k,den,mn,mx)
            pairs={(i,j) for i,j in pairs if upper(a,b,i-mn,j-mn,k)>=TARGET}
        print('den',den,'tested',nstart,'local',len(local),'unresolved',len(pairs),flush=True)
        if not pairs:
            print('PASS: every nonlocal min/max class strictly below symmetric lower bound');return
        pairs={(4*i+x,4*j+y) for i,j in pairs for x in range(4) for y in range(4) if 4*i+x<=4*j+y}
        den*=4
    # At last level any residual classes must be within local cube (normally none).
    assert all(Q(i,den)>=L and Q(j+1,den)<=H for i,j in pairs),(den,len(pairs),min(i for i,j in pairs),max(j for i,j in pairs))
    print('PASS: all residual min/max classes within local cube')

def local_certificate():
    # On each lambda subinterval, rigorous lower a,b and upper C=half phi''.
    # g' decreases in u. kappa >= nu/(2*tanh(nu*T_L)), increasing in nu.
    TL=neglog(L);TH=neglog(H);sqrtH=I(H).sqrt()
    min_margin=None
    for j in range(400,580):
        k0=Q(j,100);k1=Q(j+1,100);k=I(k0,k1);nu=nu_of(k)
        tvH,chH=hyper(nu,TH);tvL,_=hyper(nu,TL)
        tH=nu*tvH;tL=nu*tvL
        if k0==4:kap=(1/(2*TL)).lo()
        else:
            n0=nu_of(k0);v0,_=hyper(n0,TL);kap=(n0/(2*v0)).lo()
        gp=((I(Q(1,2))+tH)/(sqrtH*chH)).lo()
        a=k0*kap*gp*gp
        b=Q(1,2)+k0/(8*H)+L/(2*k1)
        # use k*nu^2=k/4-1, and k*tH^2 >= k0*(lower tH)^2
        C=(1+2*H/k0+(k1/4-1-k0*tH.lo()**2)*(1+2*tL.hi())/L)/2
        assert a>0 and b>0 and C>0 and a+b>C
        margin=2*a*b-2*C*(a+b)+C*C
        assert margin>0,(j,a,b,C,margin)
        min_margin=margin if min_margin is None else min(min_margin,margin)
    # symmetric envelope boundary checks
    assert (I(4)+8*point(Q(4),L)[0]).hi()<THRESH
    assert (I(Q(29,5))+8*point(Q(29,5),H)[0]).hi()<THRESH
    n=nu_of(Q(29,5));v,_=hyper(n,TH)
    assert (n*v).lo()>H/Q(29,5)
    print('PASS: 180 exact local weighted-cycle margins; squared margin >',float(min_margin),flush=True)
    print('PASS: symmetric envelope endpoint and boundary derivative checks',flush=True)

def scalar_at(k):
    nu=nu_of(k); q=1/I(k); lo,hi=Q(1,10),Q(3,10)
    def match(x):
        tv,_=hyper(nu,neglog(x))
        return nu*tv-I(x)/I(k)
    assert match(lo).lo()>0 and match(hi).hi()<0
    for _ in range(62):
        m=(lo+hi)/2; v=match(m)
        if v.l>0:lo=m
        elif v.u<0:hi=m
        else:break
    t=I(lo,hi); lm=I.raw(neglog(hi).l,neglog(lo).u)
    tv,ch=hyper(nu,lm); v=t.sqrt()/ch
    u=(t+q*t.square())/2
    a0=3*t.square()/4+q*t.square()*t/3
    e=exppos(2*nu*lm); sinh2=(e-1/e)/2
    B=v.square()*(lm/2+sinh2/(4*nu))
    D=2*u+4*q*(a0+B)
    p=I(Q(4,3))*(t/2-t.square()/2+a0+B/2)
    return D,p,t

def scalar_certificate():
    dlo,plo,tlo=scalar_at(Q('4.4880048'))
    dhi,phi,thi=scalar_at(Q('4.4880049'))
    assert dlo.hi()<Q(1,2)<dhi.lo(),(dlo,dhi)
    assert 12*plo.lo()>THRESH
    assert L<tlo.lo()<thi.hi()<H
    print('PASS: exact symmetric area bracket, P*=12p in',float(12*plo.lo()),float(12*phi.hi()),flush=True)

if __name__=='__main__':
    scalar_certificate()
    local_certificate()
    outside_certificate()
