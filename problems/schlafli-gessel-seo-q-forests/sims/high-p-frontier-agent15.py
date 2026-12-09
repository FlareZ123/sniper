#!/usr/bin/env python3
"""Positive-coefficient Taylor models of Gaussian-completed q-SGS Hankels.
Variables are p=1/q and z=(y-u)/v (not L=p^5*z). All tests outward binary64.
"""
from pathlib import Path
import sys, time, math, importlib.util
from functools import lru_cache
from fractions import Fraction as F
import numpy as np
spec=importlib.util.spec_from_file_location('low',Path(__file__).with_name('low-p-frontier-agent15.py'))
m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
I,iv,dn,up,power,pos=m.I,m.iv,m.dn,m.up,m.power,m.pos
EPS=2.**-37; TINY=2.**-800
PREFIX=256; CROSS=16; H_TAIL=2.**-160
J_BOUND=512; EXTENSION_BOUND=32; DER_RR=2.**-75; DER_RP=2.**-80; DELTA=2.**-22
# Avoid computing unused high powers for entries whose exponent is exhausted.
def power(a,k):
 a=iv(a);k=np.asarray(k,dtype=np.int64);assert np.all(k>=0) and np.all(a.l>=0)
 r=I(np.ones(np.broadcast_shapes(a.l.shape,k.shape)))
 while np.any(k):
  r=m.where(k&1,pos(r*a),r);k=k//2
  if np.any(k):
   a=m.where(k>0,a,1.);a=pos(a*a)
 return r
# For 256x256 or smaller, two dot products: <=1024 elementary rounded operations
# per summand, with an ample factor beyond the standard gamma bound.

def add(a,b):
 a=iv(a);b=iv(b);return I(np.maximum(0,dn(a.l+b.l)),up(a.h+b.h))
def mul(a,b):
 a=iv(a);b=iv(b);return I(np.maximum(0,dn(a.l*b.l)),up(a.h*b.h))
def div(a,b):
 a=iv(a);b=iv(b);assert np.all(b.l>0);return I(np.maximum(0,dn(a.l/b.h)),up(a.h/b.l))
def psum(xs):
 xs=list(xs);assert xs
 l=np.sum([x.l for x in xs],axis=0);h=np.sum([x.h for x in xs],axis=0)
 return I(np.maximum(0,dn(l*(1-EPS)-TINY)),up(h*(1+EPS)+TINY))
def cum(a,product=False):
 f=np.cumprod if product else np.cumsum
 return I(np.maximum(0,dn(f(a.l)*(1-EPS)-TINY)),up(f(a.h)*(1+EPS)+TINY))
def pmm(a,b):
 return I(np.maximum(0,dn((a.l@b.l)*(1-EPS)-TINY)),up((a.h@b.h)*(1+EPS)+TINY))
def sabs(x,axis=None):return up(np.sum(x,axis=axis)*(1+EPS)+TINY)
def norm2(x):return up(np.sqrt(sabs(up(x*x))))
def rownorm(x):return np.max(sabs(x,axis=1))
def point_congr(P,A):
 A=iv(A);mid=np.clip(A.mid(),A.l,A.h);r=up(np.maximum(mid-A.l,A.h-mid));X=np.abs(P)
 assert max(P.shape)<=256 and np.max(X)<2.**100
 v=P.T@mid@P
 rad=up((X.T@r@X)*(1+EPS)+TINY);amp=up((X.T@np.abs(mid)@X)*(1+EPS)+TINY)
 err=up(rad+up(EPS*amp)+TINY)
 return I(dn(v-err),up(v+err))
def abs_congr(P,A):
 X=np.abs(P);return up((X.T@A@X)*(1+EPS)+TINY)

def ppowers(pc,hp,e,D):
 e=np.asarray(e,dtype=np.int64);p=I(pc);d=div(I(hp),p);out=[power(p,e)]
 for k in range(1,D+1):
  # Factor (e-k+1)/k is enclosed, including e<k.
  out.append(mul(mul(out[-1],div(I(np.maximum(e-k+1,0)),I(k))),d))
  out[-1]=I(np.where(e>=k,out[-1].l,0.),np.where(e>=k,out[-1].h,0.))
 return out

