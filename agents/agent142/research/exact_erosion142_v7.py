#!/usr/bin/env python3
"""Exact all-shift real-phase metric certificate using inverse-gap erosion.
No iteration over n or ell is needed. All comparisons are rational.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import ceil,floor,gcd
import argparse,time
from feedback142_v7 import slabs,dedup,clip,maximum,sub,prune,regions,val,prefix_gaps

@lru_cache(maxsize=256)
def cells(low,high):
 out=[];K=ceil(high)+1
 for j in range(max(0,floor(2*(low-1))),ceil(2*high)):
  tl,tr=F(j,2),F(j+1,2);mid=(tl+tr)/2
  for pl,pr,segs in slabs:
   a=dedup([(tl,pl),(tr,pl),(tr,pr),(tl,pr)])
   a=clip(clip(a,(-low,1,1)),(high,-1,-1))
   if not a:continue
   bt=[];jt=[];prev=(0,0)
   for ra,rc,C1,C2 in segs:
    sl=(rc-prev[0],ra-prev[1]);prev=(rc,ra)
    for k in range(1,K+1):
     end=(C1,1) if tr+C1<=k else (k,0)
     length=(end[0]-k+1,end[1])
     if length[0]+length[1]*mid>0:bt.append((k,sl,length,(rc+end[0],end[1],ra)))
     e=C1+mid+k
     for j0 in range(max(1,floor(e)),ceil(e)+1):
      lower=max([(C1,1),(j0-1,0),(C1+k-1,1)],key=lambda p:p[0]+p[1]*mid)
      upper=min([(C2,2),(j0,0),(C1+k,1)],key=lambda p:p[0]+p[1]*mid)
      length=tuple(x-y for x,y in zip(upper,lower))
      if length[0]+length[1]*mid>0:jt.append((j0,k,C1,sl,length,(rc+upper[0],upper[1],ra)))
   out.append((a,bt,jt))
 return tuple(out)

class Geometry:
 def __init__(self,q,m,v,K):
  self.q=q;self.m=m;self.v=v;self.K=K;self.mask=(1<<m)-1
  self.e=F(1,q);self.R=F(2,3)-self.e*self.e/6;self.cache={}
  pts=prefix_gaps(F(v,m),2*K+2);self.base=[0];self.extra=[0];self.B=[0];self.H=[0]
  b=x=0;iv=(1<<(q+1))-1
  for j in range(1,2*K+3):
   r=(j-1)*v%m;b|=1<<r;x|=self.rotate(iv,r);self.base.append(b);self.extra.append(x)
   gs=[int(g*m) for g in pts[j]]
   self.B.append(sum(self.tri(g-1) for g in gs));self.H.append(max(gs))
 def rotate(self,x,r):
  return ((x<<r)|(x>>(self.m-r)))&self.mask
 def tri(self,L):
  c=min(L,self.q);return c*L-c*(c-1)//2
 def tail(self,j0,j1,r):
  if j0>=self.m or self.extra[j1]==self.mask:return 0,0
  key=(j0,j1,r)
  if key in self.cache:return self.cache[key]
  A=self.base[j0]|self.rotate(self.extra[j1],r)
  if A==self.mask:self.cache[key]=(0,0);return 0,0
  i=(A&-A).bit_length()-1
  C=self.mask^self.rotate(A,(-i)%self.m);s=M=0
  while C:
   i=(C&-C).bit_length()-1;C>>=i
   L=(C^(C+1)).bit_length()-1
   C>>=L;M=max(M,L);s+=L*(L+1)//2
  assert M<=self.q
  self.cache[key]=(s,M);return s,M
 def add(self,P,w,sl,l):
  P[0]+=2*w*sl[0]*l[0];P[1]+=2*w*sl[0]*l[1]
  P[2]+=2*w*sl[1]*l[0];P[3]+=2*w*sl[1]*l[1]
 def prepare(self,cell):
  poly,bt,jt=cell;q,m=self.q,self.m
  P=[q*m,m*(q-1),m*(q-1),0];fs=[(q,q-1,q-1)]
  for j,sl,l,end in bt:
   self.add(P,self.B[j],sl,l)
   if self.H[j]>=2:
    n=min(q-1,self.H[j]-2);fs.append((q*end[0],q*end[1]+n,q*end[2]+n))
  active=[(j0,j1,C1,sl,l,end) for j0,j1,C1,sl,l,end in jt if j0<m and self.extra[j1]!=self.mask]
  return poly,P,tuple(set(fs)),active
 def scaled_polynomial(self,prep,z):
  poly,base,basefs,jt=prep;P=list(base);fs=list(basefs);q=self.q
  for j0,j1,C1,sl,l,end in jt:
   J,M=self.tail(j0,j1,(self.v*(z+C1))%self.m)
   if not M:continue
   self.add(P,J,sl,l);n=M-1;fs.append((q*end[0],q*end[1]+n,q*end[2]+n))
  return tuple(P),list(set(fs))
 def polynomial(self,cell,z):
  P,fs=self.scaled_polynomial(self.prepare(cell),z)
  return tuple(F(x,2*self.q*self.m) for x in P),[tuple(F(x,self.q) for x in f) for f in fs]
 def verify(self,prep,z):
  poly=prep[0];P,fs=self.scaled_polynomial(prep,z);mid=tuple(sum(x[i] for x in poly)/len(poly) for i in range(2));q,m=self.q,self.m
  P=tuple(3*q*q*x for x in P);R=m*(4*q*q-1)
  f=max(fs,key=lambda f:val(f,mid))
  if maximum(sub(P,f,R),poly)<=0:return True
  fs=prune(fs,poly)
  return all(maximum(sub(P,f,R),b)<=0 for f,b in regions(fs,poly))

def run(q,m,k,low,high):
 assert q+2<=m<=2*q+1 and 1<=k<=m//2 and gcd(k,m)==1 and 0<low<=high
 cs=cells(low,high);G=Geometry(q,m,k,ceil(high)+1);count=0
 for cell in cs:
  prep=G.prepare(cell)
  for z in range(m if prep[3] else 1):
   if not G.verify(prep,z):
    print('UNRESOLVED exact geometry',q,m,k,low,high,'shift',z,'polygon',cell[0]);return False
  count+=m
 print('PASS exact all-shift geometry',q,m,k,'cost',low,high,'polygons',count,flush=True)
 return True
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('q',type=int);p.add_argument('m',type=int);p.add_argument('k',type=int);p.add_argument('--low',default='1');p.add_argument('--H',required=True);a=p.parse_args();assert run(a.q,a.m,a.k,F(a.low),F(a.H))
