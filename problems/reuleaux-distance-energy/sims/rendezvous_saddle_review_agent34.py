#!/usr/bin/env python3
"""Independent interval certificate, Legendre polynomial basis and distinct mesh.
All numerical solves propose binary64/extended coefficients only. Bounds come
from exact rational moments, analytic disk estimates, outward intervals and
strict contraction. No author checker imported. Python 3, numpy, scipy, mpmath.
"""
import os
os.environ.setdefault('OPENBLAS_NUM_THREADS','2')
import sys
from fractions import Fraction as F
import numpy as np
import scipy.linalg as la
import mpmath as mp
L=np.longdouble
assert np.finfo(L).nmant>=63
INF=L('inf')
def lower(x): return np.nextafter(x,-INF)
def upper(x): return np.nextafter(x,INF)
def exact(x): return F(*L(x).as_integer_ratio())
class Interval:
    def __init__(self,l,u=None):
        self.l,self.u=np.broadcast_arrays(np.asarray(l,dtype=L),np.asarray(l if u is None else u,dtype=L))
        assert np.all(self.l<=self.u)
    def __add__(a,b):
        b=iv(b);return Interval(lower(a.l+b.l),upper(a.u+b.u))
    __radd__=__add__
    def __neg__(a):return Interval(-a.u,-a.l)
    def __sub__(a,b):return a+-iv(b)
    def __rsub__(a,b):return iv(b)+-a
    def __mul__(a,b):
        b=iv(b);v=[a.l*b.l,a.l*b.u,a.u*b.l,a.u*b.u]
        return Interval(lower(np.minimum.reduce(v)),upper(np.maximum.reduce(v)))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=iv(b);assert np.all(b.l>0)
        return a*Interval(lower(1/b.u),upper(1/b.l))
    def __rtruediv__(a,b):return iv(b)/a
    def sq(a):
        lo=np.where(a.l>=0,a.l*a.l,np.where(a.u<=0,a.u*a.u,0))
        hi=np.maximum(a.l*a.l,a.u*a.u)
        return Interval(np.maximum(0,lower(lo)),upper(hi))
    def sqrt(a):
        assert np.all(a.l>=0)
        lo=np.maximum(0,lower(np.sqrt(a.l)));hi=upper(np.sqrt(a.u))
        while np.any((lo>0)&(upper(lo*lo)>a.l)):
            lo=np.where((lo>0)&(upper(lo*lo)>a.l),lower(lo),lo)
        while np.any((a.u>0)&(lower(hi*hi)<a.u)):
            hi=np.where((a.u>0)&(lower(hi*hi)<a.u),upper(hi),hi)
        return Interval(lo,hi)
    def p32(a):return a*a.sqrt()
    def absmax(a):return np.maximum(abs(a.l),abs(a.u))
    def __getitem__(a,k):return Interval(a.l[k],a.u[k])
    def reshape(a,*shape):return Interval(a.l.reshape(*shape),a.u.reshape(*shape))
    def sum(a,axis=-1):
        l=np.moveaxis(a.l,axis,-1);u=np.moveaxis(a.u,axis,-1)
        while l.shape[-1]>1:
            n=l.shape[-1];m=n//2
            ll=lower(l[...,:2*m:2]+l[...,1:2*m:2]);uu=upper(u[...,:2*m:2]+u[...,1:2*m:2])
            if n%2:ll=np.concatenate((ll,l[...,-1:]),axis=-1);uu=np.concatenate((uu,u[...,-1:]),axis=-1)
            l,u=ll,uu
        return Interval(l[...,0],u[...,0])
    def wide(a,b):
        b=iv(b);assert np.all(b.u>=0)
        return Interval(lower(a.l-b.u),upper(a.u+b.u))
    def mid(a):return (a.l+a.u)/L(2)
    def __str__(a):return f'[{a.l}, {a.u}]'
    __repr__=__str__
def iv(x):return x if isinstance(x,Interval) else Interval(x)
def rat(x):
    x=F(x);a=b=L(str(x.numerator))/L(str(x.denominator))
    while exact(a)>x:a=lower(a)
    while exact(b)<x:b=upper(b)
    return Interval(a,b)
def ar(x):
    vals=[rat(y) for y in x];return Interval(np.array([y.l for y in vals]),np.array([y.u for y in vals]))
