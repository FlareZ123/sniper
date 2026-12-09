#!/usr/bin/env python3
"""Independent Agent30 saddle certificate. Binary64 outward intervals, rational
Lobatto interpolation, rationalized Gauss rule, and a restricted Schur proof.
All numerical linear algebra is only a proposal. Run with assertions enabled.
"""
import os
os.environ.setdefault('OPENBLAS_NUM_THREADS','2')
import sys
from fractions import Fraction as F
import numpy as np
import scipy.linalg as la
import mpmath as mp
from numpy import nextafter
N=16; Q=22; M=2*Q-N; SLABS=16
lo=F('0.0015'); hi=F('0.00155'); tmax=F('1e-8')
DINF=np.inf

def down(x): return nextafter(x,-DINF)
def up(x): return nextafter(x,DINF)
class V:
    def __init__(self,l,u=None):
        self.l,self.u=np.broadcast_arrays(np.asarray(l,dtype=np.float64),np.asarray(l if u is None else u,dtype=np.float64))
    def __add__(a,b):
        b=iv(b);return V(down(a.l+b.l),up(a.u+b.u))
    __radd__=__add__
    def __neg__(a):return V(-a.u,-a.l)
    def __sub__(a,b):return a+-iv(b)
    def __rsub__(a,b):return iv(b)+-a
    def __mul__(a,b):
        b=iv(b);p=np.broadcast_arrays(a.l*b.l,a.l*b.u,a.u*b.l,a.u*b.u)
        return V(down(np.minimum.reduce(p)),up(np.maximum.reduce(p)))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=iv(b);assert np.all(b.l>0);return a*V(down(1/b.u),up(1/b.l))
    def __rtruediv__(a,b):return iv(b)/a
    def square(a):
        return V(np.maximum(0,down(np.where(a.l>=0,a.l*a.l,np.where(a.u<=0,a.u*a.u,0)))),up(np.maximum(a.l*a.l,a.u*a.u)))
    def root(a):
        assert np.all(a.l>=0)
        l=np.maximum(0,down(np.sqrt(a.l)));u=np.where(a.u==0,0,up(np.sqrt(a.u)))
        while np.any((l>0)&(up(l*l)>a.l)):l=np.where((l>0)&(up(l*l)>a.l),down(l),l)
        while np.any((a.u>0)&(down(u*u)<a.u)):u=np.where((a.u>0)&(down(u*u)<a.u),up(u),u)
        return V(l,u)
    def threehalf(a):return a*a.root()
    def sum(a):
        l,u=a.l,a.u
        while l.shape[-1]>1:
            h=l.shape[-1]//2; k=2*h
            l1=down(l[...,:k:2]+l[...,1:k:2]);u1=up(u[...,:k:2]+u[...,1:k:2])
            if l.shape[-1]%2:l1=np.concatenate((l1,l[...,-1:]),axis=-1);u1=np.concatenate((u1,u[...,-1:]),axis=-1)
            l,u=l1,u1
        return V(l[...,0],u[...,0])
    def __getitem__(a,k):return V(a.l[k],a.u[k])
    def reshape(a,*shape):return V(a.l.reshape(*shape),a.u.reshape(*shape))
    def widen(a,b):
        b=iv(b);assert np.all(b.u>=0);return V(down(a.l-b.u),up(a.u+b.u))
    def mid(a):return a.l+(a.u-a.l)*.5
    def absmax(a):return np.maximum(np.abs(a.l),np.abs(a.u))
    def __repr__(a):return f'[{a.l},{a.u}]'

def iv(x):return x if isinstance(x,V) else V(x)
def exact(x):return F(float(x))
def rat(x):
    x=F(x);z=float(x);l=u=z
    while exact(l)>x:l=down(l)
    while exact(u)<x:u=up(u)
    return V(l,u)
def arr(xs):
    xs=[rat(x) for x in xs];return V([x.l for x in xs],[x.u for x in xs])
def box(a,b):return V(rat(a).l,rat(b).u)
def cat(xs):return V(np.concatenate([x.l for x in xs]),np.concatenate([x.u for x in xs]))
def above(x,b):assert exact(x.l)>F(b),(x,b)
def below(x,b):assert exact(x.u)<F(b),(x,b)
def inside(x,a,b):above(x,a);below(x,b)
R=V(3).root(); H=2-R

def poly(p,q):
    return p.square()*(1-R*q+q.square())+p*q*(1-R*q)+q.square()
def J(p,q):return q.square()*(R-q).square()*(1+p.square()).threehalf()/(8*(1+q.square()).threehalf()*poly(p,q).threehalf())
def refl(p):return (1-R*p)/(R+p)
def K(x,y):
    p=H*x;q=H*y;pp=refl(p);qq=refl(q)
    return H*(J(p,q)+J(pp,q)+4/(R+q).square()*(J(p,qq)+J(pp,qq)))
