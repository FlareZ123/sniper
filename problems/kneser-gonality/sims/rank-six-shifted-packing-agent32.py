#!/usr/bin/env python3
"""Exact rational permutation-cut LP helpers for KG(15,6)."""
from fractions import Fraction as Q
from math import comb,isqrt,ceil
from functools import lru_cache
import sys,json,time
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
SCALE=10**18

def C(n,k):return comb(n,k) if 0<=k<=n else 0
@lru_cache(None)
def Hrows(n,k):
 w=[C(k,j)*C(n-k,k-j)for j in range(k+1)]; rows=[]
 for i in range(k+1):
  p=[Q(C(j,i))for j in range(k+1)]
  for v in rows:
   t=sum(a*b*c for a,b,c in zip(p,v,w))/sum(a*a*b for a,b in zip(v,w))
   p=[a-t*b for a,b in zip(p,v)]
  rows.append([x/p[-1]for x in p])
 return rows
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
class LP:
 def __init__(self):self.c=[];self.bounds=[];self.eq=[];self.le=[]
 def var(self,c=0,lo=0,hi=None):
  assert hi is not None and lo<=hi,(lo,hi)
  i=len(self.c);self.c.append(Q(c));self.bounds.append((Q(lo),Q(hi)));return i
 def add(self,terms,rhs=0,eq=False):
  d={}
  for i,a in terms:
   if a:d[i]=d.get(i,0)+Q(a)
  (self.eq if eq else self.le).append(({i:a for i,a in d.items()if a},Q(rhs)))
 def lower(self,dual,obj=None):
  z=self.c.copy() if obj is None else list(obj);b=Q(0)
  assert len(dual)==2
  for rs,ds,eq in [(self.le,dual[0],False),(self.eq,dual[1],True)]:
   prev=-1
   for i,a in ds:
    assert prev<i<len(rs) and isinstance(a,int) and (eq or a<=0);prev=i
    y=Q(a,SCALE);r,rhs=rs[i];b+=y*rhs
    for j,v in r.items():z[j]-=y*v
  return b+sum(min(a*l,a*u) for a,(l,u) in zip(z,self.bounds))
 def generate(self,exact=True,phase=False):
  def mat(rs,phase=False):
   data=[];idx=[];ptr=[0];rhs=[];sc=[]
   for r,b in rs:
    s=max(1.,max((abs(float(v)) for v in r.values()),default=0.)) if phase else 1.
    data.extend(float(v)/s for v in r.values());idx.extend(r);rhs.append(float(b)/s);sc.append(s)
    if phase:data.append(-1.);idx.append(len(self.c))
    ptr.append(len(data))
   return csr_matrix((data,idx,ptr),shape=(len(rs),len(self.c)+int(phase))),np.array(rhs),sc
  if phase:
   rows=self.le+self.eq+[({j:-a for j,a in r.items()},-b) for r,b in self.eq]
   A,b,sc=mat(rows,True);E=f=None
   c=np.r_[np.zeros(len(self.c)),1.];bounds=[(float(l),float(u))for l,u in self.bounds]+[(0,None)]
  else:
   A,b,_=mat(self.le);E,f,_=mat(self.eq);c=np.array(self.c,float);bounds=[(float(l),float(u))for l,u in self.bounds]
  res=linprog(c,A_ub=A,b_ub=b,A_eq=E,b_eq=f,bounds=bounds,method='highs',options={'dual_feasibility_tolerance':1e-8,'primal_feasibility_tolerance':1e-8})
  if not res.success:return None,None,res.message,None
  if not exact:return None,res.fun,res.fun,res.x
  if phase:
   ys=[int(round(float(y/s)*SCALE)) for y,s in zip(res.ineqlin.marginals,sc)];i=len(self.le);j=len(self.eq)
   dual=[[[k,v]for k,v in enumerate(ys[:i])if v],[[k,v]for k,(x,y) in enumerate(zip(ys[i:i+j],ys[i+j:]))if(v:=x-y)]]
   return dual,self.lower(dual,[Q(0)]*len(self.c)),res.fun,res.x
  dual=[[[i,int(round(float(a)*SCALE))]for i,a in enumerate(z)if round(float(a)*SCALE) and (eq or a<0)] for z,eq in [(res.ineqlin.marginals,False),(res.eqlin.marginals,True)]]
  return dual,self.lower(dual),res.fun,res.x
@lru_cache(None)
def sparse(n,k,L):
 w=[C(k,j)*C(n-k,k-j)for j in range(k+1)];lp=LP();x=[lp.var(c=-1 if j==0 else 0,lo=1 if j==k else 0,hi=1 if j==k else min(L,wj))for j,wj in enumerate(w)]
 for row in Hrows(n,k)[1:]:lp.add([(j,-v) for j,v in enumerate(row)])
 lp.add([(j,1) for j in x],L)
 du,val,_,_=lp.generate();assert val is not None
 return -val,du