def box(a,b):return Interval(rat(a).l,rat(b).u)
def require(a,lo=None,hi=None):
    if lo is not None:assert exact(np.min(a.l))>F(lo),(a,lo)
    if hi is not None:assert exact(np.max(a.u))<F(hi),(a,hi)
    return a
def cat(x):return Interval(np.concatenate([y.l for y in x]),np.concatenate([y.u for y in x]))
def stack(x):return Interval(np.stack([y.l for y in x],axis=-1),np.stack([y.u for y in x],axis=-1))
r=iv(3).sqrt();H=2-r
# Geometry: avoid cancellation in distance quadratic. Coefficients below are
# positive for all real p,q <= 1/sqrt(3), including reflected values.
def Bpoly(p,q):
    pq=p*q
    return p.sq()+pq+q.sq()-r*pq*(p+q)+pq.sq()
def J(p,q):
    return q.sq()*(r-q).sq()*(1+p.sq()).p32()/(8*(1+q.sq()).p32()*Bpoly(p,q).p32())
def reflect(p):return (1-r*p)/(r+p)
def K(x,y):
    p=H*x;q=H*y;P=reflect(p);Q=reflect(q)
    return H*(J(p,q)+J(P,q)+4/(r+q).sq()*(J(p,Q)+J(P,Q)))
def D(x):return 2*H/(1+(H*x).sq())
def B(x,y):return K(x,y)/D(y)
def Wmid(y):
    p=H;q=H*y;Q=reflect(q)
    dq=((1+p.sq())*(1+q.sq())).sqrt();dQ=((1+p.sq())*(1+Q.sq())).sqrt()
    return 2*(p-q)/dq+2*(Q-p)/dQ+4*Bpoly(p,q).sqrt()/dq+4*Bpoly(p,Q).sqrt()/dQ
N=24;Q=36;RATIO=F(6,5);DEL=F(1,2**210);mp.mp.dps=120
# Gauss-Legendre interpolation basis, not Chebyshev.
def nodes(n):
    x,w=mp.gauss_quadrature(n,'legendre')
    den=2**240
    xx=[F(int(mp.nint(z*den)),den) for z in x];ww=[F(int(mp.nint(z*den)),den) for z in w]
    assert all(-1<z<1 for z in xx) and len(set(xx))==n and min(ww)>0
    for k in range(2*n):
        assert abs(sum((a*z**k for a,z in zip(ww,xx)),F(0))-(F(0) if k%2 else F(2,k+1)))<DEL
    return xx,ww
z,zw=nodes(N);u,uw=nodes(Q)
def padd(a,b):return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))]
def scale(a,c):return [x*c for x in a]
def pmul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c
P=[[F(1)],[F(0),F(1)]]
for j in range(1,N):P.append(scale(padd([F(0)]+scale(P[-1],2*j+1),scale(P[-2],-j)),F(1,j+1)))
def peval(c,x):
    out=F(0)
    for v in reversed(c):out=out*x+v
    return out
# Exact rational near-inverse certificate for the interpolation matrix.
A=[[peval(P[j],x) for j in range(N)] for x in z]
Bmat=[[F(2*j+1,2)*zw[i]*A[i][j] for i in range(N)] for j in range(N)]
err=max(sum(abs(sum(Bmat[j][i]*A[i][k] for i in range(N))-int(j==k)) for k in range(N)) for j in range(N))
bleb=N*max(sum(abs(x) for x in row) for row in Bmat)/(1-err)
assert err<F(1,2**180) and bleb<N*N+1
LEB=N*N+1
prod=[F(1)]
for x in z:prod=pmul(prod,[-x,F(1)])
lead=P[N][-1]
assert sum(abs(a-b/lead) for a,b in zip(prod,P[N]))<1/lead
NODAL=2/lead
P_MONO=max(sum(abs(c) for c in p) for p in P)
# radius of real cell / complex radius <= 2/11; polynomial degree N-1.
M=2*Q-N;rho=F(2,11)
TAIL=rho**(M+1)/(1-rho)
REL=2**32*(TAIL+2**70*DEL)
ABS=REL
OUT=F(10**8)*(F(1,10)**(2*Q)+DEL)
INTERP=F(11,9)*NODAL*F(2,9)**N
assert REL<F(1,10**18) and OUT<F(1,10**30) and INTERP<F(1,10**20)
print('exact rational nodes/weights PASS; Lebesgue',LEB,'monic bound',float(NODAL),'REL',float(REL),'INTERP',float(INTERP),flush=True)
def legendre(x,n=N):
    p=[iv(np.ones_like(x.l)),x]
    for j in range(1,n-1):p.append(((2*j+1)*x*p[-1]-j*p[-2])/(j+1))
    return stack(p)