def conv1(A,B,D):return [psum(mul(A[j],B[k-j]) for j in range(k+1)) for k in range(D+1)]
@lru_cache(maxsize=32)
def invprefix(pc,hp,b,J,D):
 """Positive Taylor coefficients of finite reciprocal q-products; upper corners.
 k=0,...,J. Infinite reciprocal C is bounded separately at the upper corner.
 """
 q=ppowers(pc,hp,2*np.arange(1,J+1),D);den=1-q[0]
 inv=div(I(1),den);cc=cum(inv,True)
 const=I(np.r_[1.,cc.l],np.r_[1.,cc.h])
 # log(1/(1-p(x)^e)) minus its constant = sum_{j>=1} U^j/j.
 U=[I(np.zeros(J))]+[div(q[k],den) for k in range(1,D+1)]
 L=[I(np.zeros(J)) for _ in range(D+1)];V=U
 for k in range(1,D+1):
  for j in range(k,D+1):L[j]=add(L[j],div(V[j],I(k)))
  if k<D:V=conv1(V,U,D)
 H=[I(np.zeros(J+1))]
 for k in range(1,D+1):
  v=cum(L[k]);H.append(I(np.r_[0.,v.l],np.r_[0.,v.h]))
 E=[I(np.ones(J+1))]
 for k in range(1,D+1):E.append(div(psum(mul(mul(H[j],I(j)),E[k-j]) for j in range(1,k+1)),I(k)))
 out=[mul(const,v) for v in E]
 # Force k=0 prefix identity exactly.
 for r,v in enumerate(out):v.l[0]=v.h[0]=float(r==0)
 corner0=cum(div(I(1),1-power(I(b),2*np.arange(1,J+1))),True)
 corner=I(np.r_[1.,corner0.l],np.r_[1.,corner0.h])
 tail=power(I(b),2*(J+1))/(1-I(b).sqr())
 upper=div(corner[-1],1-tail)
 return out,corner,upper

@lru_cache(maxsize=None)
def indices(D):
 ix=[(a,b) for k in range(D+1) for a in range(k+1) for b in [k-a]];loc={a:i for i,a in enumerate(ix)}
 pairs=[[(loc[c,d],loc[a-c,b-d]) for c in range(a+1) for d in range(b+1)] for a,b in ix]
 return ix,loc,pairs

def conv2(A,B,D):return [psum(mul(A[i],B[j]) for i,j in pairs) for pairs in indices(D)[2]]
def moments(pc,hp,zc,hz,b,h,nmax,D,der=False):
 ix,loc,pairs=indices(D);n=np.arange(nmax+1);nn=np.maximum(0,n-1);q=ppowers(pc,hp,n,D)
 f=[I(np.zeros(len(n))) for _ in ix]
 for k,(a,c) in enumerate(ix):
  if c==0:f[k]=mul(q[a],I(zc))
  if c==1:f[k]=mul(q[a],I(hz))
 f[0]=add(f[0],I(1));u=[I(np.zeros(len(n)))]+[div(x,f[0]) for x in f[1:]]
 exp=nn if not der else np.maximum(0,nn-1)
 co=[I(np.ones(len(n)))]+[I(np.zeros(len(n))) for _ in ix[1:]]
 V=u;binom=I(np.ones(len(n)))
 for k in range(1,D+1):
  binom=div(mul(binom,I(np.maximum(exp-k+1,0))),I(k))
  for j in range(1,len(ix)):co[j]=add(co[j],mul(binom,V[j]))
  if k<D:V=conv2(V,u,D)
 const=power(f[0],exp);co=[mul(c,const) for c in co]
 if der:
  qc=[I(np.zeros(len(n))) if c else mul(q[a],I(nn)) for a,c in ix]
  co=conv2(co,qc,D)
 cn=power(I(b),n);base=add(I(1),mul(I(h),cn));corner=power(base,exp)
 if der:corner=mul(mul(corner,cn),I(nn))
 # special zero exponents must be exact, helps the coefficient subtraction.
 for j,x in enumerate(co):x.l[:2]=x.h[:2]=float(j==0 and not der)
 corner.l[:2]=corner.h[:2]=float(not der)
 return co,corner

