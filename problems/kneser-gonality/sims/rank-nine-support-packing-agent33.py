#!/usr/bin/env python3
"""Rank-nine four-gap support-packing LP, exact integer coefficients."""
from fractions import Fraction as Q
from math import comb, gcd, lcm, isqrt, ceil
from functools import lru_cache
from itertools import product
import numpy as np
from scipy.sparse import csr_matrix
from scipy.optimize import linprog
import sys,time
n,k,h,v=22,9,4,13
N,M,d,dd,R,Jmax=comb(n,k),comb(n-1,k),comb(v,k),comb(v-1,k),k+2,comb(k+2,k)
C=lambda n,k:comb(n,k) if 0<=k<=n else 0
@lru_cache(None)
def shadow(t,v,r,s):
 assert 0<=t<=C(v,r) and 0<=s<=r
 z=0
 for j in range(r,0,-1):
  if not t:break
  while C(v,j)>t:v-=1
  t-=C(v,j);z+=C(v,j-r+s);v-=1
 assert not t
 return z
@lru_cache(None)
def Hrows(n,k):
 w=[C(k,j)*C(n-k,k-j)for j in range(k+1)]; rows=[]
 for i in range(k+1):
  p=[Q(C(j,i))for j in range(k+1)]
  for q in rows:
   t=sum(a*b*c for a,b,c in zip(p,q,w))/sum(a*a*b for a,b in zip(q,w))
   p=[a-t*b for a,b in zip(p,q)]
  rows.append([x/p[-1]for x in p])
 return rows

def introw(a):
 a=[Q(x) for x in a];D=lcm(*(x.denominator for x in a));return [int(x*D) for x in a],D