@lru_cache(None)
def min_support(a,r):return next(z for z in range(r+1)if C(z,2)>=a)
@lru_cache(None)
def top_incidence(v,h,t,l,r):
 B=C(v-t,h-t);V=C(v,t);H=C(v,h);K=C(h,t)
 if t==1:
  left=l;z=0
  for i in range(min(r,h),-1,-1):
   x=min(left,C(r,i)*C(v-r,h-i));z+=i*x;left-=x
  assert left==0
  return z
 sigma=C(h-1,t-1)*C(v-t-1,h-t)
 mu=Q(r*l*K,V);rad=Q(sigma*l*(H-l)*r*(V-r),H*V)
 den=mu.denominator*rad.denominator
 z=(mu.numerator*(den//mu.denominator)+isqrt(rad.numerator*(den*den//rad.denominator)))//den
 return min(z,r*min(l,B),l*min(r,K))
@lru_cache(None)
def tail_caps(v,h,t,l,q):
 V=C(v,t);K=C(h,t);B=C(v-t,h-t);z=min(l,B);sh=shadow(l,v,h,t)
 if z<=q:return Q(0),0
 upper=Q(z-q,max(1,z-1))*(l*K-sh)
 cnt=min(V,l*K//(q+1),(l*K-sh)//q)
 vals=[top_incidence(v,h,t,l,r) for r in range(cnt+1)]
 return min(upper,max(x-q*r for r,x in enumerate(vals))),max(r for r,x in enumerate(vals) if x>=(q+1)*r)

def local(m,lam,extension=None):
 n,k,h,v=15,6,3,9;N=C(n,k);d=C(v,k);M=C(n-1,k);dd=C(v-1,k);nc=C(n,k+1);L=LP()
 elo=max(m-1,(m*d-M)//2+1);ehi=m*m//4
 if elo>ehi:return None
 E=L.var(c=-Q(2,d)-lam,lo=elo,hi=ehi);degmax=min(m-1,35)
 D={a:L.var(hi=m)for a in range(1,degmax+1)}
 L.add([(i,1)for i in D.values()],m,True);L.add([(i,a)for a,i in D.items()]+[(E,-2)],0,True)
 J={j:L.var(hi=min(m*(m-1),m*C(k,j)*C(v,k-j)))for j in range(k)}
 L.add([(J[0],1),(E,-2)],0,True);L.add([(i,1)for i in J.values()],m*(m-1),True)
 for H in Hrows(n,k)[1:]:L.add([(J[j],-H[j])for j in J],m)
 W={j:L.var(hi=m*degmax*(degmax-1))for j in range(k-h,k)}
 L.add([(i,1)for i in W.values()]+[(i,-a*(a-1))for a,i in D.items()],0,True)
 for j,i in W.items():L.add([(i,1),(J[j],-min(degmax,C(h+j,k)))])
 for H in Hrows(v,h)[1:]:L.add([(W[j],-H[j-k+h])for j in W]+[(E,-2)])
 L.add([(i,a*a)for a,i in D.items()]+[(E,-m)])
 L.add([(E,2)],m*sparse(n,k,m)[0])
 L.add([(i,1)for a,i in D.items()if 2*a>m-2+C(n-k-1,k)],1)
 for t in range(2,degmax+1):
  L.add([(i,a)for a,i in D.items()if a>=t]+[(i,-a)for a,i in D.items()if a<=m-t])
  qhi=min(m,int(m*(sparse(n,k,m)[0]-1)//(t-1)))
  if 2*t>m:qhi=min(qhi,m-t,int(m*sparse(n,k,m)[0]//(2*t)))
  if qhi==0:L.add([(i,1)for a,i in D.items()if a>=t]);continue
  cap=Q(0) if 2*t>m else min(sparse(n,k,qhi)[0],Q(qhi,2))
  L.add([(i,a-cap)for a,i in D.items()if a>=t]+[(i,-min(a,qhi))for a,i in D.items()if a<t])
 X={}
 for a in range(min(m,k+1)+1):
  for b in range(min(m-a,dd)+1):
   if not(a or b)or(a*b and(max(a,b)>degmax or a*b>ehi)):continue
   for u in (range(min_support(b,k+2),min(k+2,2*b)+1)if a*b else [0]):
    cost=Q(N,nc)*(1-Q(a,k+1))*(2-Q(b,dd)-Q(u,k+2))if a*b else 0
    X[a,b,u]=L.var(c=cost,hi=nc)
 def t(f):return [(i,f(a,b,u))for(a,b,u),i in X.items()]
 L.add(t(lambda a,b,u:1),nc)
 L.add(t(lambda a,b,u:a),m*C(v,1),True);L.add(t(lambda a,b,u:b),m*C(v,2),True)
 L.add(t(lambda a,b,u:a*(a-1))+[(J[j],-C(h+j,k+1-2*k+j))for j in J],0,True)
 L.add(t(lambda a,b,u:b*(b-1))+[(J[j],-C(h+j,k+2-2*k+j))for j in J],0,True)
 L.add(t(lambda a,b,u:a*b)+[(E,-2*C(h,1))],0,True)
 L.add(t(lambda a,b,u:a*(a-1)*b)+[(W[j],-C(n-3*k+j,k+1-2*k+j))for j in W],0,True)
 L.add(t(lambda a,b,u:a*b*(b-1))+[(W[j],-C(n-3*k+j,k+2-2*k+j))for j in W],0,True)
 for lev in [1,2]:
  side=lambda a,b:(a,b)if lev==1 else(b,a)
  L.add(t(lambda a,b,u:-side(a,b)[0]if a*b else 0)+[(i,shadow(a,v,h,lev))for a,i in D.items()])
  B=C(v-lev,k);K=C(h,lev)
  for q in range(1,B):
   U=[];cnt=[];mass=[];low=[]
   for a,i in D.items():
    uu,ct=tail_caps(v,h,lev,a,q);U.append((i,-uu));cnt.append((i,-ct))
    ma=min(a*K,max(top_incidence(v,h,lev,a,s)for s in range(ct+1)))if min(a,B)>q else 0
    mass.append((i,-ma));low.append((i,shadow(a,v,h,lev)if min(a,B)<=q else 0))
   L.add(t(lambda a,b,u:side(a,b)[0]*max(0,side(a,b)[1]-q))+U)
   L.add(t(lambda a,b,u:side(a,b)[0]*int(side(a,b)[1]>q))+cnt)
   L.add(t(lambda a,b,u:side(a,b)[0]*side(a,b)[1]*int(side(a,b)[1]>q))+mass)
   L.add(t(lambda a,b,u:-side(a,b)[0]*int(0<side(a,b)[1]<=q))+low)
 # Good extension counts; complement reverses the two interior levels.
 L.add(t(lambda a,b,u:a*u-2*b if a*b else 0),0,True)
 direct=t(lambda a,b,u:Q(N,nc)*(2-Q(a,k+1)-Q(u,k+2))-Q(a,k+3)if a*b else 0)+[(E,-lam)]
 L.add([(i,c)for i,c in enumerate(L.c)]+[(i,-c)for i,c in direct],0,True)
 # Cross-level convex tail transport. At a good prefix the extensions are
 # indexed by points of the right complementary pair graph.
 def bounds(b,u,g,hi):
  z=min(b,u-1);a,rem=divmod(2*b,u)
  if not hi:return u*g(a)+rem*(g(a+1)-g(a))
  if z<=1:return u*g(1)
  return u*g(1)+Q(g(z)-g(1),z-1)*(2*b-u)
 for p in [-1,0,1,2,3,4,5,6]:
  g=(lambda x:int(x>0))if p==-1 else(lambda x,p=p:max(0,x-p))
  for q in [-1,0,1,2,3,4,5,6]:
   hfun=(lambda x:int(x>0))if q==-1 else(lambda x,q=q:max(0,x-q))
   if p>=q:continue
   # g(a)*sum h(deg) equals h(a)*sum g(deg) by complement.
   L.add(t(lambda a,b,u:g(a)*bounds(b,u,hfun,False)-hfun(a)*bounds(b,u,g,True)if a*b else 0))
   L.add(t(lambda a,b,u:hfun(a)*bounds(b,u,g,False)-g(a)*bounds(b,u,hfun,True)if a*b else 0))
 # Four-cycle moments: both left and right pairs fit in disjoint unions.
 Z={}
 for i in W:
  for j in W:
   if i+j<2*k-h:continue
   Z[i,j]=L.var(hi=L.bounds[W[i]][1]*C(k,j)*C(h+i-k,k-j))
 for (i,j),z in Z.items():
  if i<j:L.add([(z,1),(Z[j,i],-1)],0,True)
  L.add([(z,1),(W[i],-C(k,j)*C(h+i-k,k-j))])
 for i,wi in W.items():
  zz=[(z,1)for(ii,j),z in Z.items()if ii==i];cap=C(h+i,k)
  L.add(zz+[(wi,-max(0,cap-1))])
  for q in range(1,cap):L.add([(z,-c)for z,c in zz]+[(wi,2*q),(J[i],-q*(q+1))])
  rr=h+i-k
  if rr>0:
   for H in Hrows(h+i,rr)[1:]:L.add([(z,-H[j-(2*k-h-i)])for(ii,j),z in Z.items()if ii==i]+[(wi,-1)])
 L.add(t(lambda a,b,u:a*(a-1)*b*(b-1))+[(z,-C(h-2*k+i+j,k+1-(2*k-i)))for(i,j),z in Z.items()],0,True)
 if extension is not None:extension(L,X,J,W,Z,k)
 return L,D

if __name__=='__main__':
 lam=Q(9,50);delta=Q(31,50);N=C(15,6);F=C(14,5)+1
 assert F==2003 and N==5005
 for m in range(2,46):
  x=local(m,lam);assert x is not None
  L,D=x;du,val,num,z=L.generate()
  if z is None:
   du,val,num,z=L.generate(phase=True);assert val is not None and val>0,(m,val,num)
   print('PASS infeasible',m,float(val),flush=True)
  else:
   assert val+delta*m>0,(m,val,num)
   print('PASS shifted',m,float(val+delta*m),flush=True)
 cap=2*(Q(N,F)-2+delta)/lam
 print('PASS global mean degree <=',cap,float(cap))
