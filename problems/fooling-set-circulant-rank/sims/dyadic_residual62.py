"""Exact partial exponent-five conductor certificate; no numerical feasibility tests."""
from dyadic_central_cover49 import phi, product, search, expand, classify
from fractions import Fraction as F
from functools import lru_cache
from math import prod, isqrt
import collections

@lru_cache(None)
def ram(p,i,x):
 if i==0:return F(1)
 d=p**i
 if x%d==0:return F(1)
 if x%(d//p)==0:return F(-1,p-1)
 return F(0)

class Linear:
 def __init__(self,n):self.n=n;self.rows={};self.bad=False
 def add(self,r,b=0):
  if self.bad:return
  r=[F(x) for x in r]+[F(b)]
  for i,t in sorted(self.rows.items()):
   if r[i]:
    z=r[i];r=[x-z*y for x,y in zip(r,t)]
  for i in range(self.n):
   if r[i]:
    z=r[i];self.rows[i]=[x/z for x in r];return
  if r[-1]:self.bad=True

def check(S,b,p,a,q):
 S=tuple(sorted(map(tuple,S)));ps=(2,p,q);ex=(b,a,1);N=len(S)
 L=Linear(N);L.add([1]*N,1);L.add([1-2*(s[0]==b) for s in S],0)
 def evalrow(xs):
  return [prod(ram(r,i,x) for r,i,x in zip(ps,s,xs)) for s in S]
 # Additive subgroup restriction equations.
 for cuts in product(*(range(e+1) for e in ex)):
  rem=tuple(e-c for e,c in zip(ex,cuts));active=[i for i,e in enumerate(rem) if e]
  if len(active)<2:continue
  proj=[tuple(max(0,i-c) for i,c in zip(s,cuts)) for s in S]
  sizes=[r**e for r,e in zip(ps,rem)]
  P=set(proj)
  for k in active:
   if any(t[k] and any(t[j] for j in active if j!=k) for t in P):continue
   A=[k];B=[j for j in active if j!=k]
   if 0 in B:A,B=B,A
   na=prod(sizes[i] for i in A);nb=prod(sizes[i] for i in B)
   ca=[];cb=[]
   for t in product(*(range(e+1) for e in rem)):
    if not any(t):continue
    w=prod(phi(r,i) for r,i in zip(ps,t));row=[int(s==t) for s in proj]
    if any(t[i] for i in A):
     if any(t[i] for i in B):continue
     if 0 in A:L.add(row,F(w,na))
     else:ca.append((row,w))
    else:
     if 0 in A:L.add(row,F(w,2*nb))
     else:cb.append((row,w))
   if 0 not in A:
    for C in (ca,cb):
     if not C:continue
     rr,ww=C[0]
     for r,w in C[1:]:L.add([ww*x-w*y for x,y in zip(r,rr)])
    if ca and cb:
     ra,wa=ca[0];rb,wb=cb[0]
     L.add([F(na,wa)*x+F(nb,wb)*y for x,y in zip(ra,rb)],F(3,2))
   if L.bad:return 'additive',cuts,k
  # Nontrivial signed cofactor transform forces self-opposite coset zero.
  if rem[0]>1:
   c=max((i for i,j,k in P if j or k),default=0)
   if 0<c<rem[0] and all(len({i==c for i,j,k in P if i<=c and j==u and k==v})<=1 for u,v in product(range(rem[1]+1),range(rem[2]+1)) if u or v):
    L.add(evalrow((2**(cuts[0]+c-1),0,0)))
    if L.bad:return 'signed',cuts,c
  # Only the chosen odd offset sector needs a unique sign.
  if rem[0]>1:
   for k in (1,2):
    if not rem[k]:continue
    c=max((t[0] for t in P if t[k]),default=0)
    if not 0<c<rem[0] or any(t[0]>c and (t[1] or t[2]) for t in P):continue
    if not all(len({i==c for i,j,l in P if (j,l)==(u,v) and i<=c})<=1 for u,v in product(range(rem[1]+1),range(rem[2]+1)) if (u,v)[k-1]):continue
    L.add(evalrow((2**(cuts[0]+c-1),0,0)))
    if L.bad:return 'offset_sign',cuts,(k,c)
 # Common functional opposite-offset constraints, after arbitrary subgroup cuts.
 for cuts in product(*(range(e+1) for e in ex)):
  rem=tuple(e-c for e,c in zip(ex,cuts));active=[i for i,e in enumerate(rem) if e]
  if len(active)<3:continue
  P={tuple(max(0,i-c) for i,c in zip(s,cuts)) for s in S}
  for k in active:
   mix=[t for t in P if t[k]]
   if not mix:continue
   for i in active:
    if i==k:continue
    j=next(j for j in active if j not in (i,k))
    ci=max(t[i] for t in mix);cj=max(t[j] for t in mix)
    if ci>=rem[i] or cj==0:continue
    for ell in range(ci+1,rem[i]+1):
     J={t[j] for t in P if t[k]==0 and t[i]==ell and t[j]<=cj}
     if not J:continue
     for v in range(cj):
      vals={ram(ps[j],d,ps[j]**v) for d in J}
      if vals not in ({F(1)},{F(-1)}):continue
      xs=[0,0,0];xs[j]=ps[j]**(cuts[j]+v)
      row=[prod(ram(r,d,x) for r,d,x in zip(ps,s,xs)) if s[k]>cuts[k] else 0 for s in S]
      L.add(row)
      if L.bad:return 'common',cuts,(k,i,j,ell,v)
 return None

def prime(n):return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def analytic(b,p,a,q):
 X=2**b;P=p**a
 return b<=4 or a<=1 or X>=2*max(P,q) or q>=2*X+1 or (P>=2*X and (q>=5 or phi(p,a)>=2*X))
def profiles(b):
 X=2**b
 for p in range(3,isqrt((5*X)//2)+1,2):
  if not prime(p):continue
  a=2
  while p**a<(5*X)//2:
   for q in range(3,2*X+1,2):
    if q==p or not prime(q) or analytic(b,p,a,q):continue
    yield p,a,q
   a+=1

def project(S,cuts):
 return {tuple(max(0,x-y) for x,y in zip(t,cuts)) for t in S}

def sign_unique(S,b,p,a,q):
 for cuts in product(range(b),range(a+1),range(2)):
  bx=b-cuts[0];ap=a-cuts[1];qq=1-cuts[2]
  if not (ap or qq):continue
  A=project(S,cuts)
  c=max((i for i,j,k in A if j or k),default=0)
  if c==0 or c>=bx:continue
  low=[(i,j,k) for i,j,k in A if i<=c]
  if all(len({i==c for i,j,k in low if j==u and k==v})<=1 for u,v in product(range(ap+1),range(qq+1))):
   return cuts,c
 return None

def main():
 b=5;totals=collections.Counter();res={}
 for p,a,q in profiles(b):
  T,n,mins=search(b,p,a,q,known=lambda b0,p0,a0,q0:b0<=4 or analytic(b0,p0,a0,q0))
  ALL=expand(b,p,a,q,T,mins);ct=collections.Counter();left=[]
  for S in ALL:
   t=classify(b,p,a,q,S)
   if t:ct['A49']+=1
   elif sign_unique(S,b,p,a,q):ct['sign_unique']+=1
   else:
    x=check(S,b,p,a,q)
    if x:ct['linear']+=1
    else:left.append(sorted(S));ct['surviving']+=1
  if left:res[(p,a,q)]=len(left)
  totals.update(ct);totals.update(profiles=1,nodes=n,minima=len(mins),masks=len(ALL))
  print('PROFILE',p,a,q,T,n,len(mins),len(ALL),dict(ct),flush=True)
 print('TOTAL',dict(totals),'residual profiles',res)
 assert totals=={'profiles':60,'nodes':46093,'minima':1111,'masks':7161,'A49':2684,'sign_unique':369,'linear':2988,'surviving':1120},totals
 assert res=={(3,2,31):28,(3,3,31):1080,(5,2,31):12},res
 print('PARTIAL CERTIFICATE PASS: exactly three unresolved profiles; not a full b=5 proof.')
if __name__=='__main__':main()