def jac(y):return 2*H/(1+(H*y).square())
def atom(x,y):return K(x,y)/jac(y)
def midpot(y):
    p=H;q=H*y;qq=refl(q)
    d1=((1+p.square())*(1+q.square())).root();d2=((1+p.square())*(1+qq.square())).root()
    return 2*(p-q)/d1+2*(qq-p)/d2+4*poly(p,q).root()/d1+4*poly(p,qq).root()/d2

def partition(a,ratio):
    p=[a]
    while p[-1]<1:p.append(min(F(1),p[-1]*ratio))
    return p

def schur():
    a=partition(lo,F(103,100));a0=arr(a[:-1]);a1=arr(a[1:]);cells=V(a0.l,a1.u)
    weights=2*(a1.root()-a0.root());mx=0.
    for i in range(0,len(a)-1,32):
        ks=K(cells[i:i+32,None],cells[None,:]);z=(ks*weights[None,:]).sum()*a1[i:i+32].root()
        mx=max(mx,float(np.max(z.u)))
    below(V(mx),F(5,8));print('SCHUR restricted',len(a)-1,mx,flush=True)

mp.mp.dps=90;scale=2**190;delta=F(1,2**165)
def rnd(x):return F(int(mp.nint(x*scale)),scale)
z=[rnd(mp.cos(mp.pi*j/(N-1))) for j in range(N)]
xx,ww=mp.gauss_quadrature(Q,'legendre');q=[rnd(a) for a in xx];w=[rnd(a) for a in ww]
assert z[0]==1 and z[-1]==-1 and len(set(z))==N and all(-1<=a<=1 for a in z)
assert all(-1<a<1 for a in q) and all(a>0 for a in w)
for i in range(2*Q):assert abs(sum((b*a**i for a,b in zip(q,w)),F(0))-(F(0) if i%2 else F(2,i+1)))<delta

def chebf(t):
    a=[F(1),t]
    for k in range(2,N):a.append(2*t*a[-1]-a[-2])
    return a
Az=[chebf(t) for t in z]
Bt=[[F(2,N-1)*F(1,2)**((k in (0,N-1))+(j in (0,N-1)))*Az[j][k] for j in range(N)] for k in range(N)]
err=max(sum(abs(sum(Bt[k][j]*Az[j][l] for j in range(N))-int(k==l)) for l in range(N)) for k in range(N))
assert err<F(1,2**140)
assert F(2*N)/(1-err)<2*N+1
LEB=2*N+1

def pmul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c
U=[[F(1)],[F(0),F(2)]]
for i in range(2,N-1):
    a=[F(0)]+[2*x for x in U[-1]]
    for j,x in enumerate(U[-2]):a[j]-=x
    U.append(a)
monic=[x/F(2**(N-2)) for x in pmul([F(-1),F(0),F(1)],U[N-2])]
prod=[F(1)]
for t in z:prod=pmul(prod,[-t,F(1)])
assert sum(abs(a-b) for a,b in zip(monic,prod))<F(1,2**(N-2))

def cheb(t):
    a=[V(np.ones_like(t.l)),t]
    for k in range(2,N):a.append(2*t*a[-1]-a[-2])
    return V(np.stack([v.l for v in a],axis=-1),np.stack([v.u for v in a],axis=-1))
CZ=cheb(arr(z));CQ=cheb(arr(q))
rho=F(2,13);tail=rho**(M+1)/(1-rho)
REL=2**26*tail+2**64*delta
assert REL<F(1,10**13)
ABS=REL
INT=F(13,11)*F(1,2**(N-3))*F(2,11)**N
assert INT<F(1,10**14)
OUT=F(10**8)*(F(1,8)**(2*Q)+delta)
assert OUT<F(1,10**20)
ROW=69; STRIP=35; KMAX=611; LROW=18
below(rat(F(9,5))/rat(lo).root()+22,ROW)
below(rat(F(9,10))/rat(lo).root()+11,STRIP)
assert F(9,10)/lo+11<=KMAX and F(9,10)*7+11<LROW

