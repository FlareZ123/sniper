#!/usr/bin/env python3
"""Outward interval certificate of the zero-mixed q-SGS numerical frontier.
All proposal linear algebra is separated from acceptance. Congruences use
point/interval products with a conservative binary64 dot-product error bound.
"""
import numpy as np
import sys,time
from functools import lru_cache
np.seterr(over='raise',invalid='raise',divide='raise',under='ignore')
EPS=2.**-38
TINY=2.**-900

def dn(x):return np.nextafter(x,-np.inf)
def up(x):return np.nextafter(x,np.inf)
class I:
    __array_priority__=10000
    def __init__(self,l,h=None):
        self.l=np.asarray(l,dtype=np.float64);self.h=self.l.copy() if h is None else np.asarray(h,dtype=np.float64)
    def __getitem__(self,k):return I(self.l[k],self.h[k])
    def __neg__(self):return I(-self.h,-self.l)
    def __add__(self,b):
        b=iv(b);return I(dn(self.l+b.l),up(self.h+b.h))
    __radd__=__add__
    def __sub__(self,b):return self+-iv(b)
    def __rsub__(self,b):return iv(b)+-self
    def __mul__(self,b):
        b=iv(b);x=self.l*b.l;y=self.l*b.h;z=self.h*b.l;w=self.h*b.h
        return I(dn(np.minimum(np.minimum(x,y),np.minimum(z,w))),up(np.maximum(np.maximum(x,y),np.maximum(z,w))))
    __rmul__=__mul__
    def __truediv__(self,b):
        b=iv(b);assert np.all((b.l>0)|(b.h<0));return self*I(dn(1/b.h),up(1/b.l))
    def __rtruediv__(self,b):return iv(b)/self
    def sqr(self):return I(np.maximum(0,dn(np.where((self.l<=0)&(self.h>=0),0,np.minimum(self.l*self.l,self.h*self.h)))),up(np.maximum(self.l*self.l,self.h*self.h)))
    def sqrt(self):
        assert np.all(self.l>=0);return I(np.maximum(0,dn(np.sqrt(self.l))),up(np.sqrt(self.h)))
    def abs(self):return np.maximum(np.abs(self.l),np.abs(self.h))
    def mid(self):return self.l/2+self.h/2
    def T(self):return I(self.l.T,self.h.T)
def iv(x):return x if isinstance(x,I) else I(x)
def where(m,a,b):
    a=iv(a);b=iv(b);return I(np.where(m,a.l,b.l),np.where(m,a.h,b.h))
def pos(a):return I(np.maximum(0,a.l),np.maximum(0,a.h))
def power(a,k):
    a=iv(a);k=np.asarray(k,dtype=np.int64);assert np.all(k>=0) and np.all(a.l>=0)
    r=I(np.ones(np.broadcast_shapes(a.l.shape,k.shape)))
    while np.any(k):
        r=where(k&1,pos(r*a),r);k=k//2
        if np.any(k):a=pos(a*a)
    return r
def signed_power(p,k):
    k=np.asarray(k,dtype=np.int64);v=power(p,np.abs(k));return where(k<0,1/where(k<0,v,1),v)
def sabs(x,axis=None):
    x=np.asarray(x);assert np.all(x>=0);return up(np.sum(x,axis=axis)*(1+EPS)+TINY)
def norm2(x):
    x=np.asarray(x);return up(np.sqrt(sabs(up(x*x))))
def rownorm(x):return np.max(sabs(np.asarray(x),axis=1))
def point_congr(P,A):
    """Interval P^T A P. P is a point matrix, not an interval."""
    A=iv(A);m=np.clip(A.mid(),A.l,A.h)
    r=up(np.maximum(m-A.l,A.h-m));X=np.abs(P)
    assert P.shape[0]<=128 and P.shape[1]<=128 and np.max(X)<2.**100
    v=P.T@m@P
    rad=up((X.T@r@X)*(1+EPS)+TINY)
    amp=up((X.T@np.abs(m)@X)*(1+EPS)+TINY)
    err=up(rad+up(EPS*amp)+TINY)
    return I(dn(v-err),up(v+err))
def abs_congr(P,A):
    X=np.abs(P);return up((X.T@A@X)*(1+EPS)+TINY)
def symdiag(A,x):
    i=np.arange(len(A.l));A.l[i,i]=x;A.h[i,i]=x;return A
@lru_cache(maxsize=32)
def idx(N,s):
    i,j=np.indices((N,N));return s+i+j,s+2*i,s+2*j,(i-j)**2