Z=legendre(ar(z));U=legendre(ar(u))
def cells(a):
    q=[F(a)]
    while q[-1]<1:q.append(min(F(1),RATIO*q[-1]))
    return q
ROW=69;STRIP=35;GAPROW=18;GAPSTRIP=611
class Approx:
    def __init__(self,a):
        self.a=a;self.cells=cells(a);c=self.cells
        m=[(x+y)/2 for x,y in zip(c,c[1:])];b=[(y-x)/2 for x,y in zip(c,c[1:])]
        n=len(m);self.n=n
        x=ar([mm+bb*v for mm,bb in zip(m,b) for v in z]);y=ar([mm+bb*v for mm,bb in zip(m,b) for v in u]);w=ar([bb*v for bb in b for v in uw]);self.x,self.y,self.w=x,y,w
        mat=np.zeros((n*N,n*N),dtype=L);wm=w.mid();um=U.mid()
        for start in range(0,n*N,48):
            end=min(n*N,start+48);k=K(x[start:end,None],y[None,:]).mid()
            for i in range(n):
                j=slice(i*Q,(i+1)*Q);mat[start:end,i*N:(i+1)*N]=k[:,j]@(wm[j,None]*um)
        for i in range(n):mat[i*N:(i+1)*N,i*N:(i+1)*N]+=Z.mid()
        rhs=np.column_stack([np.ones(n*N,dtype=L),B(x,rat(a)).mid()])
        lu=la.lu_factor(np.asarray(mat,dtype=np.float64))
        cfs=np.asarray(la.lu_solve(lu,np.asarray(rhs,dtype=np.float64)),dtype=L)
        for _ in range(3):cfs+=la.lu_solve(lu,np.asarray(rhs-mat@cfs,dtype=np.float64)).astype(L)
        self.sol=[];self.err=[];self.low=[];self.norm=[];self.first=[];self.wy=[]
        for j in range(2):
            co=cfs[:,j].reshape(n,N);self.sol.append(co)
            l1=iv(abs(co)).sum();require(l1,hi=200)
            assert exact(np.max(l1.u))*P_MONO<2**70
            candidate_norm=rat(exact(np.max((l1*ar(self.cells[1:]).sqrt()).u)))
            lowerbound=iv(co[:,0])-iv(abs(co[:,1:])).sum()
            pnodes=(iv(co[:,None,:])*Z[None,:,:]).sum().reshape(-1)
            pq=(iv(co[:,None,:])*U[None,:,:]).sum().reshape(-1)
            wy=w*pq;self.wy.append(wy)
            mx=L(0)
            for start in range(0,n*N,40):
                end=min(n*N,start+40);xx=x[start:end]
                g=1 if j==0 else B(xx,rat(a))
                residual=xx.sqrt()*(pnodes[start:end]+(K(xx[:,None],y[None,:])*wy[None,:]).sum()-g)
                mx=max(mx,np.max(residual.absmax()))
            node=rat(exact(mx))+rat(REL*F(5,8))
            analytic=125*rat(F(5,8))*candidate_norm+(1 if j==0 else 125*70)
            e=rat(F(8,3))*rat(F(6,5))*(LEB*node+rat(INTERP)*analytic)
            require(e,hi=F(1,10**8));self.err.append(e)
            self.norm.append(candidate_norm+e)
            self.low.append(rat(exact(np.min(lowerbound.l)))-26*e)
            self.first.append(rat(exact(l1.u[0]))+26*e)
        self.pmid=(Wmid(y)*D(y)*self.wy[0]).sum().wide(rat(ABS)+rat(F(13,2))*self.err[0])
        print('anchor',float(a),'cells',n,'errors',self.err,'h lower',self.low[0],'k norm',self.norm[1],'Pmid',self.pmid,flush=True)
    def continuation(self,b):
        a=self.a;assert a<=b<=self.cells[1]
        width=rat(b-a)
        dh=rat(F(8,3))*STRIP*self.first[0]*width
        dk=rat(F(8,3))*(rat((b/a)**10-1)*rat(F(13,8))*self.norm[1]+STRIP*self.first[1]*width)
        lo=self.low[0]-26*dh;kn=self.norm[1]+dk
        require(lo,lo=F(1,50));require(kn,hi=5)
        p=self.pmid.wide(rat(F(13,2))*dh+6*self.first[0]*width);require(p,lo='1.1',hi='1.5')
        err=ROW*(self.err[0]+dh)+GAPSTRIP*self.first[0]*width+rat(REL*GAPROW)
        return err,lo,kn,p
    def integral(self,x,j,e):
        a=[]
        for start in range(0,x.l.size,32):
            a.append((K(x[start:start+32,None],self.y[None,:])*self.wy[j][None,:]).sum())
        return cat(a).wide(e)
    def gap(self,dlo,dhi,tlo,thi,eh,C=False):
        d=box(dlo,dhi);t=box(tlo,thi);n=10
        v=ar([F(2*i+1,2*n)+z/(2*n) for i in range(n) for z in u]);vw=ar([z/(2*n) for i in range(n) for z in uw]);x=t+(d-t)*v
        x=Interval(np.maximum(0,x.l),x.u)
        p=H*x;q=H*t;den=((1+p.sq())*(1+q.sq())).sqrt()
        sin=(p-q)/den;cos=(1+p*q)/den;ds=(d-t)*D(x)*vw
        rh=1-self.integral(x,0,eh)
        ih=(ds*sin*rh).sum().wide(rat(OUT));jh=(ds*cos*rh).sum().wide(rat(OUT))
        if not C:return ih,jh
        assert dlo==dhi==self.a
        rc=B(x,d)-self.integral(x,1,ROW*self.err[1]+rat(REL*GAPROW))
        ic=(ds*sin*rc).sum().wide(rat(OUT));jc=(ds*cos*rc).sum().wide(rat(OUT))
        return ih,jh,ic,jc

