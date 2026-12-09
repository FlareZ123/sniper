#!/usr/bin/env python3
"""Outward interval certificate of the rendezvous saddle (not optimizer discretization).
Dependencies: verified K weighted inverse <=8/3 and complex cell inequalities
from Agent10 Q3 review, exact rational Gauss moments and local circle equation.
Run without -O; all linear solves only propose polynomial coefficients.
"""
import os,sys
os.environ.setdefault('OPENBLAS_NUM_THREADS','2')
from fractions import Fraction as F
import numpy as np
import scipy.linalg as la
import mpmath as mp
L=np.longdouble
assert np.finfo(L).nmant>=63
INF=L('inf')
def dn(x):return np.nextafter(x,-INF)
def up(x):return np.nextafter(x,INF)
class I:
    def __init__(self,a,b=None):self.a,self.b=np.broadcast_arrays(np.asarray(a,dtype=L),np.asarray(a if b is None else b,dtype=L))
    def __add__(x,y):
        y=ii(y);return I(dn(x.a+y.a),up(x.b+y.b))
    __radd__=__add__
    def __neg__(x):return I(-x.b,-x.a)
    def __sub__(x,y):return x+-ii(y)
    def __rsub__(x,y):return ii(y)+-x
    def __mul__(x,y):
        y=ii(y);p=[x.a*y.a,x.a*y.b,x.b*y.a,x.b*y.b];return I(dn(np.minimum.reduce(p)),up(np.maximum.reduce(p)))
    __rmul__=__mul__
    def __truediv__(x,y):
        y=ii(y);assert np.all(y.a>0),(y.a.min(),y.b.max());return x*I(dn(1/y.b),up(1/y.a))
    def __rtruediv__(x,y):return ii(y)/x
    def sq(x):
        a=np.where(x.a>=0,x.a*x.a,np.where(x.b<=0,x.b*x.b,0));b=np.maximum(x.a*x.a,x.b*x.b);return I(np.maximum(0,dn(a)),up(b))
    def sqrt(x):
        assert np.all(x.a>=0),(x.a.min(),x.b.max());a=np.maximum(0,dn(np.sqrt(x.a)));b=np.where(x.b==0,0,up(np.sqrt(x.b)))
        while np.any((a>0)&(up(a*a)>x.a)):a=np.where((a>0)&(up(a*a)>x.a),dn(a),a)
        while np.any((x.b>0)&(dn(b*b)<x.b)):b=np.where((x.b>0)&(dn(b*b)<x.b),up(b),b)
        return I(a,b)
    def p32(x):return x*x.sqrt()
    def absmax(x):return np.maximum(abs(x.a),abs(x.b))
    def __getitem__(x,k):return I(x.a[k],x.b[k])
    def reshape(x,*shape):return I(x.a.reshape(*shape),x.b.reshape(*shape))
    def sum(x,axis=-1):
        a=np.moveaxis(x.a,axis,-1);b=np.moveaxis(x.b,axis,-1)
        while a.shape[-1]>1:
            n=a.shape[-1];h=n//2;aa=dn(a[...,:2*h:2]+a[...,1:2*h:2]);bb=up(b[...,:2*h:2]+b[...,1:2*h:2])
            if n%2:aa=np.concatenate((aa,a[...,-1:]),axis=-1);bb=np.concatenate((bb,b[...,-1:]),axis=-1)
            a,b=aa,bb
        return I(a[...,0],b[...,0])
    def widen(x,e):
        e=ii(e);assert np.all(e.b>=0);return I(dn(x.a-e.b),up(x.b+e.b))
    def mid(x):return (x.a+x.b)/L(2)
    def __repr__(x):return '['+str(x.a)+', '+str(x.b)+']'
def ii(x):return x if isinstance(x,I) else I(x)
def exact(x):return F(*L(x).as_integer_ratio())
def rat(q):
    q=F(q);x=L(str(q.numerator))/L(str(q.denominator));a=b=x
    while exact(a)>q:a=dn(a)
    while exact(b)<q:b=up(b)
    return I(a,b)
def ar(qs):
    vals=[rat(q) for q in qs];return I(np.array([q.a for q in vals]),np.array([q.b for q in vals]))