def jet(p,L,s,N,third=False):
    p=iv(p);L=iv(L);n=np.arange(2*N+s);k=n-5;nn=np.maximum(n-1,0)
    x=signed_power(p,k);h=1+L*x;t=x/h;b=L*t;c=1/h;ln=power(h,nn)
    fl=nn*t;fll=-nn*t.sqr();fp=nn*k*b/p;fpl=nn*k*t*c/p;fpp=nn*k*(k*b*c-b)/p.sqr()
    m,mi,mj,d2=idx(N,s);g=power(p,d2);R=g*ln[m]/(ln[mi]*ln[mj]).sqrt()
    def dif(f):return f[m]-(f[mi]+f[mj])*.5
    ap=dif(fp)+d2/p;al=dif(fl);app=dif(fpp)-d2/p.sqr();apl=dif(fpl);all_=dif(fll)
    out=[R,R*ap,R*al,R*(app+ap.sqr()),R*(apl+ap*al),R*(all_+al.sqr())]
    if third:
        fppl=nn*k*t*c*(k*(1-2*b)-1)/p.sqr();fpll=-2*nn*k*t.sqr()*c/p;flll=2*nn*t.sqr()*t
        out += [R*(dif(fppl)+app*al+2*ap*apl+ap.sqr()*al),R*(dif(fpll)+all_*ap+2*al*apl+al.sqr()*ap),R*(dif(flll)+3*all_*al+al.sqr()*al)]
    for i,A in enumerate(out):symdiag(A,1 if i==0 else 0)
    return out

def gaussian(p,N):
    _,_,_,d=idx(N,0);g=power(p,d)
    return [symdiag(g,1),symdiag(g*d/p,0),symdiag(g*d*(d-1)/p.sqr(),0)]
@lru_cache(maxsize=1024)
def correction(a,b,N):
    """Finite Schur correction H=S_N-G_N, 12 discarded-row terms retained.
    C>1/8 for p<=3/4; beyond these terms k>=13, total entry error <2^-120.
    """
    p=I(a,b);den=I(1);ds=[den]
    for j in range(1,121):
        den=den*(1-power(p,2*j))
        if j<=N+11:ds.append(den)
    C=den*I((1-power(p,242)/(1-p.sqr())).l,1)
    k=np.arange(N+12);d=I(np.array([a.l for a in ds]),np.array([a.h for a in ds]));ck=power(p,k*k)/d
    j=np.arange(N);r=np.arange(N,N+12);T=ck[r[:,None]-j[None,:]]
    Tl=np.maximum(0,T.l);Th=T.h
    lo=np.maximum(0,dn((Tl.T@Tl)*(1-EPS)-TINY));hi=up((Th.T@Th)*(1+EPS)+TINY)
    return -C*I(lo,hi)+I(-2.**-120,0.)

def taylor(jc,jb,hp,hl,der=False):
    if der: i,j,k=2,4,5; a,b,c=6,7,8
    else: i,j,k=0,1,2;a,b,c=3,4,5
    rem=I(jb[a].abs())*(I(hp).sqr()/2)+I(jb[b].abs())*(I(hp)*hl)+I(jb[c].abs())*(I(hl).sqr()/2)
    return jc[i],jc[j]*hp,jc[k]*hl,rem.h

def transform(P,base,dp,dl,rem):
    c=point_congr(P,base);v=point_congr(P,dp).abs();w=point_congr(P,dl).abs();e=abs_congr(P,rem)
    rad=up(up(v+w)+e);return I(dn(c.l-rad),up(c.h+rad))

def propose(A):
    M=A.mid();M=(M+M.T)*.5
    try:return np.linalg.solve(np.linalg.cholesky(M).T,np.eye(len(M)))
    except np.linalg.LinAlgError:return None

def pd_box(box,s,eta,N):
    a,b,l,h=box;pc=I((a+b)/2);lc=I((l+h)/2);p=I(a,b);L=I(l,h);hp=(b-a)/2;hl=(h-l)/2
    jc=jet(pc,lc,s,N);jb=jet(p,L,s,N);gc=gaussian(pc,N);gb=gaussian(p,N)
    hc=correction(float(pc.l),float(pc.h),N);hb=correction(a,b,N)
    P=propose(jc[0]-eta*gc[0]+(1-eta)*hc)
    if P is None:return False
    base,dp,dl,rem=taylor(jc,jb,hp,hl)
    rem=up(rem+(I(gb[2].abs())*(eta*I(hp).sqr()/2)).h)
    A=transform(P,base-eta*gc[0]+(1-eta)*hb,dp-eta*gc[1]*hp,dl,rem)
    return rownorm((A-I(np.eye(N))).abs())<1

