#!/usr/bin/env python3
"""Independent Taylor--Gauss product quadrature certificate for Finch Q3.
All numerical proposals are untrusted; Fractions certify rational nodes,
moments, and interpolation constants. IEEE binary80 outward arithmetic
certifies the Fredholm residual and final decimal brackets. Run without -O.
"""
import os
os.environ.setdefault('OPENBLAS_NUM_THREADS','2')
from fractions import Fraction as F
import numpy as np
import scipy.linalg as la
import mpmath as mp
L=np.longdouble
assert np.finfo(L).nmant>=63
INF=L('inf')
def dn(x): return np.nextafter(x,-INF)
def up(x): return np.nextafter(x,INF)
class I:
    def __init__(self,a,b=None): self.a,self.b=np.broadcast_arrays(np.asarray(a,dtype=L),np.asarray(a if b is None else b,dtype=L))
    def __add__(x,y):
        y=ii(y); return I(dn(x.a+y.a),up(x.b+y.b))
    __radd__=__add__
    def __neg__(x): return I(-x.b,-x.a)
    def __sub__(x,y): return x+-ii(y)
    def __rsub__(x,y): return ii(y)+-x
    def __mul__(x,y):
        y=ii(y); p=[x.a*y.a,x.a*y.b,x.b*y.a,x.b*y.b]; return I(dn(np.minimum.reduce(p)),up(np.maximum.reduce(p)))
    __rmul__=__mul__
    def __truediv__(x,y):
        y=ii(y); assert np.all(y.a>0); return x*I(dn(1/y.b),up(1/y.a))
    def __rtruediv__(x,y): return ii(y)/x
    def sq(x):
        a=np.where(x.a>=0,x.a*x.a,np.where(x.b<=0,x.b*x.b,0)); b=np.maximum(x.a*x.a,x.b*x.b); return I(np.maximum(0,dn(a)),up(b))
    def sqrt(x):
        assert np.all(x.a>=0); a=np.maximum(0,dn(np.sqrt(x.a))); b=np.where(x.b==0,0,up(np.sqrt(x.b)))
        while np.any((a>0)&(up(a*a)>x.a)): a=np.where((a>0)&(up(a*a)>x.a),dn(a),a)
        while np.any((x.b>0)&(dn(b*b)<x.b)): b=np.where((x.b>0)&(dn(b*b)<x.b),up(b),b)
        return I(a,b)
    def p32(x): return x*x.sqrt()
    def absmax(x): return np.maximum(abs(x.a),abs(x.b))
    def __getitem__(x,k): return I(x.a[k],x.b[k])
    def sum(x,axis=-1):
        a=np.moveaxis(x.a,axis,-1); b=np.moveaxis(x.b,axis,-1)
        while a.shape[-1]>1:
            n=a.shape[-1]; h=n//2; aa=dn(a[...,:2*h:2]+a[...,1:2*h:2]); bb=up(b[...,:2*h:2]+b[...,1:2*h:2])
            if n%2: aa=np.concatenate((aa,a[...,-1:]),axis=-1); bb=np.concatenate((bb,b[...,-1:]),axis=-1)
            a,b=aa,bb
        return I(a[...,0],b[...,0])
    def widen(x,e):
        e=ii(e); assert np.all(e.a>=0); return I(dn(x.a-e.b),up(x.b+e.b))
    def mid(x): return (x.a+x.b)/L(2)
    def __repr__(x): return '['+str(x.a)+', '+str(x.b)+']'
def ii(x): return x if isinstance(x,I) else I(x)
def exact(x): return F(*L(x).as_integer_ratio())
def rat(q):
    q=F(q); x=L(str(q.numerator))/L(str(q.denominator)); a=b=x
    while exact(a)>q:a=dn(a)
    while exact(b)<q:b=up(b)
    return I(a,b)
def ar(qs):
    vals=[rat(q) for q in qs];return I(np.array([q.a for q in vals]),np.array([q.b for q in vals]))
def check(x,lo,hi): assert exact(x.a)>F(lo) and exact(x.b)<F(hi),(x,lo,hi)
def bound(x,hi): assert exact(x.b)<F(hi),(x,hi)
r=I(3).sqrt(); H=2-r
def J(p,q):
    pq=p*q; B=p.sq()+pq+q.sq()-r*pq*(p+q)+pq.sq()
    return q.sq()*(r-q).sq()*(1+p.sq()).p32()/(8*(1+q.sq()).p32()*B.p32())