@lru_cache(maxsize=64)
def gaussian_models(pc,hp,b,N,D):
 J,R=PREFIX,CROSS
 inv,cor,invC=invprefix(pc,hp,b,J,D)
 # G/C coefficients in p, and exact upper-corner values.
 gp=ppowers(pc,hp,np.arange(N)**2,D);gc=conv1(gp,[x[-1] for x in inv],D)
 gcorner=mul(power(I(b),np.arange(N)**2),invC)
 # -H/C = sum of discarded Gaussian Cholesky rows; all coefficients positive.
 c=conv1(ppowers(pc,hp,np.arange(N+R)**2,D),[x[:N+R] for x in inv],D)
 j=np.arange(N);r=np.arange(N,N+R);k=r[:,None]-j[None,:]
 T=[x[k] for x in c]
 H=[psum(pmm(T[i].T(),T[d-i]) for i in range(d+1)) for d in range(D+1)]
 cc=mul(power(I(b),np.arange(N+R)**2),cor[:N+R])[k]
 hc=pmm(cc.T(),cc)
 # For p<=13/16, C^-2 <= 256, and 16 retained rows give omitted
 # entry sum <256*b^(2*17^2)/(1-b^(4*17+2)) < 2^-160.
 # Verify constants in exact companion script.
 hc=I(hc.l,up(hc.h+H_TAIL))
 hrem=np.maximum(0,up(hc.h-psum(H).l))
 return gc,gcorner,H,hrem

@lru_cache(maxsize=32)
def ij(N,s):
 i,j=np.indices((N,N));return s+i+j,np.abs(i-j)

def model(box,s,N,D,eta=0.,der=False,finite=False):
 a,b,l,h=box;pc=(a+b)/2;hp=(b-a)/2;zc=(l+h)/2;hz=(h-l)/2
 ix,loc,pairs=indices(D);n,d=ij(N,s)
 co,corner=moments(pc,hp,zc,hz,b,h,int(n.max()),D,der)
 if eta:
  assert not der;co[0]=pos(co[0]-I(eta));corner=pos(corner-I(eta))
 if finite:
  gp=ppowers(pc,hp,np.arange(N)**2,D);gc=gp;gcorner=power(I(b),np.arange(N)**2)
  H=None
 else:gc,gcorner,H,hrem=gaussian_models(pc,hp,b,N,D)
 Q=[psum(mul(gc[j][d],co[loc[a-j,c]][n]) for j in range(a+1)) for a,c in ix]
 val=mul(gcorner[d],corner[n]);rem=np.maximum(0,up(val.h-psum(Q).l))
 if H is not None and not der:
  scale=I(1-eta)
  Q=[q-scale*H[a] if c==0 else q for q,(a,c) in zip(Q,ix)]
  rem=up(rem+(scale*I(hrem)).h)
 return Q,rem

def transform(P,Q,rem):
 C=point_congr(P,Q[0]);rad=abs_congr(P,rem)
 for q in Q[1:]:rad=up(rad+point_congr(P,q).abs())
 return I(dn(C.l-rad),up(C.h+rad))

def pd_box(box,s,N,eta,D=4):
 Q,rem=model(box,s,N,D,eta);P=m.propose(m.I(np.asarray(Q[0].mid(),dtype=np.float64)));
 if P is None:return False
 A=transform(P,Q,rem);return rownorm((A-I(np.eye(N))).abs())<1

def matvec(A,u):
 A=iv(A);u=np.asarray(u);mid=np.clip(A.mid(),A.l,A.h);rad=up(np.maximum(mid-A.l,A.h-mid));x=np.abs(u)
 v=mid@u;e=up((rad@x)*(1+EPS)+TINY);amp=up((np.abs(mid)@x)*(1+EPS)+TINY)
 e=up(e+up(EPS*amp)+TINY);return I(dn(v-e),up(v+e))
