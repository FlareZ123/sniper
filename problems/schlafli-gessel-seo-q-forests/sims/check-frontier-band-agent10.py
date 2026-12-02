"""Bivariate exact-dyadic Taylor boxes for the full q-SGS frontier.
Both r=sqrt(1+rho) and T=1+rho coordinates are supported. Fixed rational p=1/q.
"""
from pathlib import Path
import runpy
globals().update({k:v for k,v in runpy.run_path(str(Path(__file__).with_name("check-frontier-preconditioned-agent10.py"))).items() if not k.startswith("_")})

def fastmm(a,b):
    n=a.shape[1]
    assert n==b.shape[0] and n>0
    # For every output entry, every partial sum of products is bounded by n*mask^2.
    bits=(62-(n-1).bit_length())//2;mask=(1<<bits)-1
    assert bits>0 and n*mask*mask<2**63
    def planes(a):
        x=np.abs(a);sg=np.sign(a).astype(np.int64);L=[]
        while np.any(x):
            L.append(np.array(x&mask,dtype=np.int64)*sg);x=x>>bits
        return L
    A=planes(a);B=planes(b)
    out=np.zeros((a.shape[0],b.shape[1]),dtype=object)
    for i,x in enumerate(A):
      for j,y in enumerate(B):
        z=(x@y).astype(object);out+=z<<(bits*(i+j))
    return out

def fcongr(a,p,S):
    # p is on a 45-bit dyadic grid. Strip the common factor before products.
    div=S>>45;assert np.all(p%div==0);p=p//div;ap=np.abs(p);D=1<<90
    m=(a[0]+a[1])//2;r=np.maximum(m-a[0],a[1]-m)
    if p.shape[1]<4:
        x=p.T@m@p;d=ap.T@r@ap
    else:
        x=fastmm(fastmm(p.T,m),p);d=fastmm(fastmm(ap.T,r),ap)
    return (x-d)//D,-((-(x+d))//D)