def box(a,b):return I(rat(a).a,rat(b).b)
def bound(x,hi):assert exact(x.b)<F(hi),(x,hi)
def check(x,lo,hi):assert exact(x.a)>F(lo) and exact(x.b)<F(hi),(x,lo,hi)
def cat(v):return I(np.concatenate([x.a for x in v]),np.concatenate([x.b for x in v]))
r=I(3).sqrt();H=2-r
def Bpoly(p,q):
    pq=p*q;return p.sq()+pq+q.sq()-r*pq*(p+q)+pq.sq()
def J(p,q):
    B=Bpoly(p,q);return q.sq()*(r-q).sq()*(1+p.sq()).p32()/(8*(1+q.sq()).p32()*B.p32())
def K(x,y):
    p=H*x;q=H*y;P=(1-r*p)/(r+p);Q=(1-r*q)/(r+q);j=4/(r+q).sq()
    return H*(J(p,q)+J(P,q)+j*(J(p,Q)+J(P,Q)))
def D(y):return 2*H/(1+(H*y).sq())
def B(x,y):return K(x,y)/D(y)
def Wmid(y):
    p=H;q=H*y;Q=(1-r*q)/(r+q)
    def den(z):return ((1+p.sq())*(1+z.sq())).sqrt()
    return 2*(p-q)/den(q)+2*(Q-p)/den(Q)+4*Bpoly(p,q).sqrt()/den(q)+4*Bpoly(p,Q).sqrt()/den(Q)
def geom(d,ratio):
    a=[F(d)]
    while a[-1]<1:a.append(min(F(1),a[-1]*ratio))
    return a
N=20;Q=28;M=2*Q-N;den=2**220;mp.mp.dps=100
rnd=lambda x:F(int(mp.nint(x*den)),den)
z=[rnd(mp.cos(mp.pi*(2*i+1)/(2*N))) for i in range(N)]
zz,ww=mp.gauss_quadrature(Q,'legendre');u=[rnd(x) for x in zz];w=[rnd(x) for x in ww]
assert all(-1<x<1 for x in z+u) and len(set(z))==N and all(x>0 for x in w)
DEL=F(1,2**200)
for k in range(2*Q):assert abs(sum((a*b**k for a,b in zip(w,u)),F(0))-(F(0) if k%2 else F(2,k+1)))<DEL
# Near-exact discrete Chebyshev transform gives a deliberately crude Lebesgue <= 2N+1.
def cq(x,n=N):
    a=[F(1),x]
    for k in range(2,n):a.append(2*x*a[-1]-a[-2])
    return a
az=[cq(x) for x in z];bt=[[F(1 if k==0 else 2,N)*az[i][k] for i in range(N)] for k in range(N)]
eps=max(sum(abs(sum(bt[k][i]*az[i][j] for i in range(N))-int(k==j)) for j in range(N)) for k in range(N))
assert eps<F(1,2**180) and F(2*N)/(1-eps)<2*N+1
LEB=2*N+1
# Exact nodal product <= 2^(2-N), by comparison to monic Chebyshev.
def pmul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c
T=[[F(1)],[F(0),F(1)]]
for k in range(2,N+1):
    a=[F(0)]+[2*x for x in T[-1]]
    for j,x in enumerate(T[-2]):a[j]-=x
    T.append(a)
p=[F(1)]
for x in z:p=pmul(p,[-x,F(1)])
assert sum(abs(a-b/F(2**(N-1))) for a,b in zip(p,T[N]))<=F(1,2**(N-1))
def cheb(x,n=N):
    a=[ii(np.ones_like(x.a)),x]
    for k in range(2,n):a.append(2*x*a[-1]-a[-2])
    return I(np.stack([v.a for v in a],axis=-1),np.stack([v.b for v in a],axis=-1))
