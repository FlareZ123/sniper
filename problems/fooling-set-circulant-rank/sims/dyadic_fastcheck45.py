"""Precompute inherited exact linear tests as bit guards and integer rows.

All equations are those of dyadic_residual62.check.  This changes only
representation, not the mathematical relaxation.  Additional subgroup
applications of signed_arch use its allowed-support hypotheses.
"""
from itertools import product
from math import gcd,lcm,prod
from functools import reduce
from fractions import Fraction as F
from dyadic_residual62 import ram
from dyadic_cover_next49 import phi,classify,missing_middle
from dyadic_exact6_agent49 import half_shift,parity_correlation,twist
from dyadic7_adjacent45 import signed_arch

class IntLinear:
 def __init__(self,n):self.n=n;self.rows={};self.bad=False
 def add(self,r,b=0):
  if self.bad:return
  r=list(r)+[b]
  # Insertion order: each new pivot row vanishes at all earlier pivots.
  for i,t in self.rows.items():
   v=r[i]
   if not v:continue
   u=t[i];g=gcd(u,v);u//=g;v//=g
   r=[u*x-v*y for x,y in zip(r,t)]
   g=reduce(gcd,r)
   if g>1:r=[x//g for x in r]
  for i in range(self.n):
   if r[i]:
    g=reduce(gcd,r)
    if r[i]<0:g=-g
    self.rows[i]=[x//g for x in r];return
  if r[-1]:self.bad=True

class FastCheck:
 def __init__(self,b,p,a,q):
  self.b,self.p,self.a,self.q=b,p,a,q
  self.ps=(2,p,q);self.ex=(b,a,1)
  self.B=list(product(*(range(e+1) for e in self.ex)));self.N=len(self.B)
  self.idx={t:i for i,t in enumerate(self.B)};self.bits=[1<<i for i in range(self.N)]
  self.full=(1<<self.N)-1
  self.odd0=sum(self.bits[i] for i,t in enumerate(self.B) if t[0]==0)
  self.odd1=sum(self.bits[i] for i,t in enumerate(self.B) if t[0]==1)
  self.shift=(a+1)*2
  self.norm=[self.introw([1]*self.N,1),self.introw([1-2*(t[0]==b) for t in self.B],0)]
  self.ad=[];self.sign=[];self.offset=[];self.common=[]
  for cuts in product(*(range(e+1) for e in self.ex)):
   rem=tuple(e-c for e,c in zip(self.ex,cuts));active=[i for i,e in enumerate(rem) if e]
   if len(active)<2 and not rem[0]>1:continue
   P=list(product(*(range(e+1) for e in rem)))
   masks={t:0 for t in P}
   for bit,t in zip(self.bits,self.B):masks[tuple(max(0,i-c) for i,c in zip(t,cuts))]|=bit
   def mask(pred):return sum(m for t,m in masks.items() if pred(t))
   if len(active)>=2:
    sizes=[p**e for p,e in zip(self.ps,rem)]
    for k in active:
     mix=mask(lambda t:t[k] and any(t[j] for j in active if j!=k))
     A=[k];C=[j for j in active if j!=k]
     if 0 in C:A,C=C,A
     na=prod(sizes[i] for i in A);nb=prod(sizes[i] for i in C)
     ca=[];cb=[];rows=[]
     for t in P:
      if not any(t):continue
      w=prod(phi(p,i) for p,i in zip(self.ps,t));m=masks[t]
      if any(t[i] for i in A):
       if any(t[i] for i in C):continue
       if 0 in A:rows.append(self.maskrow(m,F(w,na)))
       else:ca.append((m,w))
      else:
       if 0 in A:rows.append(self.maskrow(m,F(w,2*nb)))
       else:cb.append((m,w))
     if 0 not in A:
      for G in (ca,cb):
       if not G:continue
       rr,ww=G[0]
       for rr1,w in G[1:]:rows.append(self.multimask([(rr,w),(rr1,-ww)],0))
      if ca and cb:
       ra,wa=ca[0];rb,wb=cb[0];rows.append(self.multimask([(ra,F(na,wa)),(rb,F(nb,wb))],F(3,2)))
     self.ad.append((mix,rows))
   if rem[0]>1 and (rem[1] or rem[2]):
    for c in range(1,rem[0]):
     high=mask(lambda t:t[0]>c and (t[1] or t[2]));top=mask(lambda t:t[0]==c and (t[1] or t[2]))
     pairs=[]
     for u,v in product(range(rem[1]+1),range(rem[2]+1)):
      pairs.append((mask(lambda t:t[0]==c and t[1:]==(u,v)),mask(lambda t:t[0]<c and t[1:]==(u,v))))
     row=self.evalrow((2**(cuts[0]+c-1),0,0))
     self.sign.append((high,top,pairs,row))
     for k in (1,2):
      if not rem[k]:continue
      kt=mask(lambda t:t[0]==c and t[k]);kpairs=[z for (u,v),z in zip(product(range(rem[1]+1),range(rem[2]+1)),pairs) if (u,v)[k-1]]
      self.offset.append((high,kt,kpairs,row))
   if len(active)==3:
    for k in active:
     for i in active:
      if i==k:continue
      j=next(j for j in active if j not in (i,k))
      mi=[mask(lambda t:t[k] and t[i]==v) for v in range(rem[i]+1)]
      mj=[mask(lambda t:t[k] and t[j]==v) for v in range(rem[j]+1)]
      mat={}
      for ell in range(1,rem[i]+1):
       for cj in range(1,rem[j]+1):
        base=mask(lambda t:t[k]==0 and t[i]==ell and t[j]<=cj)
        opts=[]
        for v in range(cj):
         good=mask(lambda t:t[k]==0 and t[i]==ell and t[j]<=cj and t[j]<=v)
         opts.append((good,base&~good,self.evalrow(tuple(self.ps[j]**(cuts[j]+v) if d==j else 0 for d in range(3)),k,cuts[k])))
         if self.ps[j]==2:
          good=mask(lambda t:t[k]==0 and t[i]==ell and t[j]<=cj and t[j]==v+1)
          opts.append((good,base&~good,opts[-1][2]))
        mat[ell,cj]=opts
      self.common.append((mi,mj,mat,rem[i]))
 def introw(self,vals,b=0):
  vals=list(vals)+[b];d=lcm(*(x.denominator for x in vals));return tuple(int(x*d) for x in vals)
 def maskrow(self,m,b):return self.introw([(m>>i)&1 for i in range(self.N)],b)
 def multimask(self,terms,b):return self.introw([sum(c for m,c in terms if m>>i&1) for i in range(self.N)],b)
 def evalrow(self,xs,k=-1,cut=-1):return self.introw([prod(ram(p,i,x) for p,i,x in zip(self.ps,t,xs)) if k<0 or t[k]>cut else 0 for t in self.B])
 def tobits(self,S):return sum(self.bits[self.idx[t]] for t in S)
 def tuple(self,m):return tuple(t for i,t in enumerate(self.B) if m>>i&1)
 def twist(self,m):return (m&~(self.odd0|self.odd1))|((m&self.odd0)<<self.shift)|((m&self.odd1)>>self.shift)
 def fastsign(self,m):
  for hi,top,pairs,row in self.sign:
   if m&hi or not m&top:continue
   if not any(m&u and m&v for u,v in pairs):return 'sign_unique'
   signs=set()
   for u,v in pairs[1:]:
    a,b=bool(m&u),bool(m&v)
    if a==b:break
    signs.add(a)
   else:
    if len(signs)==2:return 'rigidity'
  return None
 def check(self,m):
  inds=[i for i in range(self.N) if m>>i&1];L=IntLinear(len(inds))
  def add(row):
   L.add([row[i] for i in inds],row[-1]);return L.bad
  for row in self.norm:
   if add(row):return True
  for mix,rows in self.ad:
   if not m&mix:
    for row in rows:
     if add(row):return True
  for hi,top,pairs,row in self.sign:
   if m&hi or not m&top:continue
   if not any(m&u and m&v for u,v in pairs[1:]) and add(row):return True
  for hi,top,pairs,row in self.offset:
   if m&hi or not m&top:continue
   if not any(m&u and m&v for u,v in pairs) and add(row):return True
  for mi,mj,mat,ri in self.common:
   ci=next((i for i in range(len(mi)-1,-1,-1) if m&mi[i]),-1)
   if ci<0 or ci>=ri:continue
   cj=next((i for i in range(len(mj)-1,-1,-1) if m&mj[i]),-1)
   if cj<=0:continue
   for ell in range(ci+1,ri+1):
    for good,bad,row in mat[ell,cj]:
     if m&good and not m&bad and add(row):return True
  return False
 def structural(self,m):
  b,p,a,q=self.b,self.p,self.a,self.q
  S=frozenset(self.tuple(m));U=twist(S)
  for T in (S,U):
   if classify(b,p,a,q,T):return 'A49'
   if missing_middle(T,b):return 'missing_middle'
   if half_shift(T,b,p,a):return 'half_shift'
  if parity_correlation(S,b,p,a):return 'parity_correlation'
  for bx in range(b-2):
   for cy in range(a-1):
    T=frozenset((max(0,i-bx),max(0,j-cy),k) for i,j,k in S)
    x=signed_arch(T,b-bx,p,a-cy,q)
    if x:return x if not (bx or cy) else 'projected_'+x
  return self.fastsign(m) or self.fastsign(self.twist(m))
 def exclude(self,m):
  x=self.structural(m)
  if x:return x
  if self.check(m) or self.check(self.twist(m)):return 'linear'
  return 'surviving'

def expand_bits(b,p,a,q,T,minima,fc):
 w=[phi(2,i)*phi(p,j)*phi(q,k) for i,j,k in fc.B];full=set()
 for cost,S in minima:
  m=fc.tobits(S);R=[(bit,ww) for bit,ww in zip(fc.bits,w) if not m&bit and ww<T-cost]
  R.sort(key=lambda x:x[1])
  def dfs(i,c,s):
   full.add(s)
   for j in range(i,len(R)):
    bit,ww=R[j]
    if c+ww>=T:break
    dfs(j+1,c+ww,s|bit)
  dfs(0,cost,m)
 return full
