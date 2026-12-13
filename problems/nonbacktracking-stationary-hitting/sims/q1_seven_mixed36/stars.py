# Seven-spoke specialization of the preceding six-spoke rational certificate.
"""Finite first-hidden-star relaxations; all arithmetic exact."""
from fractions import Fraction as F
from count import h,f,phi
from refine import f1,kneed,ktest,data,cubic_g
from short import inv,perms
from itertools import product,combinations
from collections import Counter

def aff(x=0,e=0,g=0):return (F(x),F(e),F(g))
def add(*v):return tuple(map(sum,zip(*v))) if v else aff()
def scale(x,s):return tuple(y*s for y in x)
def sub(x,y):return add(x,scale(y,-1))
def ev(x,e,g=0):return x[0]+x[1]*e+x[2]*g
GZ=aff(g=1); E=aff(e=1)

def interval(con,lo,hi):
 lower=[];upper=[]
 for x in con:
  if x[2]>0:lower.append(scale(x,-1/x[2]))
  elif x[2]<0:upper.append(scale(x,-1/x[2]))
  else:
   a,b,_=x
   if b>0:lo=max(lo,-a/b)
   elif b<0:hi=min(hi,-a/b)
   elif a<0:return None
   if hi<lo or hi<=0:return None
 for x in lower:
  for y in upper:
   a,b,_=sub(y,x)
   if b>0:lo=max(lo,-a/b)
   elif b<0:hi=min(hi,-a/b)
   elif a<0:return None
   if hi<lo or hi<=0:return None
 return lo,hi