def K(x,y):
    p=H*x;q=H*y; P=(1-r*p)/(r+p);Q=(1-r*q)/(r+q);j=4/(r+q).sq()
    return H*(J(p,q)+J(P,q)+j*(J(p,Q)+J(P,Q)))
def geom(d,ratio):
    a=[F(d)]
    while a[-1]<1:a.append(min(F(1),a[-1]*ratio))
    return a
def schur():
    xs=geom(F(1,10**12),F(21,20)); ys=[F(0)]+geom(F(1,10**15),F(21,20))
    xi=I(ar(xs[:-1]).a,ar(xs[1:]).b); yi=I(ar(ys[:-1]).a,ar(ys[1:]).b)
    w=2*(ar(ys[1:]).sqrt()-ar(ys[:-1]).sqrt()); M=L(0)
    for i in range(0,len(xs)-1,32):
        a=xi[i:i+32]; z=(K(a[:,None],yi[None,:])*w[None,:]).sum()*a.sqrt(); M=max(M,np.max(z.b))
    a=ar([F(i,1000) for i in range(1000)]);b=ar([F(i+1,1000) for i in range(1000)])
    model=rat(F(3,8000))*(2*(1+b.sq().sq())/(1+a.sq()+a.sq().sq()).p32()).sum()
    bound(model,F(54,100)); tail=rat(F(101,100))*model+rat(F(11,10**7))*(3000+12*(1+rat(F(8,3))))
    bound(tail,F(5,8)); assert exact(M)<F(5,8),(M,tail)
    print('Schur',M,'tail',tail,flush=True)
N=32; Q=40; M=2*Q-N; den=2**220; mp.mp.dps=100
rnd=lambda x:F(int(mp.nint(x*den)),den)
z=[rnd(mp.cos(mp.pi*(2*i+1)/(2*N))) for i in range(N)]
zz,ww=mp.gauss_quadrature(Q,'legendre'); u=[rnd(x) for x in zz]; w=[rnd(x) for x in ww]
assert all(-1<x<1 for x in z+u) and len(set(z))==N and all(x>0 for x in w)
DEL=F(1,2**200)
for k in range(2*Q):assert abs(sum((a*b**k for a,b in zip(w,u)),F(0))-(F(0) if k%2 else F(2,k+1)))<DEL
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
def cq(x):
    a=[F(1),x]
    for k in range(2,N):a.append(2*x*a[-1]-a[-2])
    return a
az=[cq(x) for x in z]; bt=[[F(1 if k==0 else 2,N)*az[i][k] for i in range(N)] for k in range(N)]
eps=max(sum(abs(sum(bt[k][i]*az[i][j] for i in range(N))-int(k==j)) for j in range(N)) for k in range(N))
assert eps<F(1,2**180)
BT=ar([v for row in bt for v in row]);BT=I(BT.a.reshape(N,N),BT.b.reshape(N,N))
grid=ar([F(i,8192) for i in range(-8192,8193)]);lmax=L(0)
for i in range(0,len(grid.a),128):
    C=cheb(grid[i:i+128]); D=(C[:,:,None]*BT[None,:,:]).sum(axis=1); lmax=max(lmax,np.max(I(0,D.absmax()).sum().b))