class Approx:
    def __init__(self,a):
        self.a=a;self.cells=partition(a,F(7,6));n=len(self.cells)-1;self.n=n
        m=[(s+t)/2 for s,t in zip(self.cells,self.cells[1:])];b=[(t-s)/2 for s,t in zip(self.cells,self.cells[1:])]
        x=arr([s+t*v for s,t in zip(m,b) for v in z]);y=arr([s+t*v for s,t in zip(m,b) for v in q]);W=arr([t*v for t in b for v in w]);self.x,self.y,self.W=x,y,W
        A=np.zeros((n*N,n*N));rhs=np.column_stack([np.ones(n*N),atom(x,rat(a)).mid()]);self.kmat=[]
        for i in range(0,n*N,32):
            kv=K(x[i:i+32,None],y[None,:]);self.kmat.append(kv)
            km=(kv.mid()*W.mid()).reshape(-1,n,Q)
            A[i:i+32,:]=np.einsum('icq,qk->ick',km,CQ.mid()).reshape(-1,n*N)
        for j in range(n):A[j*N:(j+1)*N,j*N:(j+1)*N]+=CZ.mid()
        coeff=la.solve(A,rhs,check_finite=True)
        self.e=[];self.first=[];self.norm=[];self.low=[];self.wy=[]
        for k in range(2):
            c=coeff[:,k].reshape(n,N);cabs=V(np.abs(c)).sum();assert np.max(cabs.u)<200
            assert exact(np.max(cabs.u))*3**N<2**50
            cp=V(c[:,0])-V(np.abs(c[:,1:])).sum()
            wn=(cabs*arr(self.cells[1:]).root()).u.max();wn=rat(exact(wn))
            px=(V(c[:,None,:])*CZ[None,:,:]).sum().reshape(-1);py=(V(c[:,None,:])*CQ[None,:,:]).sum().reshape(-1);wy=W*py;self.wy.append(wy)
            mx=0.
            for i,kv in zip(range(0,n*N,32),self.kmat):
                xs=x[i:i+32];g=1 if k==0 else atom(xs,rat(a))
                res=(px[i:i+32]+(kv*wy[None,:]).sum()-g)*xs.root()
                mx=max(mx,float(res.absmax().max()))
            node=rat(exact(mx))+rat(REL*F(5,8))
            C=125*rat(F(5,8))*wn+(1 if k==0 else 8750)
            er=rat(F(8,3))*rat(F(6,5))*(LEB*node+rat(INT)*C)
            below(er,F(1,10**7));self.e.append(er)
            self.norm.append(wn+er);self.first.append(rat(exact(cabs.u[0]))+26*er)
            self.low.append(V(down(cp.l.min()-up(26*er.u))))
        self.kmat=[]
        self.P=(midpot(y)*jac(y)*self.wy[0]).sum().widen(rat(ABS)+rat(F(13,2))*self.e[0])
        print('anchor',float(a),'cells',n,'errors',self.e,'min h',self.low[0],'norm k',self.norm[1],'P',self.P,flush=True)
    def extend(self,b):
        a=self.a;assert a<=b<=self.cells[1];width=rat(b-a)
        dh=rat(F(8,3))*STRIP*self.first[0]*width
        dk=rat(F(8,3))*(rat((b/a)**10-1)*rat(F(13,8))*self.norm[1]+STRIP*self.first[1]*width)
        hmin=self.low[0]-26*dh;kn=self.norm[1]+dk;P=self.P.widen(rat(F(13,2))*dh+6*self.first[0]*width)
        above(hmin,F(1,50));below(kn,5);inside(P,F(11,10),F(3,2))
        eh=ROW*(self.e[0]+dh)+KMAX*self.first[0]*width+rat(REL*LROW)
        return eh,hmin,kn,P
    def evaluate(self,x,k,e):
        return cat([(K(x[i:i+24,None],self.y[None,:])*self.wy[k][None,:]).sum() for i in range(0,x.l.size,24)]).widen(e)
    def moments(self,a,b,t0,t1,eh,face=False):
        d=box(a,b);t=box(t0,t1)
        v=arr([F(2*j+1,16)+u/16 for j in range(8) for u in q]);vw=arr([u/16 for j in range(8) for u in w])
        x=t+(d-t)*v;x=V(np.maximum(0,x.l),x.u)
        ph=H*x;th=H*t;den=((1+ph.square())*(1+th.square())).root();sn=(ph-th)/den;cs=(1+ph*th)/den;weight=(d-t)*jac(x)*vw
        rh=1-self.evaluate(x,0,eh);Ih=(weight*sn*rh).sum().widen(rat(OUT));Jh=(weight*cs*rh).sum().widen(rat(OUT))
        if not face:return Ih,Jh
        assert a==b==self.a
        rc=atom(x,d)-self.evaluate(x,1,ROW*self.e[1]+rat(REL*LROW))
        Ic=(weight*sn*rc).sum().widen(rat(OUT));Jc=(weight*cs*rc).sum().widen(rat(OUT))
        den0=((1+(H*d).square())*(1+(H*t).square())).root();sa=H*(d-t)/den0;ca=(1+H.square()*d*t)/den0
        bn=Ih/(sa+Ic);G=2*(Jh-bn*(ca+Jc))
        print('FACE',float(a),'Ih',Ih,'Jh',Jh,'Ic',Ic,'Jc',Jc,'bn',bn,'G',G,flush=True)
        if a==lo:below(G,0)
        else:above(G,0)
        return G

def main(start=0,stop=SLABS+1):
    schur();print('constants',float(REL),float(INT),float(OUT),flush=True)
    for i in range(start,stop):
        a=lo+(hi-lo)*i/SLABS;b=lo+(hi-lo)*min(SLABS,i+1)/SLABS
        S=Approx(a);e,h,k,P=S.extend(b);Ih,Jh=S.moments(a,b,F(0),tmax,e)
        inside(Ih,F('5e-10'),F('6e-9'))
        print('SLAB',i,'Ih',Ih,'h',h,'k',k,'P',P,flush=True)
        if i in (0,SLABS):S.moments(a,a,F(0),tmax,ROW*S.e[0]+rat(REL*LROW),True)
    print('PASS',start,stop,flush=True)
if __name__=='__main__':main(*map(int,sys.argv[1:]))