def dotvec(u,A):
 return matvec(I(A.l[None,:],A.h[None,:]),u)[0]
def addabs(xs):
 xs=list(xs);return sabs(np.stack(xs),axis=0)
def poly_mv(M,U):
 out={}
 for (i,j),A in M.items():
  for (k,l),v in U.items():
   t=(i+k,j+l);z=matvec(A,v);out[t]=out[t]+z if t in out else z
 return out
def energy(MU,U,err):
 E={}
 for (i,j),v in U.items():
  for (k,l),w in MU.items():
   t=(i+k,j+l);z=dotvec(v,w);E[t]=E[t]+z if t in E else z
 ua=addabs(np.abs(v) for v in U.values())
 rem=up((ua@err@ua)*(1+EPS)+TINY)
 rad=up(sabs(np.array([x.abs() for k,x in E.items() if k!=(0,0)]))+rem)
 return E[0,0]+I(-rad,rad)
def poly_residual(MU,ua,err):
 v=addabs(t.abs()[1:] for t in MU.values());e=up((err[1:,:]@ua)*(1+EPS)+TINY)
 return norm2(up(v+e))
def moving_trial(Q,rem,D,trialdegree=2):
 A0=np.asarray(Q[0].mid(),dtype=np.float64);A0=(A0+A0.T)*.5;N=len(A0);D0=A0[1:,1:]
 try:
  v=-np.linalg.solve(D0,A0[1:,0]);R=np.linalg.solve(np.linalg.cholesky(D0).T,np.eye(N-1))
 except np.linalg.LinAlgError:return None
 P=np.zeros((N,N));P[0,0]=1;P[1:,0]=v;P[1:,1:]=R
 ix,loc,pairs=indices(D);M={k:point_congr(P,q) for k,q in zip(ix,Q)};err=abs_congr(P,rem)
 cm=rownorm(up(addabs((M[k][1:,1:]-I(np.eye(N-1)) if k==(0,0) else M[k][1:,1:]).abs() for k in ix)+err[1:,1:]))
 if cm>=1:return None
 gap=dn(1-cm);mf={k:A.mid() for k,A in M.items()};W={}
 for a,b in indices(trialdegree)[0]:
  rhs=mf[a,b][1:,0].copy()
  for i in range(a+1):
   for j in range(b+1):
    if i or j:rhs+=mf[i,j][1:,1:]@W[a-i,b-j]
  # D0 is nearly identity, any proposal works. No proof relies on the solve.
  W[a,b]=-rhs
 U={k:np.r_[float(k==(0,0)),v] for k,v in W.items()};ua=addabs(np.abs(v) for v in U.values())
 if not np.all(np.isfinite(ua)) or np.max(ua)>=2.**100:return None
 MU=poly_mv(M,U);res=poly_residual(MU,ua,err);werr=up(res/gap)
 return P,M,err,U,ua,MU,res,gap,werr

def scalar_pos(box,s,N,eta,D=4):
 Q,rem=model(box,s,N,D,eta);r=moving_trial(Q,rem,D)
 if r is None:return False
 P,M,err,U,ua,MU,res,gap,werr=r
 e=energy(MU,U,err);return dn(e.l-up(up(res*res)/gap))>0