class LP:
 def __init__(self):self.ub=[];self.eq=[];self.bu=[];self.be=[];self.names_u=[];self.names_e=[];self.groups={};self.bounds=[];self.V=0
 def group(self,name,labels,bounds):
  labels=list(labels);ids=np.arange(self.V,self.V+len(labels));self.V+=len(labels);self.groups[name]=(labels,ids);self.bounds.extend(bounds);return ids
 def new(self):return np.zeros(self.V,dtype=np.int64)
 def add(self,r,b=0,eq=False,name=''):
  assert r.dtype==np.int64 and isinstance(b,(int,np.integer))
  (self.eq if eq else self.ub).append(r);(self.be if eq else self.bu).append(int(b));(self.names_e if eq else self.names_u).append(name)
 def lower(self,c,den,dual):
  lists,D=dual
  assert D%den==0 and D>0
  rem=c.astype(object)*(D//den);const=0
  for rs,bs,ys,eq in [(self.ub,self.bu,lists[0],False),(self.eq,self.be,lists[1],True)]:
   prev=-1
   for i,y in ys:
    assert prev<i<len(rs) and isinstance(y,int) and (eq or y<=0);prev=i
    if y:rem-=rs[i].astype(object)*y;const+=bs[i]*y
  const+=sum(min(z*int(l),z*int(u)) for z,(l,u) in zip(rem,self.bounds))
  return Q(const,D)
 def solve(self,c,den,exact=False):
  from scipy.sparse import hstack,vstack
  def mat(rs,bs):
   scales=np.array([max(1,np.max(np.abs(r)),abs(b)/1000) for r,b in zip(rs,bs)],float)
   ar=csr_matrix(np.stack(rs).astype(float)/scales[:,None]);return ar,np.array(bs,float)/scales,scales
  A,b,sa=mat(self.ub,self.bu);B,e,sb=mat(self.eq,self.be)
  res=linprog(c.astype(float)/den,A_ub=A,b_ub=b,A_eq=B,b_eq=e,bounds=self.bounds,method='highs',options={'dual_feasibility_tolerance':1e-8,'primal_feasibility_tolerance':1e-8})
  if not res.success:
   if not exact:return None,res,None
   # Only accept a positive exact zero-objective certificate.
   AA=vstack([A,B,-B],format='csr');bb=np.r_[b,e,-e]
   scale=np.array([max(1,abs(l),abs(u))for l,u in self.bounds],float)
   AA=AA.multiply(scale).tocsr();rs=np.array([max(1,np.max(np.abs(AA.data[AA.indptr[i]:AA.indptr[i+1]]),initial=0),abs(bb[i]))for i in range(AA.shape[0])]);AA=AA.multiply((1/rs)[:,None]).tocsr();bb=bb/rs
   P=hstack([AA,-np.ones((AA.shape[0],1))],format='csr');rp=linprog(np.r_[np.zeros(self.V),1.],A_ub=P,b_ub=bb,bounds=[(l/s,u/s)for (l,u),s in zip(self.bounds,scale)]+[(0,None)],method='highs',options={'dual_feasibility_tolerance':1e-9,'primal_feasibility_tolerance':1e-9})
   if not rp.success:return None,res,None
   D=10**30;yy=rp.ineqlin.marginals/rs;nu=len(b);ne=len(e)
   yu=[min(0,round(float(z/s)*D)) for z,s in zip(yy[:nu],sa)];ye=[round(float((z1-z2)/s)*D)for z1,z2,s in zip(yy[nu:nu+ne],yy[nu+ne:],sb)]
   dual=([[(i,y)for i,y in enumerate(yu)if y],[(i,y)for i,y in enumerate(ye)if y]],D);val=self.lower(self.new(),1,dual)
   return val,res,('infeasible',dual)
  if not exact:return res.fun,res,None
  D=lcm(10**18,den);yu=[min(0,round(float(z/s)*D)) for z,s in zip(res.ineqlin.marginals,sa)];ye=[round(float(z/s)*D) for z,s in zip(res.eqlin.marginals,sb)]
  dual=([[(i,y)for i,y in enumerate(yu)if y],[(i,y)for i,y in enumerate(ye)if y]],D)
  return self.lower(c,den,dual),res,('bound',dual)

@lru_cache(None)
def sparse_bound(m):
 w=[C(k,j)*C(v,k-j) for j in range(k+1)]
 rows=np.array([[float(-z) for z in H] for H in Hrows(n,k)[1:]]+[[1.]*(k+1)])
 bs=[0]*k+[m];c=[-1]+[0]*k
 bounds=[(0,min(m,wj))for wj in w[:-1]]+[(1,1)]
 res=linprog(c,A_ub=rows,b_ub=bs,bounds=bounds,method='highs');assert res.success
 y=[Q(min(0,round(z*10**14)),10**14) for z in res.ineqlin.marginals]
 rr=[[-z for z in H] for H in Hrows(n,k)[1:]]+[[Q(1)]*(k+1)]
 rem=[Q(cj)-sum(yi*ri[j] for yi,ri in zip(y,rr)) for j,cj in enumerate(c)]
 return -(sum(yi*bi for yi,bi in zip(y,bs))+sum(min(z*l,z*u)for z,(l,u)in zip(rem,bounds)))

@lru_cache(None)
def incidence(l,t,r,v0=v):
 V,H,K=C(v0,t),C(v0,h),C(h,t);z=min(l,C(v0-t,h-t))
 if t==1:
  ll=l;s=0
  for j in range(min(r,h),-1,-1):
   a=min(ll,C(r,j)*C(v0-r,h-j));s+=a*j;ll-=a
  assert not ll
  return s
 sigma=C(h-1,t-1)*C(v0-t-1,h-t)
 den=V*H;aa=l*r*K*H;ss=sigma*l*(H-l)*r*(V-r)*den
 val=(aa+isqrt(ss))//den
 return min(r*z,l*min(r,K),val)
@lru_cache(None)
def tails(l,t,q,v0=v):
 B=C(v0-t,h-t);K=C(h,t);V=C(v0,t);z=min(l,B);s=v0 if t==1 else max(shadow(l,v,h,t),ceil(Q(v0*C(h-1,t-1),t)))
 if z<=q:return 0,0,0,s
 rr=[r for r in range(min(V,l*K//(q+1),(l*K-s)//q)+1) if incidence(l,t,r,v0)>=(q+1)*r]
 a=max(incidence(l,t,r,v0)-q*r for r in rr);a=min(a,((z-q)*(l*K-s))//max(1,z-1));b=max(rr);c=max(incidence(l,t,r,v0)for r in rr)
 return a,b,c,max(0,s-b)

@lru_cache(None)
def X1_base():
 p=[]
 for a in range(k+2):
  for b in range(dd+1):
   if not(a or b):continue
   if a*b:
    for u in range(3,k+4):
     if C(u,3)<b or u>3*b:continue
     wlo=max(shadow(b,k+3,3,2),ceil(Q(3*b,max(1,u-2))),u);whi=min(C(u,2),3*b)
     if wlo<=whi:
      for w in sorted({wlo,whi}):p.append((a,b,u,w))
   else:p.append((a,b,0,0))
 return np.array(p,dtype=np.int64)
@lru_cache(None)
def X2_base():
 p=[]
 for a in range(Jmax+1):
  for b in range(a,Jmax+1):
   if not(a or b):continue
   if a*b:
    us=range(next(z for z in range(R+1)if C(z,2)>=a),min(R,2*a)+1)
    vs=range(next(z for z in range(R+1)if C(z,2)>=b),min(R,2*b)+1)
    for u,w in product(us,vs):
     p.append((a,b,u,w))
   else:p.append((a,b,0,0))
 return np.array(p,dtype=np.int64)

def local(m,extra=1,lam=Q(1,25),lo=None):
 if lo is None:lo=m
 elo=max(lo-1,min((lo*d-M)//2+1,((lo+1)*d-M)//2+1-lo) if lo>=358 else (lo*d-M)//2+1);ehi=m*m//4
 if elo>ehi:return None
 lp=LP();degmax=min(m-1,411);V1=C(n,k+1);V2=C(n,k+2)
 E=lp.group('E',[0],[(elo,ehi)])[0];dlabels=[(l,u0)for l in range(1,degmax+1)for u0 in range(h,v+1)if C(u0,h)>=l and u0<=h*l];D=lp.group('D',dlabels,[(0,m)]*len(dlabels));ds=np.array([l for l,u0 in dlabels],dtype=np.int64);support=np.array([u0 for l,u0 in dlabels],dtype=np.int64)
 J=lp.group('J',range(k),[(0,min(m*(m-1),m*C(k,j)*C(v,k-j))) for j in range(k)]);js=list(range(k))
 W=lp.group('W',range(k-h,k),[(0,m*degmax*(degmax-1))]*h);ws=list(range(k-h,k))
 zij=[(i,j)for i in ws for j in ws if i+j>=2*k-h];Z=lp.group('Z',zij,[(0,m*(m-1)*min(degmax,C(h+i,k))*(min(degmax,C(h+i,k))-1))for i,j in zij])
 x1=X1_base();x1=x1[(x1[:,0]+x1[:,1]<=m)&((x1[:,0]*x1[:,1]==0)|((np.maximum(x1[:,0],x1[:,1])<=degmax)&(x1[:,0]*x1[:,1]<=ehi)))];a,b,u,w=x1.T;good=(a*b>0).astype(np.int64);X1=lp.group('X1',range(len(x1)),[(0,V1)]*len(x1))
 x2=X2_base();x2=x2[(x2[:,0]+x2[:,1]<=m)&((x2[:,0]*x2[:,1]==0)|((np.maximum(x2[:,0],x2[:,1])<=degmax)&(x2[:,0]*x2[:,1]<=ehi)))];c,f,s,t=x2.T;gg=(c*f>0).astype(np.int64);X2=lp.group('X2',range(len(x2)),[(0,V2)]*len(x2))
 lp.x1=x1;lp.x2=x2;Mv=lp.group('m',[0],[(lo,m)])[0]
 def row(Dv=None,Jv=None,Wv=None,Zv=None,Xv=None,Yv=None,Ev=0,bv=0,eq=False,name='',mv=0):
  r=lp.new();r[E]=Ev;r[Mv]=mv
  for ids,vals in [(D,Dv),(J,Jv),(W,Wv),(Z,Zv),(X1,Xv),(X2,Yv)]:
   if vals is not None:r[ids]=vals
  lp.add(r,bv,eq,name)
 row(Dv=1,mv=-1,eq=True,name='deg count');row(Dv=ds,Ev=-2,eq=True,name='deg sum');row(Ev=-1,mv=1,bv=1,name='connected');row(Ev=-2,mv=d-2,bv=M-1-min(2*lo,d),name='edge floor');row(Ev=4,mv=-(lo+m),bv=-lo*m,name='Mantel chord')
 row(Jv=[1]+[0]*(k-1),Ev=-2,eq=True,name='edges');row(Jv=1,mv=-(lo+m-1),bv=-lo*m,name='pair chord');
 for q in sorted(set([lo-1,m]+[lo+(m-lo)*i//8 for i in range(9)])):
  row(Jv=-1,mv=2*q,bv=q*(q+1),name=f'pair tangent {q}')
 for j in js:
  z=[0]*k;z[j]=1;row(Jv=z,mv=-C(k,j)*C(v,k-j),name=f'pair cap {j}')
 for i,H in enumerate(Hrows(n,k)[1:],1):
  hh,den=introw([-x for x in H[:-1]]);row(Jv=hh,mv=-den,name=f'PSD J{i}')
 row(Dv=-ds*(ds-1),Wv=1,eq=True,name='wedge count')
 for z,j in enumerate(ws):
  jr=[0]*k;wr=[0]*h;jr[j]=-min(degmax,C(h+j,k));wr[z]=1;row(Jv=jr,Wv=wr,name=f'codegree {j}')
 for i,H in enumerate(Hrows(v,h)[1:],1):
  hh,den=introw([-H[j-k+h]for j in ws]);row(Wv=hh,Ev=-2*den,name=f'PSD W{i}')
 row(Dv=ds*ds,Ev=-m,name='triangle free degree sum')
 em=sparse_bound(m);em=Q(ceil(em*10**5),10**5);row(Ev=2*em.denominator,mv=-em.numerator,name='sparse mean')
 for j in ws:
  t0=j-(k-h);wr=[0]*h;wr[t0]=-1
  row(Dv=[l*max(0,l-C(u0,h)+C(h,t0)*C(u0-h,h-t0))for l,u0 in dlabels],Wv=wr,name=f'support W lo {j}')
  row(Dv=[-l*min(l-1,C(h,t0)*C(u0-h,h-t0))for l,u0 in dlabels],Wv=[-z for z in wr],name=f'support W hi {j}')
 for t0 in range(1,h):
  def mb(l,u0):
   U=C(u0,t0);S=l*C(h,t0);q,r=divmod(S,U);low=U*q*(q-1)+2*q*r
   sh= u0 if t0==1 else max(shadow(l,v,h,t0),ceil(Q(u0*C(h-1,t0-1),t0)))
   cap=min(l,C(u0-t0,h-t0));high=(S-sh)*cap
   return low,high
  vals=[mb(l,u0)for l,u0 in dlabels];wr=[C(j-(k-h),t0)for j in ws]
  row(Dv=[z[0]for z in vals],Wv=[-z for z in wr],name=f'support W moment lo {t0}')
  row(Dv=[-z[1]for z in vals],Wv=wr,name=f'support W moment hi {t0}')
 for u0 in range(h,v+1):
  hh=min(h,u0-h)
  if not hh:continue
  for i,H in enumerate(Hrows(u0,hh)[1:],1):
   # Bound the radial functional for each actual support using row caps.
   p=[H[j-(k-h)-(h-hh)] if 0<=j-(k-h)-(h-hh)<len(H) else Q(0) for j in ws];pp,den=introw(p)
   vv=[]
   for l,u1 in dlabels:
    if u1==u0:vv.append(l*den)
    else:
     todo=l*(l-1);z=0
     for t0 in sorted(range(h),key=lambda j:pp[j]):
      take=min(todo,l*C(h,t0)*C(u1-h,h-t0));z-=take*pp[t0];todo-=take
     assert not todo
     vv.append(z)
   row(Dv=[-z for z in vv],Wv=[-z for z in pp],name=f'support PSD {u0},{i}')
 # Four-cycle constraints, including all intersection types.
 if extra>=1:
  for i in ws:
   ids=[z for z,(ii,j) in enumerate(zij)if ii==i];zsum=[int(z in ids)for z in range(len(Z))];jr=[0]*k;wr=[0]*h;cap=min(degmax,C(h+i,k));wr[i-k+h]=-(cap-1);row(Wv=wr,Zv=zsum,name=f'Z upper {i}')
   for q in sorted(set([0,1,2,3,4,5,8,12,16,24,32,48,64,96,128,160,192,cap-1])):
    if 0<q<cap:
     jr=[0]*k;jr[i]=-q*(q+1);wr=[0]*h;wr[i-k+h]=2*q;row(Jv=jr,Wv=wr,Zv=[-z for z in zsum],name=f'Z tangent {i} {q}')
   for z in ids:
    j=zij[z][1];zz=[0]*len(Z);zz[z]=1;wr=[0]*h;wr[i-k+h]=-C(k,j)*C(h+i-k,k-j);row(Wv=wr,Zv=zz,name=f'Z pair cap {i},{j}')
    if i<j:
     zz[zij.index((j,i))]=-1;row(Zv=zz,eq=True,name=f'Z symmetric {i},{j}')
   for H in Hrows(h+i,h+i-k)[1:]:
    zz=[-H[j-(2*k-h-i)] if ii==i else Q(0) for ii,j in zij];hh,den=introw(zz);wr=[0]*h;wr[i-k+h]=-den;row(Wv=wr,Zv=hh,name=f'Z PSD {i}')
 # shore profile moments
 row(Xv=1,bv=V1,name='layer1 count');row(Xv=a,mv=-v,eq=True,name='layer1 A');row(Xv=b,mv=-C(v,3),eq=True,name='layer1 B')
 row(Xv=a*(a-1),Jv=[-C(h+j,k+1-2*k+j)for j in js],eq=True,name='layer1 AA')
 row(Xv=b*(b-1),Jv=[-C(h+j,k+3-2*k+j)for j in js],eq=True,name='layer1 BB')
 row(Xv=a*b,Ev=-8,eq=True,name='layer1 AB')
 row(Xv=a*(a-1)*b,Wv=[-C(n-3*k+j,k+1-2*k+j)for j in ws],eq=True,name='layer1 AAB')
 row(Xv=a*b*(b-1),Wv=[-C(n-3*k+j,k+3-2*k+j)for j in ws],eq=True,name='layer1 ABB')
 row(Xv=-a*good,Dv=support,eq=True,name='layer1 shadow A exact')
 row(Xv=-b*good,Dv=[max(shadow(l,v,h,3),ceil(Q(u0*C(h-1,2),3)))for l,u0 in dlabels],name='layer1 shadow B');row(Xv=b*good,Dv=[-min(C(u0,3),l*C(h,3))for l,u0 in dlabels],name='layer1 shadow B upper')
 row(Yv=1,bv=V2,name='layer2 count');row(Yv=c+f,mv=-2*C(v,2),eq=True,name='layer2 A')
 row(Yv=c*(c-1)+f*(f-1),Jv=[-2*C(h+j,R-2*k+j)for j in js],eq=True,name='layer2 AA')
 row(Yv=c*f,Ev=-12,eq=True,name='layer2 AB')
 row(Yv=c*f*(c+f-2),Wv=[-2*C(n-3*k+j,R-2*k+j)for j in ws],eq=True,name='layer2 AAB')
 row(Yv=-(c+f)*gg,Dv=[2*max(shadow(l,v,h,2),ceil(Q(u0*C(h-1,1),2)))for l,u0 in dlabels],name='layer2 shadow');row(Yv=(c+f)*gg,Dv=[-2*min(C(u0,2),l*C(h,2))for l,u0 in dlabels],name='layer2 shadow upper')
 row(Yv=(f*s+c*t)*gg,Xv=-6*b*good,eq=True,name='adjacent marked')
 row(Yv=(s+t)*gg,Xv=-2*u*good,eq=True,name='adjacent unmarked')
 if extra>=1:
  row(Xv=a*(a-1)*b*(b-1),Zv=[-C(h-2*k+i+j,k+1-2*k+i)for i,j in zij],eq=True,name='layer1 AABB')
  row(Yv=c*(c-1)*f*(f-1),Zv=[-C(h-2*k+i+j,R-2*k+i)for i,j in zij],eq=True,name='layer2 AABB')
 # cost and overlap: multiply all by common exact denominator
 costden=lcm(d,50,V1*(k+1)*dd,V2*R*Jmax**2)
 costden=lcm(costden,lam.denominator);cost=lp.new();cost[E]=int((-Q(2,d)-lam)*costden)
 cost[X1]=(2*N*(costden//(V1*(k+1)*dd)))*(k+1-a)*(dd-b)*good
 cost[X2]=(N*(costden//(V2*R*Jmax**2)))*(R*(Jmax*Jmax-c*f)-Jmax*(s*(Jmax-f)+t*(Jmax-c)))*gg
 den=lcm(2*V2*R*Jmax*Jmax,V1*(k+1)*(k+3)*dd)
 row(Xv=-(den//(V1*(k+1)*(k+3)*dd))*(k+1-a)*(u*dd-b*(k+3))*good,Yv=(den//(2*V2*R*Jmax*Jmax))*((s*Jmax-c*R)*(Jmax-f)+(t*Jmax-f*R)*(Jmax-c))*gg,eq=True,name='E1E2')
 den=lcm(V2*R*R*Jmax*Jmax,V1*(k+1)*C(k+3,2)*dd)
 row(Xv=-(den//(V1*(k+1)*C(k+3,2)*dd))*(k+1-a)*(w*dd-b*C(k+3,2))*good,Yv=(den//(V2*R*R*Jmax*Jmax))*(s*Jmax-c*R)*(t*Jmax-f*R)*gg,eq=True,name='E1E3')
 # first-good rank identity
 den=lcm(costden,v,V1*(k+1)*(k+3),2*V2*R,lam.denominator)
 ecost=lp.new();ecost[E]=-int(lam*den);ecost[X1]=(-den//v)*a*good+(N*(den//(V1*(k+1)*(k+3))))*(2*(k+1)*(k+3)-a*(k+3)-u*(k+1))*good;ecost[X2]=N*(den//(2*V2*R))*(2*R-s-t)*gg
 lp.add(cost*(den//costden)-ecost,0,True,'earliest exact')
 # E2 <= union: cost correction >= central good event
 den=lcm(costden,d,lam.denominator,V2*Jmax*Jmax)
 rr=-cost*(den//costden);rr[E]=int((-Q(2,d)-lam)*den)-cost[E]*(den//costden);rr[X2]+=N*(den//(V2*Jmax*Jmax))*(Jmax-c)*(Jmax-f)*gg
 lp.add(rr,0,False,'union>=E2')
 # degree-conditioned occupancy tails
 if extra>=1:
  for tt,ids,aa,bb in [(1,X1,a,b),(3,X1,b,a),(2,X2,c,f)]:
   B=C(v-tt,k)
   qs=[q for q in sorted(set([1,2,3,4,5,6,8,10,12,15,20,25,30,40,50,60,80,100,120,150,180,200,B-1])) if 0<q<B]
   for q in qs:
    tv=[tails(l,tt,q,u0)for l,u0 in dlabels]
    for i,typ in enumerate(['mass','count','rawmass','smallcount']):
     if typ=='mass':fun=lambda a,b:a*np.maximum(0,b-q)
     elif typ=='count':fun=lambda a,b:a*(b>q)
     elif typ=='rawmass':fun=lambda a,b:a*b*(b>q)
     else:fun=lambda a,b:-a*((b>0)&(b<=q))
     if tt!=2:arr=fun(aa,bb);mult=1
     else:arr=fun(aa,bb)+fun(bb,aa);mult=2
     Dv=[(-1 if i<3 else 1)*z[i]*mult for z in tv];Dvi,den=introw(Dv)
     row(Dv=Dvi,Xv=arr*den if tt!=2 else None,Yv=arr*den if tt==2 else None,name=f'tail{tt} {q} {typ}')
 # Degree realization inequalities
 if extra>=1:
  cap=(m-2+220)//2
  if cap<degmax:row(Dv=(ds>cap).astype(np.int64),bv=1,name='pair degree cap')
  for q in sorted(set([2,3,4,5,6,8,10,12,15,20,25,30,40,50,60,80,100,120,150,180,200,220,250,300,350,400,degmax])):
   if q<2 or q>degmax:continue
   high=ds>=q
   row(Dv=ds*(high.astype(np.int64)-(ds<=m-q).astype(np.int64)),name=f'degree adjacency {q}')
   Qmax=min(m,int(m*(em-1)/(q-1)))
   if 2*q>m:Qmax=min(Qmax,m-q,int(m*em/(2*q)));ee=Q(0)
   else:ee=min(Q(Qmax,2),sparse_bound(max(1,Qmax)));ee=Q(ceil(ee*10**5),10**5)
   row(Dv=np.where(high,ds*ee.denominator-ee.numerator,-np.minimum(ds,Qmax)*ee.denominator),name=f'degree subset {q}')
 fsize=C(n-1,k-1)+1;avgE=Q(N-2*fsize,fsize)*50;alpha=2+(Q(1,50)-lam)*avgE;D0=lcm(costden,alpha.denominator);cost=cost*(D0//costden);cost[Mv]=int((2-alpha)*D0)
 return lp,cost,D0


import json,os
from concurrent.futures import ProcessPoolExecutor

def add_core(lp,m,lo,hi):
 D=lp.groups['D'][1];ds=np.array([l for l,u0 in lp.groups['D'][0]],dtype=np.int64);E=lp.groups['E'][1][0]
 em=min(Q(hi,2),sparse_bound(max(hi,1)));em=Q(ceil(em*10**5),10**5)
 r=lp.new();r[D]=ds>=2;lp.add(r,hi,name='core upper');lp.add(-r,-lo,name='core lower')
 r=lp.new();r[D]=np.where(ds>=2,ds*em.denominator-em.numerator,-em.denominator);lp.add(r,name='core sparse')
 r=lp.new();r[D]=np.maximum(0,ds-hi+1);r[D[0]]=-1;lp.add(r,name='core leaf capacity')
 r=lp.new();r[D]=np.where(ds>=2,2*ds-(lo+hi),-2);lp.add(r,-lo*hi,name='core mantel chord')
 for q in sorted(set([2,4,6,8,10,15,20,30,40,50,60,80,100,150,200,250,300,350,400,int(max(ds))])):
  if q<3 or q>max(ds):continue
  cap=hi
  if 2*q>m:cap=min(cap,m-q);ee=Q(0)
  else:ee=min(Q(cap,2),sparse_bound(max(1,cap)));ee=Q(ceil(ee*10**5),10**5)
  r=lp.new();r[D]=np.where(ds>=q,ds*ee.denominator-ee.numerator,-np.minimum(ds,cap)*ee.denominator);lp.add(r,name=f'core subset {q}')

def check(args):
 lo,hi,ql,qh=args;t0=time.time();a=local(hi,1,lam=Q(1,25),lo=lo)
 if a is None:return (args,True,'edge impossible',None,None)
 lp,c,den=a
 if ql>=0:add_core(lp,hi,ql,qh)
 val,res,dual=lp.solve(c,den,True)
 if val is not None and val>0:
  out={'m':[lo,hi],'q':[ql,qh],'certificate':dual,'lower':str(val)}
  path=os.environ.get('RANK9_CERT_DIR','/tmp/rank9_certs');os.makedirs(path,exist_ok=True)
  with open(f'{path}/{lo}_{hi}_{ql}_{qh}.json','w') as f:json.dump(out,f,separators=(',',':'))
  return (args,True,str(float(val)),round(time.time()-t0,2),None)
 return (args,False,str(None if val is None else float(val)),round(time.time()-t0,2),None if not res.success else (float(res.x[lp.groups['m'][1][0]]),float(sum(res.x[lp.groups['D'][1]][1:])),float(res.x[0])))

def tasks():
 out=[(lo,min(lo+29,300),-1,-1) for lo in range(2,301,30)]
 out += [(lo,min(lo+9,468),-1,-1)for lo in list(range(301,411,10))+[451,461]]
 for lo in [411,421,431,441]:
  hi=lo+9
  for ql in range(1,hi+1,80):
   qh=min(ql+79,hi)
   if lo in [431,441] and ql==241:
    out.append((lo,hi,241,280))
    out.extend((lo,hi,q,q+9)for q in range(281,321,10))
   elif lo==441 and ql==321:
    out.extend([(lo,hi,321,360),(lo,hi,361,400)])
   else:out.append((lo,hi,ql,qh))
 for m in range(2,469):
  for q in range(0 if m==2 else 1,m+1):
   assert any(lo<=m<=hi and (ql<0 or ql<=q<=qh)for lo,hi,ql,qh in out),(m,q)
 assert len(out)==56
 return out

def replay_saved(path):
 for lo,hi,ql,qh in tasks():
  data=json.load(open(os.path.join(path,f'{lo}_{hi}_{ql}_{qh}.json')))
  assert data['m']==[lo,hi] and data['q']==[ql,qh]
  lp,c,den=local(hi,1,lam=Q(1,25),lo=lo)
  if ql>=0:add_core(lp,hi,ql,qh)
  kind,dual=data['certificate']
  assert kind in ('bound','infeasible')
  val=lp.lower(c if kind=='bound' else lp.new(),den if kind=='bound' else 1,dual)
  assert val>0 and val==Q(data['lower']),((lo,hi,ql,qh),val)
  print('PASS exact saved',lo,hi,ql,qh,kind,float(val),flush=True)

if __name__=='__main__':
 import argparse
 pa=argparse.ArgumentParser();pa.add_argument('--workers',type=int,default=3);pa.add_argument('--saved',default=None);pa.add_argument('--batch',type=int,default=0);pa.add_argument('--batches',type=int,default=1);args=pa.parse_args()
 assert 0<=args.batch<args.batches
 if args.saved:replay_saved(args.saved)
 else:
  with ProcessPoolExecutor(max_workers=args.workers)as p:
   for result in p.map(check,tasks()[args.batch::args.batches]):
    print('PASS' if result[1] else 'FAIL',result,flush=True);assert result[1],result
  print('RANK NINE SUPPORT PACKING: all assigned interval certificates exact',flush=True)