def schur_restricted():
    # Full rectangle [3/2000,1]^2; every d>=3/2000 restricts this operator.
    a=[F(3,2000)]
    while a[-1]<1:a.append(min(F(1),a[-1]*F(33,32)))
    lo=ar(a[:-1]);hi=ar(a[1:]);boxes=Interval(lo.l,hi.u)
    w=2*(hi.sqrt()-lo.sqrt())
    mx=F(0)
    for i in range(0,len(a)-1,32):
        x=boxes[i:i+32];b=K(x[:,None],boxes[None,:]);row=hi[i:i+32].sqrt()*(b*w[None,:]).sum()
        mx=max(mx,exact(np.max(row.u)))
    assert mx<F(527,1000)
    print('independent restricted weighted Schur PASS:',len(a)-1,'cells, upper',float(mx),flush=True)

def run(start=0,stop=13):
    schur_restricted()
    lo=F('0.0015');hi=F('0.00155');tmax=F('0.00000001');ns=12
    assert 0<=start<stop<=ns+1
    sd=rat(lo).sqrt();require(rat(F(9,5))/sd+22,hi=ROW);require(rat(F(9,10))/sd+11,hi=STRIP);assert F(9,10)/lo+11<=GAPSTRIP
    assert F(9,10)*7+11<GAPROW
    results=[]
    for i in range(start,stop):
        a=lo+(hi-lo)*i/ns;b=lo+(hi-lo)*min(i+1,ns)/ns
        sol=Approx(a);e,h,k,p=sol.continuation(b)
        ih,jh=sol.gap(a,b,0,tmax,e);require(ih,lo='0.0000000028',hi='0.0000000037')
        print('slab',i,'I_h',ih,'h',h,'k',k,'Pmid',p,flush=True)
        if i in (0,ns):
            ih,jh,ic,jc=sol.gap(a,a,0,tmax,ROW*sol.err[0]+rat(REL*GAPROW),True)
            d=rat(a);t=box(0,tmax);p0=H*d;q0=H*t;den=((1+p0.sq())*(1+q0.sq())).sqrt()
            sin=(p0-q0)/den;cos=(1+p0*q0)/den
            bn=ih/(sin+ic);g=2*(jh-bn*(cos+jc))
            require(g,hi=0) if i==0 else require(g,lo=0)
            print('FACE',i,'I_h,J_h,I_C,J_C',ih,jh,ic,jc,'b',bn,'G',g,flush=True)
        results.append((i,ih))
    print('PASS all requested slabs',start,stop,flush=True)
if __name__=='__main__':run(*map(int,sys.argv[1:]))