class Problem:
 def __init__(self,d,b,w,l,M):
  self.d=d;self.b=b;self.w=w;self.l=l;self.M=M;self.R,self.c,self.C,self.rs=data(d,b)
  self.a=F(1,d);self.t=tuple(b[i]-1-sum(w[i]) for i in range(7));self.D=[sum(w[i][j]*h(b[i],b[j]) for j in range(7) if w[i][j]) for i in range(7)]
  self.g=[aff(r*(1-r),-r) for r in self.R];self.q=[aff(2*self.a*r,-r) for r in self.R];self.qmin=self.q[0]
  self.base=7+sum(w[i][j]*l[i][j] for i,j in combinations(range(7),2))+sum(self.t)
  self.ehi=F(7,d*self.base)
  self.LD=[[self.D[i]+self.c[i] if i==j else -w[i][j]*h(b[i],b[j]) if w[i][j] else F(0) for j in range(7)] for i in range(7)]
  self._short_cache={}
  self.need=[kneed(self.R[i],self.c[i],self.C,F(0))-self.D[i] for i in range(7)]
 def short(self,r,n):
  key=(r,n)
  if key in self._short_cache:return self._short_cache[key]
  b=self.b;R=self.R;c=self.c
  q=[n[i]*h(b[i],r) for i in range(7)];s=[(self.t[i]-n[i])*h(b[i],3) for i in range(7)];w=(r-sum(n))*h(r,3)
  t=s+[w];tt=sum(t)
  A=[row+[F(0)] for row in self.LD]+[[F(0)]*8]
  for i in range(7):A[i][i]+=q[i]+s[i];A[i][7]=A[7][i]=-q[i]
  A[7][7]=sum(q)+w
  if tt:
   for i in range(8):
    for j in range(8):A[i][j]-=t[i]*t[j]/tt
  Q=inv(A);self._short_cache[key]=Q;return Q
 def types(self,use_short=True):
  out=[];counts=Counter();b=self.b;d=self.d;R=self.R;c=self.c;C=self.C
  pp=[p for p in perms(b) if all((self.w[i][j],self.l[i][j])==(self.w[p[i]][p[j]],self.l[p[i]][p[j]]) for i in range(7) for j in range(7))]
  for r in self.rs:
   done=set()
   for n in product(*(range(1+min(self.t[i],r)) if b[i]==r and b[i]!=3 else range(1+min(1,self.t[i])) for i in range(7))):
    nz=sum(n)
    if not 0<nz<=r or n in done:continue
    orbit={tuple(n[i] for i in p) for p in pp};done.update(orbit)
    q=[n[i]*h(b[i],r) for i in range(7)];S=sum(q);rem=r-nz;den=S+rem*max(f(r,s) for s in self.rs)
    cap=tuple(x-x*x/den for x in q)
    if any(n[i] and self.need[i]>=cap[i]+(self.t[i]-n[i])*max(f1(b[i],s) for s in self.rs) for i in range(7)):continue
    counts['coarse']+=1
    lo=F(0);hi=min(self.ehi,F(7,d*(self.base+rem)))
    lower=1/C+1/(S+rem*h(r,3))
    if use_short:
     Q=self.short(r,n)
     for i in range(7):hi=min(hi,(R[i]*(1-R[i])-Q[i][i])/R[i])
     lower=max(lower,Q[7][7])
    else:Q=None
    hi=min(hi,((phi(r)-phi(d))/lower-(1-F(14,d)))/7)
    if hi<=0:continue
    counts['short']+=1
    for lab in product(*((0,) if not ni else (2,) if ni>1 else (1,2) if b[i]==r else (1,) for i,ni in enumerate(n))):
     cub=[i for i in range(7) if n[i] and b[i]==3]
     if cub and len({lab[i] for i in cub})>1:continue
     if cub:
      required={(b[j],self.l[i][j]) for i in cub for j in range(7) if self.w[i][j]}
      if len(required)>1:continue
      opp=list(required) if required else [(s,f0) for s in self.rs for f0 in ((1,2) if s==3 else (1,))]
      e=lab[cub[0]]
     else:opp=[(None,None)];e=None
     for s,f0 in opp:
      con=[]
      def ge(x):con.append(x)
      def eq(x):ge(x);ge(scale(x,-1))
      ge(sub(GZ,aff(lower)))
      qz=add(GZ,aff(phi(d)-phi(r)))
      ge(sub(qz,self.qmin))
      lhs=add(*(scale(sub(qz,self.q[i]),q[i]) for i in range(7) if n[i]),scale(sub(qz,self.qmin),rem*h(r,3)))
      rhs=scale(E,sum(n[i]*lab[i] for i in range(7))+rem)
      if rem:ge(sub(lhs,rhs))
      else:eq(sub(lhs,rhs))
      gz_known=[]
      if cub:
       g0,g1=cubic_g(d,r,e,s,f0);eq(sub(GZ,aff(g0,-g1)));gz_known.append(aff(g0,-g1))
      sumknown=aff();unknown=[]
      for i in range(7):
       if not n[i]:unknown.append(i);continue
       rr=1/h(b[i],r);p=aff(F(1,b[i])+F(1,r),-lab[i]);res=scale(p,rr)
       gi=self.g[i];v=scale(add(gi,GZ,scale(res,-1)),F(1,2))
       ge(v);ge(sub(gi,v));ge(sub(GZ,v));sumknown=add(sumknown,scale(v,c[i]))
       if Q is not None:
        ge(sub(add(gi,GZ,scale(v,-2)),aff(Q[i][i]+Q[7][7]-2*Q[i][7])))
        ge(sub(add(gi,GZ,scale(v,2)),aff(Q[i][i]+Q[7][7]+2*Q[i][7])))
       if self.t[i]==1:
        rsum=sub(aff(1),aff(self.a+F(1,b[i]),-1))
        for j in range(7):
         if not self.w[i][j]:continue
         hij=h(b[i],b[j]);rij=1/hij;target=aff(rij*(1-rij),-rij*self.l[i][j])
         term=scale(add(sub(gi,self.g[j]),target),self.w[i][j]*hij/2)
         rsum=sub(rsum,term)
        gz=add(gi,res,scale(rsum,-2*rr));eq(sub(GZ,gz));gz_known.append(gz)
      ge(sub(aff(1),sumknown))
      for choices in product((0,1),repeat=len(unknown)):
       maxsum=add(sumknown,*(scale(GZ if z else self.g[i],c[i]) for i,z in zip(unknown,choices)))
       ge(sub(maxsum,aff(1)))
      if rem==0:
       gz=scale(add(aff(2),*(sub(scale(self.g[i],q[i]),aff(n[i]*(F(1,b[i])+F(1,r)),-n[i]*lab[i])) for i in range(7) if n[i])),1/S)
       eq(sub(GZ,gz));gz_known.append(gz)
      if d>14:ge(sub(aff((phi(r)-phi(d))/(1-F(14,d))),GZ))
      hi2=min(hi,F(7,d*(self.base+rem+sum(n[i]*(lab[i]-1) for i in range(7) if n[i]))))
      for i in range(7):
       if n[i]:
        capi=self.D[i]+cap[i]+(self.t[i]-n[i])*max(f1(b[i],u) for u in self.rs)
        hi2=min(hi2,(R[i]*(1-R[i])-1/C-(1-c[i]/C)**2/(c[i]+capi-c[i]*c[i]/C))/R[i])
      if hi2<=0:continue
      if gz_known:
       g0,g1,_=gz_known[0];con=[aff(x[0]+x[2]*g0,x[1]+x[2]*g1) for x in con]
      iv=interval(con,lo,hi2)
      if iv is None:continue
      if self.M is not None:
       es=[F(1,m) for m in self.M if iv[0]<=F(1,m)<=iv[1]]
       if not es:continue
      elif iv[0]>0:
       from math import gcd
       step=d//gcd(d,7);mlo=(1/iv[1]).__ceil__();mhi=(1/iv[0]).__floor__()
       if (mlo+step-1)//step*step>mhi:continue
      # Transport full types under the direct-boundary automorphism group.
      out.extend((r,nn,ll,(s,f0) if cub else None,cc,iv,tuple(gz_known)) for nn,ll,cc in {(tuple(n[i] for i in p),tuple(lab[i] for i in p),tuple(cap[i] for i in p)) for p in pp})
  return list(dict.fromkeys(out)),counts

def caps_filter(P,types):
 while True:
  dp=[]
  for i in range(7):
   t=P.t[i];a=[None]*(t+1);a[0]=F(0)
   best={k:max((z[4][i] for z in types if z[1][i]==k),default=None) for k in range(1,t+1)}
   for k in range(1,t+1):
    v=[a[k-j]+best[j] for j in range(1,k+1) if a[k-j] is not None and best[j] is not None]
    if v:a[k]=max(v)
   if a[t] is None or a[t]<=P.need[i]:return []
   dp.append(a)
  new=[z for z in types if all(not z[1][i] or (dp[i][P.t[i]-z[1][i]] is not None and z[4][i]+dp[i][P.t[i]-z[1][i]]>P.need[i]) for i in range(7))]
  if len(new)==len(types):return new
  types=new
