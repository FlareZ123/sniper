"""Exact dyadic interval certificates for q-SGS numerical frontier, fixed q.
All accepting comparisons use Python integers. NumPy float factorizations
only propose dyadic changes of coordinates and polynomial trial vectors.
"""
import math, sys, time
from fractions import Fraction as F
import numpy as np
import scipy.linalg as sla

BITS=100; S=1<<BITS
# intervals as lower and upper integer multiples of 2^-BITS

def I(x):
    x=F(x); a=x.numerator*S; b=x.denominator
    return a//b, -((-a)//b)
def add(a,b): return a[0]+b[0],a[1]+b[1]
def neg(a): return -a[1],-a[0]
def sub(a,b): return add(a,neg(b))
def mul(a,b):
    c=(a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1])
    if any(isinstance(x,np.ndarray) for x in c):return np.minimum(np.minimum(c[0],c[1]),np.minimum(c[2],c[3]))//S,-((-np.maximum(np.maximum(c[0],c[1]),np.maximum(c[2],c[3])))//S)
    return min(c)//S,-((-max(c))//S)
def div(a,b):
    assert b[0]>0
    return mul(a,(S*S//b[1],-((-S*S)//b[0])))
def times(a,k): return (a[0]*k,a[1]*k) if k>=0 else (a[1]*k,a[0]*k)
def powi(a,k):
    assert k>=0
    b=I(1)
    while k:
        if k&1:b=mul(a,b)
        a=mul(a,a);k>>=1
    return b
def up(a):return a[1]
def mag(a):return np.maximum(np.abs(a[0]),np.abs(a[1]))
def center(a):return (a[0]+a[1])//2

def iz(shape):return np.zeros(shape,dtype=object),np.zeros(shape,dtype=object)
def asfloat(a):return np.array(center(a),dtype=float)/float(S)
def arrI(x): # exact dyadic rounded floating proposal (NOT proof data)
    a=np.asarray(x); b=np.empty(a.shape,dtype=object)
    for k in np.ndindex(a.shape): b[k]=round(float(a[k])*(1<<45))*(S>>45)
    return b,b.copy()
def mm(a,b):
    ma,mb=center(a),center(b); ra=np.maximum(ma-a[0],a[1]-ma);rb=np.maximum(mb-b[0],b[1]-mb)
    c=ma@mb;d=np.abs(ma)@rb+ra@np.abs(mb)+ra@rb
    return (c-d)//S,-((-(c+d))//S)
def trans(a):return a[0].T,a[1].T

def congr(a,p): # exact dyadic p, one final rounding
    x=p.T@a[0]@p if np.array_equal(a[0],a[1]) else None
    if x is not None:return x//(S*S),-((-x)//(S*S))
    m=center(a);r=np.maximum(m-a[0],a[1]-m);x=p.T@m@p;d=np.abs(p).T@r@np.abs(p)
    return (x-d)//(S*S),-((-(x+d))//(S*S))
def congerr(r,p):return -((-(np.abs(p).T@r@np.abs(p)))//(S*S))
def norminf(a):return int(np.max(np.sum(np.abs(a),axis=1)))
def norm2upper(a): # scaled integer upper bound for Euclidean norm of pointwise absolute bounds
    x=sum(int(t)**2 for t in np.asarray(a).flat);return math.isqrt(x)+1

def prod(a):
    b=I(1)
    for x in a:b=mul(b,x)
    return b

def exact_product(p,start,step,M,rho=None):
    # product of 1-p^(start+step*j), or 1+rho*p^(start+step*j)
    sign=F(-1) if rho is None else F(rho)
    a=prod([add(I(1),I(sign*p**(start+step*j))) for j in range(M)])
    tail=abs(sign)*p**(start+step*M)/(1-p**step)
    assert tail<F(1,2)
    if sign<=0:return mul(a,(I(1-tail)[0],S))
    return mul(a,(S,I(1/(1-tail))[1]))

class Cert:
 def __init__(self,p,rho,N,Z):
    self.p=F(p);p=self.p;self.rho=F(rho);rho=self.rho;self.N=N;self.Z=F(Z);Z=self.Z
    self.pp=[I(p**i) for i in range(2*N+5)]
    self.G=iz((N,N));gg=[I(p**(i*i)) for i in range(N)]
    for i in range(N):
     for j in range(N):
      self.G[0][i,j],self.G[1][i,j]=gg[abs(i-j)]
    self.C=exact_product(p,2,2,250)
    D=exact_product(p,1,2,250)
    self.g=mul(self.C,mul(D,D))[0]
    self.M=I(1+2*(p+p**4/(1-p**5)))[1]
    c=[I(1)]
    for k in range(1,N):c.append(mul(c[-1],I(p**(2*k-1)/(1-p**(2*k)))))
    T=iz((N,N))
    for i in range(N):
     for j in range(i+1):T[0][i,j],T[1][i,j]=c[i-j]
    self.SN=mul(mm(trans(T),T),self.C)
    self.lam=exact_product(p,1,1,500,rho)
    self.SL=mul(self.SN,self.lam)
    self.DG=mul(sub(self.SN,self.G),self.lam)
    # for n>=N compare L_n to lambda; product of inserted factors and missing factors
    # |rho| <= R; baseline denominators >= d=min(1,1+rho*p).
    d=min(F(1),1+rho*p);R=abs(rho)
    # both finite baseline product and lambda <= U, all n>=N
    U=F(self.lam[1],S)/(1-R*p**N/(1-p));assert R*p**N/(1-p)<F(1,2)
    a=Z*N*p**N/d; assert a<F(1,2) and F(N+1,N)*p<1
    # |L_n-lambda| <= U*(2*Z*n*p^n/d + 2*R*p^n/(1-p))
    # L'_n <= 2U*n*p^n/d
    A=2*U*(Z/d+R/(1-p));A1=2*U/d
    # Gaussian row sum of p^(d^2-|d|) <= 3+2*p^2/(1-p^4)
    W=3+2*p**2/(1-p**4)
    assert F(N+1,N)*p*p<1
    self.r=I(A*(2*N+3)*p**(2*N)*W)[1]; self.rp=I(A1*(2*N+3)*p**(2*N)*W)[1]
    # upper bound norm B'_s: max_n L_n'(Z) * Gaussian row sum
    self.lp=0
    for n in range(1,N):
     u,v=self.mom(n,Z,F(0),0,True);self.lp=max(self.lp,v)
    self.lp=max(self.lp,I(A1*N*p**N)[1]);self.lp=-((-self.lp*self.M)//S)
    self.base=mul(self.lam,(self.g,self.g))[0]
    assert self.r<self.base//100, (float(self.r/S),float(self.base/S))
 def mom(self,n,c,h,D,onlyder=False):
    # Taylor coefficients of L_n(c+h*t), plus exact positive-tail bounds
    if n==0:
     return ([I(1/(1+self.rho)) if self.rho>-1 else I(0)]+[I(0)]*D,0,0)
    if n==1:
     return (I(0) if onlyder else ([I(1)]+[I(0)]*D,0,0))
    a=mul(I(c),self.pp[n]);b=mul(I(h),self.pp[n]);one=I(1)
    if self.rho==0:
     f=add(one,a);fp=add(f,b);m=n-1
     if onlyder:return times(mul(self.pp[n],powi(f,m-1)),m)
     co=[mul(times(powi(f,m-k),math.comb(m,k)),powi(b,k)) if k<=m else I(0) for k in range(D+1)]
     val=powi(fp,m);der=times(mul(b,powi(fp,m-1)),m)
    else:
     co=[one]+[I(0)]*D;val=one;ds=I(0)
     for j in range(1,n):
      f=add(add(one,mul(I(self.rho),self.pp[j])),a);fp=add(f,b)
      ds=add(mul(ds,fp),mul(val,self.pp[n] if onlyder else b));val=mul(val,fp)
      if not onlyder:co=[mul(co[0],f)]+[add(mul(co[k],f),mul(co[k-1],b)) for k in range(1,D+1)]
     if onlyder:return ds
     der=ds
    return co,max(0,val[1]-sum(x[0] for x in co)),max(0,der[1]-sum(k*x[0] for k,x in enumerate(co)))
 def matrices(self,s,a,b,D,eta=F(0),n=None):
    N=self.N if n is None else n;c=(a+b)/2;h=(b-a)/2
    mom=[self.mom(k,c,h,D) for k in range(s+2*N-1)]
    mats=[iz((N,N)) for k in range(D+1)];rem=np.zeros((N,N),dtype=object);remp=rem.copy()
    for i in range(N):
     for j in range(i+1):
      g=(self.G[0][i,j],self.G[1][i,j]);co,r,rp=mom[s+i+j]
      for k in range(D+1):
       v=mul(g,co[k]);mats[k][0][i,j]=mats[k][0][j,i]=v[0];mats[k][1][i,j]=mats[k][1][j,i]=v[1]
      rem[i,j]=rem[j,i]=mul(g,(0,r))[1];remp[i,j]=remp[j,i]=mul(g,(0,rp))[1]
    if n is None:mats[0]=add(mats[0],sub(self.DG,mul(self.SL,I(eta))))
    return mats,rem,remp
 def pd(self,s,a,b,eta=F(1,100),D=3):
    A,E,_=self.matrices(s,a,b,D,eta)
    try:R=sla.solve_triangular(sla.cholesky(asfloat(A[0]),lower=True).T,np.eye(self.N),lower=False)
    except (ValueError,np.linalg.LinAlgError):return False
    P=arrI(R)[0];B=[congr(m,P) for m in A];ident=np.eye(self.N,dtype=object)*S
    M=mag(sub(B[0],(ident,ident)))+sum((mag(x) for x in B[1:]),start=np.zeros(ident.shape,dtype=object))+congerr(E,P)
    return norminf(M)<S and mul(self.lam,(self.g,self.g))[0]*eta>self.r
 def neg(self,s,a,b,n=14,D=3):
    # true finite principal block: no Gaussian correction
    A,E,_=self.matrices(s,a,b,D,n=n)
    vals,vec=np.linalg.eigh(asfloat(A[0]));v=arrI(vec[:,0,None])[0]
    if vals[0]>=0:return False
    coeff=[congr(m,v) for m in A];err=congerr(E,v)
    return int(coeff[0][1][0,0])+sum(int(mag(x)[0,0]) for x in coeff[1:])+int(err[0,0])<0
 def deriv(self,a,b,delta,D=5):
    # derivative of full Schur scalar; caller certifies B3>=delta I throughout
    N=self.N;A,E,Ep=self.matrices(1,a,b,D);h=(b-a)/2
    A0=asfloat(A[0]);D0=A0[1:,1:]
    try:
     L=sla.cholesky(D0,lower=True);R=sla.solve_triangular(L.T,np.eye(N-1),lower=False)
     v=np.r_[1.,-sla.cho_solve((L,True),A0[1:,0])]
    except (ValueError,np.linalg.LinAlgError):return False
    P=np.zeros((N,N));P[:,0]=v;P[1:,1:]=R;P=arrI(P)[0]
    M=[congr(m,P) for m in A];E=congerr(E,P);Ep=congerr(Ep,P)
    ident=np.eye(N-1,dtype=object)*S
    bot=lambda m:(m[0][1:,1:],m[1][1:,1:])
    # D(t)>=d I in transformed coordinates
    er=mag(sub(bot(M[0]),(ident,ident)))+sum((mag(bot(x)) for x in M[1:]),start=np.zeros(ident.shape,dtype=object))+E[1:,1:]
    d=S-norminf(er)
    if d<=0:return False
    # polynomial trial u(t) in transformed coordinates, exact dyadic coefficients
    mf=[asfloat(m) for m in M];w=[]
    for k in range(D+1):
     rhs=mf[k][1:,0].copy()
     for j in range(1,k+1):rhs+=mf[j][1:,1:]@w[k-j]
     w.append(-np.linalg.solve(mf[0][1:,1:],rhs))
    U=[arrI(np.r_[1. if k==0 else 0.,w[k]][:,None]) for k in range(D+1)]
    # polynomial matrix-vector multiply
    def mvpoly(A,U):
     out=[iz((N,1)) for _ in range(len(A)+len(U)-1)]
     for i,m in enumerate(A):
      for j,u in enumerate(U):out[i+j]=add(out[i+j],mm(m,u))
     return out
    ua=sum((mag(u) for u in U),start=np.zeros((N,1),dtype=object))
    r=sum((mag(t)[1:,:] for t in mvpoly(M,U)),start=np.zeros((N-1,1),dtype=object))+(-((-E[1:,:]@ua)//S))
    W=I(F(norm2upper(r),d))[1] # norm of true transformed correction
    Mp=[times(M[k],k) for k in range(1,D+1)]
    MU=mvpoly(Mp,U);mpu=sum((mag(t)[1:,:] for t in MU),start=np.zeros((N-1,1),dtype=object))+(-((-Ep[1:,:]@ua)//S))
    e=[iz((1,1)) for _ in range(len(MU)+len(U)-1)]
    for i,u in enumerate(U):
     for j,t in enumerate(MU):e[i+j]=add(e[i+j],mm(trans(u),t))
    q=int(e[0][1][0,0])+sum(int(mag(x)[0,0]) for x in e[1:])
    q+=int(-((-(ua.T@Ep@ua)[0,0])//(S*S)))
    dp=norminf(sum((mag(bot(x)) for x in Mp),start=np.zeros(ident.shape,dtype=object))+Ep[1:,1:])
    q+=I(2*F(W,S)*F(norm2upper(mpu),S)+F(W,S)**2*F(dp,S))[1]
    # V_N in original infinite Gaussian extension: bound ||V_N||^2
    vv=-((-np.abs(P)@ua)//S);pnorm=norm2upper(vv)
    # Frobenius upper bound for bottom columns of P
    pr=norm2upper(np.abs(P[:,1:]));pnorm+=I(F(pr,S)*F(W,S))[1]
    VN2=F(self.M,self.g)*F(pnorm,S)**2
    rr=F(self.r,S)/delta
    error=h*VN2*(F(self.lp,S)*(2*rr+rr*rr)+F(self.rp,S))
    return q+I(error)[1]<0



def cover(a,b,test,name,maxdepth=22):
    start=time.time();counts={};stack=[(F(a),F(b),0)]
    while stack:
        a,b,d=stack.pop()
        if test(a,b):counts[d]=counts.get(d,0)+1
        else:
            assert d<maxdepth,(name,a,b,d)
            c=(a+b)/2;stack.extend([(c,b,d+1),(a,c,d+1)])
    print(name,'passed',sum(counts.values()),'maxdepth',max(counts),'sec',round(time.time()-start,2),flush=True)
    return counts

def permanent(q,rho,Z):
    # Exact first shifted 3x3 determinant. Positive nonleading coefficients
    # and negative leading coefficient imply negativity for all z >= Z.
    import itertools
    def pm(a,b):
        c=[F(0)]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):c[i+j]+=x*y
        return c
    h=[None,[F(1)]]
    for n in range(2,6):
        a=[F(1)]
        for j in range(1,n):a=pm(a,[rho*q**j+q**n,F(1)])
        h.append(a)
    d=[F(0)]*7
    for p in itertools.permutations(range(3)):
        a=[F(1)];sign=(-1)**sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))
        for i,j in enumerate(p):a=pm(a,h[1+i+j])
        for i,x in enumerate(a):d[i]+=sign*x
    while d[-1]==0:d.pop()
    assert len(d)==5 and d[-1]<0 and all(x>0 for x in d[:-1])
    assert sum(x*Z**i for i,x in enumerate(d))<0
    print('permanent upper exclusion at',Z,flush=True)

def replay_43():
    p=F(3,4);rho=F(0);C=Cert(p,rho,58,26);E=Cert(p,rho,92,26)
    cover(0,24,lambda a,b:C.pd(0,a,b,F(1,1000)), 'B0')
    cover(0,24,lambda a,b:C.pd(3,a,b,F(1,4)), 'B3')
    cover(0,22,lambda a,b:C.pd(1,a,b,F(1,100000)), 'B1')
    delta=F(C.base,4*S)-F(C.r,S)
    cover(22,24,lambda a,b:E.deriv(a,b,delta,5),'derivative')
    Q=Cert(p,rho,58,300)
    cover(24,300,lambda a,b:Q.neg(1,a,b,n=18,D=5),'negative')
    permanent(1/p,rho,F(300))
    C=Cert(p,rho,64,26)
    a,b=F(116,5),F(2321,100)
    assert C.pd(1,a,a,F(1,100000000)) and C.neg(1,b,b,50,D=3)
    print('strict bracket',a,b,flush=True)

def replay_point(p,rho,l,Z,a,b,T,N=64,Nd=96):
    # rho=-1 is the limiting shifted problem, so use B2 instead of B0.
    assert rho>=-1
    C=Cert(p,rho,N,Z);E=Cert(p,rho,Nd,Z)
    s=2 if rho==-1 else 0
    eta0=F(1,1000);eta3=F(1,10);eta1=F(1,10000000)
    cover(0,Z,lambda a,b:C.pd(s,a,b,eta0),f'B{s}')
    cover(0,Z,lambda a,b:C.pd(3,a,b,eta3),'B3')
    cover(0,l,lambda a,b:C.pd(1,a,b,eta1),'B1')
    delta=eta3*F(C.base,S)-F(C.r,S)
    cover(l,Z,lambda a,b:E.deriv(a,b,delta,5),'derivative')
    Q=Cert(p,rho,N,T)
    cover(Z,T,lambda a,b:Q.neg(1,a,b,n=min(30,N),D=5),'negative')
    permanent(1/p,rho,T)
    assert C.pd(1,a,a,F(1,100000000)) or E.pd(1,a,a,F(1,100000000))
    assert E.neg(1,b,b,min(60,Nd),D=3)
    print('strict bracket',a,b,flush=True)

if __name__=='__main__':
    choice=sys.argv[1] if len(sys.argv)>1 else 'both'
    assert choice in ('both','limit','mixed','rho0')
    if choice=='rho0':replay_43() # independent confirmation of Agent 7, not a new slice
    if choice in ('both','limit'):
        replay_point(F(3,4),F(-1),F(10),F(23,2),F(264,25),F(1057,100),F(100))
    if choice in ('both','mixed'):
        replay_point(F(3,4),F(-1,2),F(16),F(35,2),F(409,25),F(1637,100),F(300))