def derivative_box(box,N=160,D=4):
 Q,rem=model(box,1,N,D);r=moving_trial(Q,rem,D)
 if r is None:return False
 P,M,err,U,ua,MU,res,gap,werr=r
 Q1,rem1=model(box,1,N,D,der=True);ix=indices(D)[0]
 M1={k:point_congr(P,q) for k,q in zip(ix,Q1)};err1=abs_congr(P,rem1);M1U=poly_mv(M1,U)
 e=energy(M1U,U,err1);bl=poly_residual(M1U,ua,err1)
 cl=rownorm(up(addabs(M1[k][1:,1:].abs() for k in ix)+err1[1:,1:]))
 der=(I(e.h)+2*I(bl)*werr+I(cl)*I(werr).sqr()).h
 if der>=0:return False
 # Explicit Gaussian minimizing extension of the polynomial trial.
 a,b,l,h=box;pc=(a+b)/2;hp=(b-a)/2
 _,cor,_=invprefix(pc,hp,b,PREFIX,D)
 cc=mul(power(I(b),np.arange(N)**2),cor[:N]).h
 i,j=np.indices((N,N));T=np.where(i>=j,cc[np.maximum(i-j,0)],0.)
 head=addabs(matvec(I(P),v).abs() for v in U.values())
 tp=up((T@head)*(1+EPS)+TINY)
 weights=power(I(b),N-np.arange(N)).h;ehat=sabs(up(tp*weights))
 # ||Jx|| <= ||x||+ C^-1 (1-p^2)^-1/2 sum p^(N-i)|(T_N x)_i|.
 # C>1/16, (1-p^2)^-1/2<2; the error extension uses ||J||<512.
 V=(I(norm2(head))+EXTENSION_BOUND*I(ehat)+J_BOUND*I(norm2(P[:,1:]))*werr).h
 rr=DER_RR;rp=DER_RP;delta=DELTA
 e=(I(rr)*V/delta).h
 nr=up(rownorm(up(addabs(q.abs() for q in Q1)+rem1))+rp)
 loss=(I(rp)*I(V).sqr()+I(nr)*(2*I(e)*V+I(e).sqr())).h
 return up(der+loss)<0

def neg_box(box,N=14,D=4):
 Q,rem=model(box,1,N,D,finite=True);A=np.asarray(Q[0].mid(),dtype=np.float64);A=(A+A.T)*.5
 # Scale center diagonal before proposing a witness.
 sc=1/np.sqrt(np.diag(A));A=sc[:,None]*A*sc[None,:]
 try:_,V=np.linalg.eigh(A);P=(sc*V[:,0])[:,None]
 except np.linalg.LinAlgError:return False
 return transform(P,Q,rem).h[0,0]<0

def lowZ(p):p=F(p);return (F(141,8)-F(261,16)*p)/p**5
def highZ(p):p=F(p);return (F(143,8)-F(261,16)*p)/p**5

def intersects(box,kind):
 a,b,l,h=box
 if kind=='pos':return F(l)<=lowZ(a)
 if kind=='der':return F(l)<=highZ(a) and F(h)>=lowZ(b)
 if kind=='neg':return F(h)>=highZ(b) and F(l)<=F(10)/F(a)**5
 return F(l)<=highZ(a)

def run(kind,a=.75,b=.8125):
 if kind=='neg':l,h=8.,44.
 elif kind=='der':l,h=8.,26.
 else:l,h=0.,26.
 stack=[((a,b,l,h),0)];n=fail=skip=deep=0;start=time.monotonic()
 while stack:
  box,dep=stack.pop()
  if not intersects(box,kind):skip+=1;continue
  if kind=='pd0':ok=scalar_pos(box,0,88,2.**-12)
  elif kind=='pd3':ok=pd_box(box,3,88,2.**-6)
  elif kind=='pos':ok=scalar_pos(box,1,104,2.**-20)
  elif kind=='der':ok=derivative_box(box)
  else:ok=neg_box(box)
  if ok:n+=1;deep=max(deep,dep)
  else:
   fail+=1
   if fail>2000000 or dep>=42:raise RuntimeError(('failed',kind,box,dep,n,fail))
   a0,b0,l0,h0=box
   if (b0-a0)*200>h0-l0:
    x=(a0+b0)/2;sub=[(a0,x,l0,h0),(x,b0,l0,h0)]
   else:
    x=(l0+h0)/2;sub=[(a0,b0,l0,x),(a0,b0,x,h0)]
   stack.extend((v,dep+1) for v in sub)
  if (n+fail)%200==0:print(kind,'accepted',n,'split',fail,'skipped',skip,'pending',len(stack),'seconds',round(time.monotonic()-start,1),flush=True)
 print(kind,'PASS','accepted',n,'split',fail,'skip',skip,'depth',deep,'seconds',round(time.monotonic()-start,1),flush=True)

if __name__=='__main__':run(sys.argv[1],*(float(x) for x in sys.argv[2:]))