def fcongerr(r,p,S):
    div=S>>45;assert np.all(p%div==0);p=np.abs(p//div);D=1<<90
    v=p.T@r@p if p.shape[1]<4 else fastmm(fastmm(p.T,r),p)
    return -((-v)//D)

from itertools import product

def congr(a,p):return fcongr(a,p,S)
def congerr(r,p):return fcongerr(r,p,S)
from functools import lru_cache

ZERO=(0,0)

@lru_cache(None)
def indices(D):
    ix=[(a,b) for k in range(D+1) for a in range(k+1) for b in [k-a]]
    loc={a:i for i,a in enumerate(ix)}
    pairs=[[(loc[(c,d)],loc[(a-c,b-d)]) for c in range(a+1) for d in range(b+1)] for a,b in ix]
    return ix,loc,pairs

def poly_positive_mul(P,Q,pairs):
    pl,pu=P;ql,qu=Q
    return ([sum(pl[i]*ql[j] for i,j in ij)//S for ij in pairs],
            [-((-sum(pu[i]*qu[j] for i,j in ij))//S) for ij in pairs])

def polyI(coeff,ix):
    co=[I(coeff.get(a,F(0))) for a in ix]
    return [x[0] for x in co],[x[1] for x in co]

CO=(F(131,5),F(461,20),F(29,10))

def tailrel(p,N,Z,R=F(5,4),d=F(1,4)):
    a=R*p**N/(1-p);b=Z*N*p**N/d
    assert a<F(1,2) and b<F(1,2) and F(N+1,N)*p<1
    U=1/(1-a);W=3+2*p*p/(1-p**4)
    r=2*U*(Z/d+R/(1-p))*(2*N+3)*p**(2*N)*W
    rp=2*U/d*(2*N+3)*p**(2*N)*W
    return r,rp

class Band:
 def __init__(self,p,N,Z):
    self.p=F(p);p=self.p;self.N=N;self.Z=F(Z);assert p in (F(3,4),F(2,3));self.square=p==F(3,4)
    self.pp=[I(p**i) for i in range(max(2*N+5,401))]
    self.G=iz((N,N));gg=[I(p**(i*i)) for i in range(N)]
    ii=np.arange(N);dd=np.abs(ii[:,None]-ii[None,:])
    self.G=tuple(np.array([x[k] for x in gg],dtype=object)[dd] for k in (0,1))
    self.C=exact_product(p,2,2,250);D=exact_product(p,1,2,250)
    self.g=F(mul(self.C,mul(D,D))[0],S);self.M=1+2*(p+p**4/(1-p**5))
    c=[I(1)]
    for k in range(1,N):c.append(mul(c[-1],I(p**(2*k-1)/(1-p**(2*k)))))
    T=iz((N,N))
    for i in range(N):
     for j in range(i+1):T[0][i,j],T[1][i,j]=c[i-j]
    self.T=T;self.SN=mul(mm(trans(T),T),self.C)
    self.r,self.rp=tailrel(p,N,self.Z)
    self.lambda_min=F(exact_product(p,1,1,400,F(-1))[0],S)
    # global upper ||B'_s||/lambda at 0<=z<=Z, all r in [0,3/2]
    # for n>=N use tail estimate; for earlier n use positive factor monotonicity
    mx=F(0);rho=F(5,4)
    for n in range(2,N):
     val=I(1);ds=I(0);pn=self.pp[n]
     for j in range(1,n):
      f=add(I(1),add(mul(I(rho),self.pp[j]),mul(I(self.Z),pn)))
      ds=add(mul(ds,f),mul(val,pn));val=mul(val,f)
     mx=max(mx,F(ds[1],S)/self.lambda_min)
    mx=max(mx,4*N*p**N/F(1,4))
    self.lp=mx*self.M
 def ell(self,r):
    if self.square:return F(211,20)+F(54,5)*r*r+F(37,20)*r**4
    return CO[0]+CO[1]*r+CO[2]*r*r
 def rho(self,r):return r*r-1 if self.square else r-1
 def models(self,a,b,c,d,D,n=None,needlam=True):
    # r=(a+b)/2+(b-a)/2*x, w=(c+d)/2+(d-c)/2*y
    # All coefficients except the constant rho are nonnegative; all factors' constants are positive.
    a,b,c,d=map(F,(a,b,c,d));assert 0<=a<=b<=(F(1) if self.square else F(9,4)) and 0<=c<=d
    n=self.N if n is None else n;ix,loc,pairs=indices(D);L=len(ix)
    r0=(a+b)/2;rh=(b-a)/2;w0=(c+d)/2;wh=(d-c)/2
    rho0=self.rho(r0);rho1=2*r0*rh if self.square else rh;rho2=rh*rh if self.square else F(0)
    rc=polyI({(0,0):r0,(1,0):rh},ix);r2c=polyI({(0,0):r0*r0,(1,0):rho1,(2,0):rho2},ix)
    # exact z coefficients of ell(r)*w
    el=[(F(211,20) if k==0 else F(0))+
        (F(54,5)*math.comb(2,k)*r0**(2-k)*rh**k if k<=2 else F(0))+
        F(37,20)*math.comb(4,k)*r0**(4-k)*rh**k for k in range(5)]
    if not self.square:el=[CO[0]+CO[1]*r0+CO[2]*r0*r0,(CO[1]+2*CO[2]*r0)*rh,CO[2]*rh*rh]
    zc=polyI({(k,j):el[k]*(w0 if j==0 else wh) for k in range(len(el)) for j in range(2)},ix)
    Z=self.ell(b)*d;Zp=self.ell(b)*wh
    one=([S]+[0]*(L-1),[S]+[0]*(L-1))
    # baseline factor 1+rho*p^j, coefficients and values at upper corner
    fac=[None];fup=[None]
    jmax=max(2*n+3,400 if needlam else 0)
    for j in range(1,jmax+1):
     pi=self.pp[j]
     fc=[ZERO]*L;fc[0]=add(I(1),mul(I(rho0),pi));assert fc[0][0]>0
     if (1,0) in loc:fc[loc[1,0]]=mul(I(rho1),pi)
     if (2,0) in loc:fc[loc[2,0]]=mul(I(rho2),pi)
     fac.append(([x[0] for x in fc],[x[1] for x in fc]))
     fup.append(add(I(1),mul(I(self.rho(b)),pi)))
    # positive polynomial model and exact upper-corner value/derivative imply tails
    def pack(P,val,der,err=0):
     l,u=P
     rr=max(0,val[1]-sum(l))+err
     rp=max(0,der[1]-sum(bb*x for (aa,bb),x in zip(ix,l)))
     return P,rr,rp
    # lambda, r*lambda, r^2*lambda: truncate product at 400 and bound absolute remainder
    lam=None
    if needlam:
     P=one;val=I(1)
     for j in range(1,401):P=poly_positive_mul(P,fac[j],pairs);val=mul(val,fup[j])
     # actual lambda can be smaller than finite product; uniform missing tail bound
     t=F(5,4)*self.p**401/(1-self.p);assert t<F(1,2)
     er=mul(val,I(2*t))[1]
     lam=[pack(P,val,I(0),er)]
     if self.square:lam += [pack(poly_positive_mul(P,rc,pairs),mul(val,I(b)),I(0),mul((0,er),I(b))[1]),pack(poly_positive_mul(P,r2c,pairs),mul(val,I(b*b)),I(0),mul((0,er),I(b*b))[1])]
    # n=0 treated as a special corner (constant 1 after r-congruence), n=1=1
    moms=[None];rmoms=[None];dmax=F(0)
    for k in range(1,2*n+3):
     pi=self.pp[k];zz=[mul((l,u),pi) for l,u in zip(*zc)];zl,zu=[x[0] for x in zz],[x[1] for x in zz]
     zup=mul(I(Z),pi);zder=mul(I(Zp),pi)
     P=one;val=I(1);der=I(0)
     for j in range(1,k):
      fl,fu=fac[j];factor=([x+y for x,y in zip(fl,zl)],[x+y for x,y in zip(fu,zu)])
      P=poly_positive_mul(P,factor,pairs)
      v=add(fup[j],zup);der=add(mul(der,v),mul(val,zder));val=mul(val,v)
     moms.append(pack(P,val,der))
     if self.square:rmoms.append(pack(poly_positive_mul(P,rc,pairs),mul(val,I(b)),mul(der,I(b))))
    return ix,loc,pairs,lam,moms,rmoms,wh,Z
 def matrices(self,s,box,D,eta=F(0),n=None,finite=False,model=None):
    a,b,c,d=box;N=self.N if n is None else n
    if model is None:model=self.models(*box,D,n=N,needlam=not finite)
    ix,loc,pairs,lam,moms,rmoms,wh,Z=model
    L=len(ix);G=(self.G[0][:N,:N],self.G[1][:N,:N]);ii=np.arange(N);ns=s+ii[:,None]+ii[None,:]
    # moment zero filled with 0; corner is set below after congruence by diag(r,1,...)
    dat=[(([0]*L,[0]*L),0,0)]+moms[1:];rd=[(([0]*L,[0]*L),0,0)]+rmoms[1:]
    DG=None if finite else sub(mul(self.SN,I(1-eta)),self.G)
    M=[]
    for k in range(L):
     A=mul(G,tuple(np.array([u[0][t][k] for u in dat],dtype=object)[ns] for t in (0,1)))
     if s==0 and self.square:
      off=mul((G[0][0,1:],G[1][0,1:]),tuple(np.array([u[0][t][k] for u in rd],dtype=object)[ns[0,1:]] for t in (0,1)))
      for t in (0,1):A[t][0,1:]=A[t][1:,0]=off[t];A[t][0,0]=S if k==0 else 0
     if not finite:
      C=mul(DG,(lam[0][0][0][k],lam[0][0][1][k]))
      if s==0 and self.square:
       off=mul((DG[0][0,1:],DG[1][0,1:]),(lam[1][0][0][k],lam[1][0][1][k]))
       v=mul((DG[0][0,0],DG[1][0,0]),(lam[2][0][0][k],lam[2][0][1][k]))
       for t in (0,1):C[t][0,1:]=C[t][1:,0]=off[t];C[t][0,0]=v[t]
      A=add(A,C)
     M.append(A)
    err=mul(G,(np.zeros((N,N),dtype=object),np.array([u[1] for u in dat],dtype=object)[ns]))[1]
    errp=mul(G,(np.zeros((N,N),dtype=object),np.array([u[2] for u in dat],dtype=object)[ns]))[1]
    if s==0 and self.square:
     e=mul((G[0][0,1:],G[1][0,1:]),(np.zeros(N-1,dtype=object),np.array([u[1] for u in rd],dtype=object)[ns[0,1:]]))[1]
     ep=mul((G[0][0,1:],G[1][0,1:]),(np.zeros(N-1,dtype=object),np.array([u[2] for u in rd],dtype=object)[ns[0,1:]]))[1]
     err[0,1:]=err[1:,0]=e;errp[0,1:]=errp[1:,0]=ep;err[0,0]=errp[0,0]=0
    if not finite:
     g=mag(DG);e=-((-g*lam[0][1])//S)
     if s==0 and self.square:
      e[0,1:]=e[1:,0]=-((-g[0,1:]*lam[1][1])//S);e[0,0]=-((-g[0,0]*lam[2][1])//S)
     err+=e
    return ix,loc,pairs,M,err,errp,wh,Z
 def pd(self,s,box,eta,D=3):
    ix,loc,pairs,A,E,_,_,_=self.matrices(s,box,D,eta)
    try:R=sla.solve_triangular(sla.cholesky(asfloat(A[0]),lower=True).T,np.eye(self.N),lower=False)
    except (ValueError,np.linalg.LinAlgError):return False
    P=arrI(R)[0];B=[congr(m,P) for m in A];ident=np.eye(self.N,dtype=object)*S
    M=mag(sub(B[0],(ident,ident)))+sum((mag(x) for x in B[1:]),start=np.zeros(ident.shape,dtype=object))+congerr(E,P)
    return norminf(M)<S and eta*self.g>self.r
 def neg(self,box,n=18,D=4):
    ix,loc,pairs,A,E,_,_,_=self.matrices(1,box,D,n=n,finite=True)
    vals,vec=np.linalg.eigh(asfloat(A[0]));v=arrI(vec[:,0,None])[0]
    if vals[0]>=0:return False
    coeff=[congr(m,v) for m in A];err=congerr(E,v)
    return int(coeff[0][1][0,0])+sum(int(mag(x)[0,0]) for x in coeff[1:])+int(err[0,0])<0
 def scalar(self,s,box,eta=F(0),D=4,delta_rel=None,mode='pos'):
    # scalar Schur test in preconditioned tail coordinates.
    # For pos, eta>0 and A is already shifted by eta*lambda*S_N; for der, eta=0.
    N=self.N;model=self.models(*box,D);ix,loc,pairs,A,E,Ep,wh,Z=self.matrices(s,box,D,eta,model=model)
    A0=asfloat(A[0]);D0=A0[1:,1:]
    try:
     L=sla.cholesky(D0,lower=True);R=sla.solve_triangular(L.T,np.eye(N-1),lower=False)
     v=np.r_[1.,-sla.cho_solve((L,True),A0[1:,0])]
    except (ValueError,np.linalg.LinAlgError):return False
    P=np.zeros((N,N));P[:,0]=v;P[1:,1:]=R;P=arrI(P)[0]
    M=[congr(m,P) for m in A];E=congerr(E,P);Ep=congerr(Ep,P)
    ident=np.eye(N-1,dtype=object)*S;bot=lambda m:(m[0][1:,1:],m[1][1:,1:])
    er=mag(sub(bot(M[0]),(ident,ident)))+sum((mag(bot(x)) for x in M[1:]),start=np.zeros(ident.shape,dtype=object))+E[1:,1:]
    d=S-norminf(er)
    if d<=0:return False
    mf=[asfloat(m) for m in M];w=[]
    for k,pair in enumerate(pairs):
     rhs=mf[k][1:,0].copy()
     for j,l in pair:
      if j:rhs+=mf[j][1:,1:]@w[l]
     # D0 very nearly I; solve exactly only for proposal quality
     w.append(-np.linalg.solve(mf[0][1:,1:],rhs))
    U=[arrI(np.r_[1. if k==0 else 0.,w[k]][:,None]) for k in range(len(ix))]
    # polynomial convolution, all terms included, no truncation after input Taylor models
    def mvpoly(A,U):
     out={}
     for (i,j),m in A.items():
      for (k,l),u in U.items():
       a=(i+k,j+l);out[a]=add(out.get(a,iz((N,1))),mm(m,u))
     return out
    Ud=dict(zip(ix,U));Md=dict(zip(ix,M));ua=sum((mag(u) for u in U),start=np.zeros((N,1),dtype=object))
    MU=mvpoly(Md,Ud)
    r=sum((mag(t)[1:,:] for t in MU.values()),start=np.zeros((N-1,1),dtype=object))+(-((-E[1:,:]@ua)//S))
    W=I(F(norm2upper(r),d))[1]
    def energy(MU,err):
     e={}
     for (i,j),u in Ud.items():
      for (k,l),t in MU.items():
       a=(i+k,j+l);e[a]=add(e.get(a,iz((1,1))),mm(trans(u),t))
     rem0=int(-((-(ua.T@err@ua)[0,0])//(S*S)))
     if s==0 and not self.square and mode=='pos':
      # Missing zeroth moment is 1/T, T=1+rho. Multiply the Schur energy by T
      # before adding 1; valid at T=0 by continuity and for all T>0 by congruence.
      tc=I((box[0]+box[1])/2);th=I((box[1]-box[0])/2);ep={}
      for (a,b),m in e.items():
       ep[a,b]=add(ep.get((a,b),iz((1,1))),mul(m,tc))
       ep[a+1,b]=add(ep.get((a+1,b),iz((1,1))),mul(m,th))
      ep[0,0]=add(ep[0,0],(np.array([[S]],dtype=object),np.array([[S]],dtype=object)));e=ep
      rem0=mul((0,rem0),I(box[1]))[1]
     rem=sum(int(mag(x)[0,0]) for k,x in e.items() if k!=(0,0))+rem0
     return int(e[0,0][0][0,0])-rem,int(e[0,0][1][0,0])+rem
    if mode=='pos':
     lo,hi=energy(MU,E)
     corr=I(F(norm2upper(r),S)**2/F(d,S)*(box[1] if s==0 and not self.square else 1))[1]
     return lo>corr and eta*self.g>self.r
    assert mode=='der' and eta==0 and delta_rel>0
    Mp={(a,b-1):times(M[k],b) for k,(a,b) in enumerate(ix) if b}
    MU=mvpoly(Mp,Ud);mpu=sum((mag(t)[1:,:] for t in MU.values()),start=np.zeros((N-1,1),dtype=object))+(-((-Ep[1:,:]@ua)//S))
    lo,q=energy(MU,Ep)
    dp=norminf(sum((mag(bot(x)) for x in Mp.values()),start=np.zeros(ident.shape,dtype=object))+Ep[1:,1:])
    q+=I(2*F(W,S)*F(norm2upper(mpu),S)+F(W,S)**2*F(dp,S))[1]
    vv=-((-np.abs(P)@ua)//S);pnorm=norm2upper(vv);pr=norm2upper(np.abs(P[:,1:]));pnorm+=I(F(pr,S)*F(W,S))[1]
    VN2=self.M/self.g*F(pnorm,S)**2
    if not self.square:
     # Explicit Gaussian minimizing extension of the polynomial trial.
     # T^{-1} has coefficients (-p)^k/(p^2;p^2)_k, of magnitude <= p^k/C.
     head=[mm((P,P),u) for u in U];hp=sum((mag(x) for x in head),start=np.zeros((N,1),dtype=object))
     tp=sum((mag(mm(self.T,h)) for h in head),start=np.zeros((N,1),dtype=object))
     ehat=sum(self.p**(N-i)*F(int(tp[i,0]),S) for i in range(N))
     ext2=F(norm2upper(hp),S)**2+ehat**2/(F(self.C[0],S)**2*(1-self.p**2))
     pr=norm2upper(np.abs(P[:,1:]));cor2=self.M/self.g*F(pr,S)**2*F(W,S)**2
     VN2=2*(ext2+cor2)
    a,b,c,zmax=box;R=max(abs(self.rho(a)),abs(self.rho(b)));den=min(F(1),1+self.rho(a)*self.p)
    rrel,rprel=tailrel(self.p,N,Z,R,den);rr=rrel/delta_rel
    lamhi=F(exact_product(self.p,1,1,400,self.rho(b))[1],S)
    # Absolute derivative in y: all retained positive moment coefficients and
    # remainder, then the explicit infinite tail estimate for index >=N.
    moms=model[4]
    maxd=max(F(sum(bb*x for (aa,bb),x in zip(ix,u[0][1]))+u[2],S) for u in moms[1:N])
    Zy=self.ell(b)*wh
    Urel=1/(1-R*self.p**N/(1-self.p))
    maxd=max(maxd,lamhi*2*Urel/den*N*self.p**N*Zy)
    Ly=self.M*maxd
    error=VN2*(Ly*(2*rr+rr*rr)+lamhi*rprel*Zy)
    return q+I(error)[1]<0



# Finite principal minors only; no infinite tail certificate is used here.
def negpoly(C,box,n=20,D=4):
 ix,loc,pairs,A,E,_,_,_=C.matrices(1,box,D,n=n,finite=True)
 A0=asfloat(A[0]);sc=1/np.sqrt(np.diag(A0));A0=sc[:,None]*A0*sc[None,:]
 # Choose a small leading principal witness where possible.
 vals,vec=np.linalg.eigh(A0)
 if vals[0]>=0:return False
 j=n
 for m in range(3,n):
  vv,qq=np.linalg.eigh(A0[:m,:m])
  if vv[0] < min(-1e-8,vals[0]/10):
   j=m;vals,vec=vv,qq;break
 sc=sc[:j]
 A=[(x[0][:j,:j],x[1][:j,:j]) for x in A];E=E[:j,:j]
 v=arrI((sc*vec[:,0])[:,None])[0]
 coeff=[congr(m,v) for m in A];err=congerr(E,v)
 if int(coeff[0][1][0,0])+sum(int(mag(x)[0,0]) for x in coeff[1:])+int(err[0,0])<0:return True
 # Polynomially moving direction in a preconditioned, fixed eigenbasis.
 # No invertibility or positivity of the complement is needed for soundness;
 # it is only a way to propose a witness.
 P=sc[:,None]*vec
 P[:,1:]*=1/np.sqrt(np.maximum(np.abs(vals[1:]),1e-12))
 P=arrI(P)[0];M=[congr(m,P) for m in A];E=congerr(E,P);mf=[asfloat(m) for m in M];w=[]
 try:
  for k,pair in enumerate(pairs):
   rhs=mf[k][1:,0].copy()
   for i,l in pair:
    if i:rhs+=mf[i][1:,1:]@w[l]
   w.append(-np.linalg.solve(mf[0][1:,1:],rhs))
 except (np.linalg.LinAlgError,ValueError):return False
 U=[arrI(np.r_[1. if k==0 else 0.,w[k]][:,None]) for k in range(len(ix))]
 Ud=dict(zip(ix,U));Md=dict(zip(ix,M));ua=sum((mag(u) for u in U),start=np.zeros((j,1),dtype=object));MU={}
 for (i,k),m in Md.items():
  for (l,h),u in Ud.items():
   a=(i+l,k+h);MU[a]=add(MU.get(a,iz((j,1))),mm(m,u))
 en={}
 for (i,k),u in Ud.items():
  for (l,h),v in MU.items():
   a=(i+l,k+h);en[a]=add(en.get(a,iz((1,1))),mm(trans(u),v))
 rem=sum(int(mag(x)[0,0]) for k,x in en.items() if k!=(0,0))+int(-((-(ua.T@E@ua)[0,0])//(S*S)))
 return int(en[0,0][1][0,0])+rem<0


"""Exact rational polynomial permanent exclusion for an entire T=1+rho interval."""
from fractions import Fraction as F
from itertools import permutations
from math import comb

def padd(a,b):
 c=a.copy()
 for k,v in b.items():c[k]=c.get(k,F(0))+v
 return {k:v for k,v in c.items() if v}
def pmul(a,b):
 c={}
 for (i,j),v in a.items():
  for (k,l),w in b.items():
   x=(i+k,j+l);c[x]=c.get(x,F(0))+v*w
 return {k:v for k,v in c.items() if v}
def ptimes(a,v):return {k:v*w for k,w in a.items() if v*w}
def powp(a,n):
 z={(0,0):F(1)}
 for _ in range(n):z=pmul(z,a)
 return z

def permanent_band(q,co,Tmax,W):
 # h_n = product_{j=1}^{n-1}(z+(T-1)q^j+q^n), T=1+rho.
 h=[None,{(0,0):F(1)}]
 for n in range(2,6):
  a={(0,0):F(1)}
  for j in range(1,n):a=pmul(a,{(1,0):F(1),(0,1):q**j,(0,0):q**n-q**j})
  h.append(a)
 det={}
 for p in permutations(range(3)):
  a={(0,0):F(1)}
  for i,j in enumerate(p):a=pmul(a,h[1+i+j])
  det=padd(det,ptimes(a,(-1)**sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))))
 assert (4,0) in det and det[4,0]<0
 assert all(i<4 and v>0 for (i,j),v in det.items() if (i,j)!=(4,0))
 # For T>=0 all lower z coefficients are nonnegative, so D(z,T)/z^4
 # is nonincreasing in z>0. Prove strict negativity at z=W*ell(T).
 E={(0,j):W*v for j,v in enumerate(co)};P={}
 for (i,j),v in det.items():P=padd(P,pmul(powp(E,i),{(0,j):v}))
 d=max(j for i,j in P);assert all(i==0 for i,j in P)
 coeff=[P.get((0,j),F(0))*Tmax**j for j in range(d+1)]
 B=[sum(coeff[j]*F(comb(i,j),comb(d,j)) for j in range(i+1)) for i in range(d+1)]
 assert max(B)<0,(q,W,B)
 print('PERMANENT',q,'Tmax',Tmax,'W',W,'det terms',len(det),'Bernstein degree',d,'upper',max(B),flush=True)


import multiprocessing as mp
from collections import Counter

def run_tile(args):
 q,mode,lo,hi,wl,wh=args;p=1/q;small=q==F(4,3);Z=F(25 if small else 96)
 if mode=='B0':C=Band(p,48 if small else 36,Z);eta=F(1,1000);s=0
 elif mode=='B3':C=Band(p,38 if small else 30,Z);eta=F(1,10);s=3
 elif mode=='B1':C=Band(p,60 if small else 42,Z);eta=F(1,1000000);s=1
 elif mode=='der':
  C=Band(p,96 if small else 58,Z);D3=Band(p,38 if small else 30,Z);delta=F(1,10)*D3.g-D3.r
 elif mode=='neg':C=Band(p,38 if small else 30,Z)
 else:raise ValueError(mode)
 def test(box):
  if mode in ('B0','B1'):return C.scalar(s,box,eta,D=4)
  if mode=='B3':return C.pd(s,box,eta,D=3)
  if mode=='der':return C.scalar(1,box,D=4,delta_rel=delta,mode='der')
  return negpoly(C,box,n=20 if small else 18,D=4)
 stack=[((lo,hi,wl,wh),0)];n=0;counts=Counter();t=time.time()
 while stack:
  box,dep=stack.pop();n+=1
  if test(box):counts[dep]+=1
  else:
   assert dep<16,(q,mode,box,dep)
   a,b,c,d=box
   factor=(F(1,2) if mode=='der' else F(1)) if small else (F(1,3) if mode=='der' else F(1,2))
   if (b-a)*(1+c)*factor>d-c:
    x=(a+b)/2;bs=[(a,x,c,d),(x,b,c,d)]
   else:
    x=(c+d)/2;bs=[(a,b,c,x),(a,b,x,d)]
   stack.extend((v,dep+1) for v in reversed(bs))
 print(q,mode,'TILE',lo,hi,wl,wh,'passed',sum(counts.values()),'maxdepth',max(counts),'tested',n,'sec',round(time.time()-t,2),flush=True)
 return sum(counts.values()),n,max(counts)

def jobs_for(q,mode):
 small=q==F(4,3);n=8 if small else 18
 if mode in ('B0','B3','B1'):
  rgrid=[F(i,8) for i in range(n+1)];wmax=F(103,100) if mode!='B1' else F(97,100);wgrid=[wmax*F(j,8) for j in range(9)]
 elif mode=='der':
  rgrid=[F(i,16) for i in range(2*n+1)];wgrid=[F(97,100),F(1),F(103,100)]
  if not small:wgrid.insert(0,F(95,100))
 elif mode=='neg':
  rgrid=[F(i,8) for i in range(n+1)];wgrid=[F(103,100),F(11,10),F(5,4),F(3,2),F(2),F(3),F(4),F(6),F(10)]
  if small:wgrid.append(F(12))
 else:raise ValueError(mode)
 jobs=[]
 for a,b in zip(rgrid,rgrid[1:]):
  for c,d in zip(wgrid,wgrid[1:]):
   # Last q=3/2 tile uses the widened lower bracket; prior intervals unchanged.
   if not small and mode=='B1' and b==F(9,4) and d==F(97,100):d=F(95,100)
   jobs.append((q,mode,a,b,c,d))
 return jobs

def run(q,mode,workers=4):
 jobs=jobs_for(q,mode);start=time.time()
 with mp.Pool(workers) as pool:out=list(pool.imap_unordered(run_tile,jobs))
 print(q,mode,'COMPLETE',len(jobs),'tiles',sum(x[0] for x in out),'boxes',sum(x[1] for x in out),'tests','maxdepth',max(x[2] for x in out),'elapsed',round(time.time()-start,1),flush=True)

if __name__=='__main__':
 q=F(sys.argv[1]);assert q in (F(4,3),F(3,2))
 mode=sys.argv[2] if len(sys.argv)>2 else 'all';workers=int(sys.argv[3]) if len(sys.argv)>3 else 4
 if mode in ('permanent','all'):
  if q==F(4,3):permanent_band(q,(F(211,20),F(54,5),F(37,20)),F(1),F(12))
  else:permanent_band(q,CO,F(9,4),F(10))
 if mode=='all':
  for m in ('B3','B0','B1','der','neg'):run(q,m,workers)
 elif mode!='permanent':run(q,mode,workers)