leb=rat(exact(lmax))/(1-rat(F((N-1)**2,8192)))+rat(F(2*N,2**180-1));bound(leb,5)
print('Lebesgue',leb,'moment tests',2*Q,flush=True)
R=F(2,9); tail=R**(M+1)/(1-R)
REL=F(128)*4096*tail+F(16)*4096*DEL*2**60/(1-R)
assert REL<F(1,10**22)
def val(c,mat): return (I(c[:,None,:])*mat[None,:,:]).sum()
def end(d):
    cs=geom(d,F(5,4)); m=[(a+b)/2 for a,b in zip(cs,cs[1:])];b=[(bb-aa)/2 for aa,bb in zip(cs,cs[1:])]; nc=len(m)
    x=ar([mm+bb*v for mm,bb in zip(m,b) for v in z]);y=ar([mm+bb*v for mm,bb in zip(m,b) for v in u]); W=ar([bb*v for bb in b for v in w])
    X=cheb(ar(z)); Y=cheb(ar(u)); A=np.empty((nc*N,nc*N),dtype=L); wm=W.mid();ym=Y.mid()
    for i in range(0,nc*N,48):
        km=K(x[i:i+48,None],y[None,:]).mid()
        for j in range(nc):
            sl=slice(j*Q,(j+1)*Q); A[i:i+48,j*N:(j+1)*N]=km[:,sl]@(wm[sl,None]*ym)
    for j in range(nc):A[j*N:(j+1)*N,j*N:(j+1)*N]+=X.mid()
    lu=la.lu_factor(np.asarray(A,dtype=np.float64)); c=np.asarray(la.lu_solve(lu,np.ones(nc*N)),dtype=L)
    for _ in range(6): c+=la.lu_solve(lu,np.asarray(1-A@c,dtype=np.float64)).astype(L)
    c=c.reshape(nc,N); s=I(abs(c)).sum(); assert np.all(s.b<2) and exact(np.max(s.b))*3**(N-1)<2**60
    lower=I(c[:,0])-I(abs(c[:,1:])).sum(); hx=val(c,X); hy=val(c,Y);hy=I(hy.a.ravel(),hy.b.ravel());hx=I(hx.a.ravel(),hx.b.ravel())
    wy=W*hy; mx=L(0)
    for i in range(0,nc*N,32):
        t=K(x[i:i+32,None],y[None,:]); res=(hx[i:i+32]+(t*wy[None,:]).sum()-1)*x[i:i+32].sqrt();mx=max(mx,np.max(res.absmax()))
    b0=rat(exact(mx))+rat(REL*F(5,8)); e=rat(F(8,3))*rat(F(6,5))*(5*b0+rat(F(1600,7**N)))
    low=dn(np.min(lower.a)-up(37*e.b));assert low>0,(low,e,mx)
    t=ar([F(2*j+1,16)+v/16 for j in range(8) for v in u]);wt=ar([v/16 for j in range(8) for v in w]); dd=rat(d)
    Rvals=[]
    for i in range(0,8*Q,32):Rvals.append(1-(K(dd*t[i:i+32,None],y[None,:])*wy[None,:]).sum())
    rv=I(np.concatenate([v.a for v in Rvals]),np.concatenate([v.b for v in Rvals])); phi=(wt*t*rv/(1+(H*dd*t).sq()).p32()).sum()
    phiq=rat(30*REL+F(10000)*(F(1,8)**(2*Q)+DEL)/F(7,8))
    phi=phi.widen(phiq+25*e)
    print('d',d,'cells',nc,'node residual',mx,'weighted error',e,'positive lower',low,'Phi',phi,flush=True)
    return (c,cs,x,y,W,hy,wy,e,phi,s)
def run():
    schur(); a=F('0.0007708517254161');b=F('0.0007708517254169');A=end(a);B=end(b);assert A[8].b<0<B[8].a
    c,cs,x,y,W,hy,wy,e,phi,s=A; strip=rat(b-a); first=rat(exact(s.b[0]))+37*e
    err=e+rat(F(8,3))*45*first*strip
    assert np.min((I(c[:,0])-I(abs(c[:,1:])).sum()).a)>up(37*err.b)
    p=H*y;q=(1-r*p)/(r+p);D=2*H/(1+p.sq());V=2+4*(p/(1+p.sq()).sqrt()+q/(1+q.sq()).sqrt())
    erB=rat(F(16)*tail+F(4)*DEL*2**60/(1-R)); erV=16*erB
    B0=(wy*D).sum().widen(erB+2*err+first*strip);V0=(wy*D*V).sum().widen(erV+12*err+6*first*strip)
    k=8-V0; C=1/(3*k+6*B0); atom=C*k;E=atom+8*C;assert C.a>0 and atom.a>0
    hs=(I(c[0])*I(np.array([(-1)**j for j in range(N)],dtype=L))).sum(); dh=(I(c[0])*I(np.array([0]+[(-1)**(j-1)*j*j for j in range(1,N)],dtype=L))).sum()
    zeta=I(0,(strip/rat((cs[1]-cs[0])/2)).b); h=hs+dh*zeta; h=h.widen(first*(N-1)**4*zeta.sq()/2+37*err);jump=C*h
    x=H*I(rat(a).a,rat(b).b); ell=2*x*(1-x.sq()/3+x.sq().sq()/5-x.sq().sq()*x.sq()/7);ell=ell.widen(rat(F(1,10**30)))
    check(ell,'0.0004130981887441','0.0004130981887446');check(jump,'0.00046509814413','0.00046509814420');check(E,'0.66752773643232','0.66752773643242');print('PASS ell',ell,'jump',jump,'E',E,'atom',atom,flush=True)
if __name__=='__main__':run()