def derivative_box(box,N=88):
    a,b,l,h=box;pc=I((a+b)/2);lc=I((l+h)/2);p=I(a,b);L=I(l,h);hp=(b-a)/2;hl=(h-l)/2
    jc=jet(pc,lc,1,N);jb=jet(p,L,1,N,True)
    hc=correction(float(pc.l),float(pc.h),N);hb=correction(a,b,N)
    A0=(jc[0]+hc).mid();A0=(A0+A0.T)*.5
    D=A0[1:,1:]
    try:
        v=-np.linalg.solve(D,A0[1:,0]);Q=np.linalg.solve(np.linalg.cholesky(D).T,np.eye(N-1))
    except np.linalg.LinAlgError:return False
    P=np.zeros((N,N));P[0,0]=1;P[1:,0]=v;P[1:,1:]=Q
    base,dp,dl,rem=taylor(jc,jb,hp,hl)
    A=transform(P,base+hb,dp,dl,rem)
    cm=rownorm((A[1:,1:]-I(np.eye(N-1))).abs())
    if cm>=1:return False
    w=up(norm2(A[1:,0].abs())/dn(1-cm))
    base,dp,dl,rem=taylor(jc,jb,hp,hl,True)
    A1=transform(P,base,dp,dl,rem)
    al=float(A1.h[0,0]);bl=norm2(A1[1:,0].abs());cl=rownorm(A1[1:,1:].abs())
    der=(I(al)+2*I(bl)*w+I(cl)*I(w).sqr()).h
    if der>=0:return False
    # ||J||<=64, R_3>=2^-20, r_88<2^-56, r'_88<2^-59.
    V=(I(64)*(I(norm2(P[:,0]))+I(norm2(Q))*w)).h
    rr=2.**-56;rp=2.**-59;delta=2.**-20
    e=(I(rr)*V/delta).h
    nr=up(rownorm(jb[2].abs())+rp)
    loss=(I(rp)*I(V).sqr()+I(nr)*(2*I(e)*V+I(e).sqr())).h
    return up(der+loss)<0

def negative_box(box,N=12):
    a,b,l,h=box;pc=I((a+b)/2);lc=I((l+h)/2);p=I(a,b);L=I(l,h);hp=(b-a)/2;hl=(h-l)/2
    jc=jet(pc,lc,1,N);jb=jet(p,L,1,N);A=jc[0].mid();A=(A+A.T)*.5
    try:_,V=np.linalg.eigh(A);P=V[:,0:1]
    except np.linalg.LinAlgError:return False
    val=transform(P,*taylor(jc,jb,hp,hl));return val.h[0,0]<0

def low(p):return 17.625-16.3125*p
def high(p):return 17.875-16.3125*p

def intersects(box,kind):
    a,b,l,h=box
    if kind=='pos':return l<=low(a)
    if kind=='der':return l<=high(a) and h>=low(b)
    if kind=='neg':return h>=high(b)
    return l<=high(a)

def run(kind,a=.625,b=.75):
    if kind=='neg':l,h=5.,10.
    elif kind=='der':l,h=5.,8.
    else:l,h=0.,8.
    stack=[((a,b,l,h),0)];n=fail=skip=deep=0;start=time.monotonic()
    while stack:
        box,dep=stack.pop()
        if not intersects(box,kind):skip+=1;continue
        if kind=='pd0':ok=pd_box(box,0,2.**-12,56)
        elif kind=='pd3':ok=pd_box(box,3,2.**-9,56)
        elif kind=='pos':ok=pd_box(box,1,2.**-20,64)
        elif kind=='der':ok=derivative_box(box)
        else:ok=negative_box(box)
        if ok:n+=1;deep=max(deep,dep)
        else:
            fail+=1
            if fail>2000000 or dep>=55:raise RuntimeError(('failed',kind,box,dep,n,fail))
            a0,b0,l0,h0=box
            if (b0-a0)*40>h0-l0:
                m=(a0+b0)/2;sub=[(a0,m,l0,h0),(m,b0,l0,h0)]
            else:
                m=(l0+h0)/2;sub=[(a0,b0,l0,m),(a0,b0,m,h0)]
            stack.extend((v,dep+1) for v in sub)
        if (n+fail)%500==0:print(kind,'accepted',n,'split',fail,'skipped',skip,'pending',len(stack),'seconds',round(time.monotonic()-start,1),flush=True)
    print(kind,'PASS','accepted',n,'split',fail,'skip',skip,'depth',deep,'seconds',round(time.monotonic()-start,1),flush=True)

if __name__=='__main__':
    run(sys.argv[1],*(float(x) for x in sys.argv[2:]))