X=cheb(ar(z));Y=cheb(ar(u))
R=F(2,9);tail=R**(M+1)/(1-R)
REL=2**30*(tail+2**60*DEL)
assert REL<F(1,10**12)
# Actual quadrature error for non-K analytic function uniformly bounded by 200 on source disks.
ABS=F(2**30)*(tail+2**60*DEL)
# Outer 8-cell Gauss integration, holomorphic integrands bounded by 10^6 at radius 1/2.
OUT=F(10**8)*(F(1,8)**(2*Q)+DEL)
assert OUT<F(1,10**20)
# Simple uniform real kernel bounds used in parameter continuation (see manuscript).
ROW=69;STRIP=35;GAPROW=18;GAPSTRIP=611
class Sol:
    def __init__(self,d):
        self.d=F(d);dd=rat(d);cs=geom(d,F(5,4));self.cs=cs
        m=[(a+b)/2 for a,b in zip(cs,cs[1:])];b=[(bb-aa)/2 for aa,bb in zip(cs,cs[1:])];nc=len(m);self.nc=nc
        x=ar([mm+bb*v for mm,bb in zip(m,b) for v in z]);y=ar([mm+bb*v for mm,bb in zip(m,b) for v in u]);W=ar([bb*v for bb in b for v in w]);self.x,self.y,self.W=x,y,W
        A=np.empty((nc*N,nc*N),dtype=L);wm=W.mid();ym=Y.mid()
        for i in range(0,nc*N,48):
            km=K(x[i:i+48,None],y[None,:]).mid()
            for j in range(nc):
                sl=slice(j*Q,(j+1)*Q);A[i:i+48,j*N:(j+1)*N]=km[:,sl]@(wm[sl,None]*ym)
        for j in range(nc):A[j*N:(j+1)*N,j*N:(j+1)*N]+=X.mid()
        rhs=np.column_stack([np.ones(nc*N,dtype=L),B(x,dd).mid()]);lu=la.lu_factor(np.asarray(A,dtype=np.float64));c=np.asarray(la.lu_solve(lu,np.asarray(rhs,dtype=np.float64)),dtype=L)
        for _ in range(3):c+=la.lu_solve(lu,np.asarray(rhs-A@c,dtype=np.float64)).astype(L)
        self.coeffs=[];self.wy=[];self.e=[];self.low=[];self.first=[];self.kn=[]
        for k in range(2):
            co=c[:,k].reshape(nc,N);self.coeffs.append(co)
            sup=I(abs(co)).sum();assert np.max(sup.b)<200 and exact(np.max(sup.b))*3**N<2**60
            lw=I(co[:,0])-I(abs(co[:,1:])).sum()
            # Chebyshev coefficient l1 gives uniform sup. sqrt(cell upper) for weight.
            wp=sup*ar(cs[1:]).sqrt();pwn=rat(exact(np.max(wp.b)))
            hx=(I(co[:,None,:])*X[None,:,:]).sum().reshape(-1);hy=(I(co[:,None,:])*Y[None,:,:]).sum().reshape(-1);wy=W*hy;self.wy.append(wy)
            mx=L(0)
            for i in range(0,nc*N,32):
                xs=x[i:i+32];v=1 if k==0 else B(xs,dd)
                res=(hx[i:i+32]+(K(xs[:,None],y[None,:])*wy[None,:]).sum()-v)*xs.sqrt();mx=max(mx,np.max(res.absmax()))
            node=rat(exact(mx))+rat(REL*F(5,8))
            # 125 complex K comparison, RHS sqrt(m) <= 1 or 125*70.
            cm=125*rat(F(5,8))*pwn+(1 if k==0 else 125*70)
            e=rat(F(8,3))*rat(F(6,5))*(LEB*node+rat(F(32,7**N))*cm)
            self.e.append(e);self.low.append(dn(np.min(lw.a)-up(26*e.b)))
            self.first.append(rat(exact(sup.b[0]))+26*e);self.kn.append(pwn+e)
            assert exact(e.b)<F(1,10**8),(k,e,node,pwn)
        # Midpoint potential integral of h with fixed source quadrature.
        self.pmid=(Wmid(y)*D(y)*self.wy[0]).sum().widen(rat(ABS)+rat(F(13,2))*self.e[0])
        print('anchor',float(d),'cells',nc,'errors',self.e,'h lower',self.low[0],'h first',self.first[0],'k norm',self.kn[1],'Pmid',self.pmid,flush=True)
    def continuation(self,b):
        a=self.d;b=F(b);dd=rat(b-a);assert b>=a and b<=self.cs[1]
        # h_d - h_a on common interval, strip removal only.
        dh=rat(F(8,3))*STRIP*self.first[0]*dd
        eh=self.e[0]+dh
        low=dn(self.low[0]-up(26*dh.b));assert exact(low)>F(1,50),(a,b,low)
        # k_d - k_a: source change via |d log B/dz| <= 10/z and strip removal.
        dk=rat(F(8,3))*(rat((b/a)**10-1)*rat(F(13,8))*self.kn[1]+STRIP*self.first[1]*dd)
        kn=self.kn[1]+dk;bound(kn,5)
        # T_d h_d - quadrature of T_a h polynomial, uniform on all gap observations.
        obs=ROW*eh+GAPSTRIP*self.first[0]*dd+rat(REL*GAPROW)
        p=self.pmid.widen(rat(F(13,2))*dh+6*self.first[0]*dd);check(p,'1.1','1.5')
        return obs,kn,low,p
    def obs(self,x,k,err):
        out=[]
        for i in range(0,x.a.size,24):out.append((K(x[i:i+24,None],self.y[None,:])*self.wy[k][None,:]).sum())
        return cat(out).widen(err)
    def gap(self,dlo,dhi,tlo,thi,errh,withC=False):
        db=box(dlo,dhi);tb=box(tlo,thi)
        v=ar([F(2*j+1,16)+a/16 for j in range(8) for a in u]);vw=ar([a/16 for j in range(8) for a in w]);x=tb+(db-tb)*v
        # All true observations are nonnegative. Clipping the outward interval at zero is safe.
        x=I(np.maximum(0,x.a),x.b)
        ph=H*x;th=H*tb;den=((1+ph.sq())*(1+th.sq())).sqrt();s=(ph-th)/den;co=(1+ph*th)/den;fac=(db-tb)*D(x)*vw
        rh=1-self.obs(x,0,errh)
        ih=(fac*s*rh).sum().widen(rat(OUT));jh=(fac*co*rh).sum().widen(rat(OUT))
        if not withC:return ih,jh
        assert dlo==dhi==self.d
        rc=B(x,db)-self.obs(x,1,ROW*self.e[1]+rat(REL*GAPROW))
        ic=(fac*s*rc).sum().widen(rat(OUT));jc=(fac*co*rc).sum().widen(rat(OUT));return ih,jh,ic,jc

def run(start=0,stop=11):
    lo=F('0.0015');hi=F('0.00155');tmax=F('0.00000001');slabs=10
    # Verify constants underlying interval tail and continuation.
    # 69 bounds integral K/sqrt(y); 35 bounds sqrt(x)K on removed strip;
    # 611 bounds K, 18 bounds integral K. These follow from .9/max(x,y)+11.
    sd=rat(lo).sqrt();bound(rat(F(9,5))/sd+22,ROW);bound(rat(F(9,10))/sd+11,STRIP);assert F(9,10)/lo+11<=GAPSTRIP
    assert F(9,10)*7+11<GAPROW # log(1/.0015)<7
    # Need exact h, k_d at both endpoint faces and the left endpoint of every d slab.
    pmin=F(1);pmax=F(0);knmax=F(0);hmin=F(1)
    assert 0<=start<stop<=slabs+1
    for i in range(start,stop):
        a=lo+(hi-lo)*i/slabs;b=lo+(hi-lo)*min(i+1,slabs)/slabs
        S=Sol(a);eh,kn,low,pmid=S.continuation(b)
        ih,jh=S.gap(a,b,0,tmax,eh)
        check(ih,'0.0000000005','0.000000006')
        pmin=min(pmin,exact(ih.a));pmax=max(pmax,exact(ih.b));knmax=max(knmax,exact(kn.b));hmin=min(hmin,exact(low))
        print('slab',i,'I_h',ih,'k norm bound',kn,'h lower',low,'Pmid',pmid,flush=True)
        if i==0 or i==slabs:
            ih,jh,ic,jc=S.gap(a,a,0,tmax,ROW*S.e[0]+rat(REL*GAPROW),True)
            aa=H*(rat(a)-box(0,tmax))/((1+(H*rat(a)).sq())*(1+(H*box(0,tmax)).sq())).sqrt()
            co=(1+H.sq()*rat(a)*box(0,tmax))/((1+(H*rat(a)).sq())*(1+(H*box(0,tmax)).sq())).sqrt()
            bn=ih/(aa+ic);g=2*(jh-bn*(co+jc))
            print('G face',i,'I_h,J_h,I_C,J_C',ih,jh,ic,jc,'b',bn,'G',g,flush=True)
            if i==0:assert g.b<0,g
            else:assert g.a>0,g
    print('PASS slab range',start,stop,'I_h',float(pmin),float(pmax),'k norm',float(knmax),'h min',float(hmin),flush=True)
if __name__=='__main__':run(*map(int,sys.argv[1:]))
