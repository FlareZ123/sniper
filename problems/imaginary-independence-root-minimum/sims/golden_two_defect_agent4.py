#!/usr/bin/env python3
"""Exact proof replay for two independent exceptional vertices (stdlib only)."""
import base64,json,math,zlib
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
NORMALS=((-2,-1),(-1,-1),(-1,-2),(0,-1),(1,-2),(1,-1),(2,-1),(1,0),(2,1),(1,1),(1,2),(0,1),(-1,2),(-1,1),(-2,1),(-1,0))
CONSTANTS=(1493,85,1637,1985,8730,7422,14960,8134,19240,11706,16950,5912,10215,5329,6805,1789)
SCALE=10**24
ONE=(SCALE,SCALE)
bl=F(618033988749894848,10**18);bh=bl+F(1,10**18)
assert bl*bl+bl<1<bh*bh+bh
def floorq(a): return a.numerator//a.denominator
def ceilq(a): return -floorq(-a)
def rat(a):
 a=F(a)*SCALE
 return floorq(a),ceilq(a)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def mul(a,b):
 vals=[a[i]*b[j] for i in (0,1) for j in (0,1)]
 return min(vals)//SCALE,-((-max(vals))//SCALE)
def scale(a,k):return (a[0]*k,a[1]*k) if k>=0 else (a[1]*k,a[0]*k)
def div(a,k):
 assert k>0
 return a[0]//k,-((-a[1])//k)
BETA=(rat(bl)[0],rat(bh)[1]);BETA2=mul(BETA,BETA)
@lru_cache(maxsize=200000)
def exp_point(x):
 assert abs(x)<=16
 z=rat(x/16);r=term=ONE
 assert 3*SCALE<math.factorial(29)
 for i in range(1,29):
  term=div(mul(term,z),i);r=add(r,term)
 r=add(r,(-1,1))
 for _ in range(4):r=mul(r,r)
 return r
@lru_cache(maxsize=200000)
def sincos_point(x):
 assert abs(x)<=16
 z=rat(x/16);zz=neg(mul(z,z));s=ts=z;c=tc=ONE
 assert SCALE<math.factorial(29)
 for i in range(1,15):
  ts=div(mul(ts,zz),(2*i)*(2*i+1));s=add(s,ts)
  tc=div(mul(tc,zz),(2*i-1)*(2*i));c=add(c,tc)
 s=add(s,(-1,1));c=add(c,(-1,1))
 for _ in range(4):
  s,c=scale(mul(s,c),2),add(mul(c,c),neg(mul(s,s)))
 return s,c
def trig(a,b,l,h):
 assert l<=h
 s,c=sincos_point((l+h)/2);r=add(scale(s,a),scale(c,b))
 err=ceilq(F(abs(a)+abs(b))*(h-l)*SCALE/2)
 return r[0]-err,r[1]+err
def exp_range(l,h):
 assert l<=h
 return exp_point(l)[0],exp_point(h)[1]
def minimum_linear(a,b,box):
 l,h,p,q=box
 return a*(l if a>=0 else h)+b*(p if b>=0 else q)
def split(box):
 x0,x1,y0,y1=box
 if x1-x0>=y1-y0:
  m=(x0+x1)/2;return (x0,m,y0,y1),(m,x1,y0,y1)
 m=(y0+y1)/2;return (x0,x1,y0,m),(x0,x1,m,y1)
def facets(k):return [(a,b,F(c*k,10000)) for (a,b),c in zip(NORMALS,CONSTANTS)]
def root_box(n):return (F(-1789*n,10000),F(8134*n,10000),F(-1985*n,10000),F(5912*n,10000))
class Problem:
 def __init__(self,a,b,c):
  assert 0<=c<=min(a,b) and a+b-c<=19
  self.a=a;self.b=b;self.c=c;self.n=a+b-c
  self.root=root_box(self.n)
  self.fac=facets(self.n)
  self.A=facets(a);self.B=facets(b);self.dA=facets(a-c);self.dB=facets(b-c)
 def outside(self,box):return any(minimum_linear(a,b,box)>c for a,b,c in self.fac)
 def relaxed(self,box):
  return self.A+[(-a,-b,c-minimum_linear(a,b,box)) for a,b,c in self.dB],self.B+[(-a,-b,c-minimum_linear(a,b,box)) for a,b,c in self.dA]
 def support(self,box,r,maxdepth=15):
  da,db,t=r;assert da or db
  x0,x1,y0,y1=box
  base=add((da*SCALE,da*SCALE),neg(mul(mul(BETA2,exp_range(-x1,-x0)),trig(-db,da,y0,y1))))[0]
  T=t*(SCALE//10**6)
  def bound(fac,threshold):
   lo=max(c/b for a0,b,c in fac if a0==0 and b<0)
   hi=min(c/b for a0,b,c in fac if a0==0 and b>0)
   if lo>hi:return 1
   lower=[(F(c,a0),F(-b,a0)) for a0,b,c in fac if a0<0]
   upper=[(F(c,a0),F(-b,a0)) for a0,b,c in fac if a0>0]
   def rec(l,h,k):
    xl=max(c+s*(l if s>=0 else h) for c,s in lower)
    xh=min(c+s*(h if s>=0 else l) for c,s in upper)
    if xl>xh:return 1
    g=mul(mul(BETA,exp_range(-xh,-xl)),trig(da,db,l,h))[0]
    if g>threshold:return 1
    if k==0 or l==h:return 0
    mid=(l+h)/2
    a1=rec(l,mid,k-1)
    if not a1:return 0
    a2=rec(mid,h,k-1)
    return a1+a2 if a2 else 0
   return rec(lo,hi,maxdepth)
  fa,fb=self.relaxed(box)
  na=bound(fa,T)
  if not na:return 0
  nb=bound(fb,-base-T)
  return na+nb if nb else 0
 def verify(self,records):
  it=iter(records);stats=[0,0,0,0]
  def rec(box,depth):
   stats[3]=max(stats[3],depth);r=next(it)
   if r==0:assert self.outside(box);stats[0]+=1;return
   if r==1:
    for p in split(box):rec(p,depth+1)
    return
   assert isinstance(r,list) and len(r)==3 and all(type(x) is int for x in r)
   n=self.support(box,r,15);assert n,(box,r);stats[1]+=1;stats[2]+=n
  rec(self.root,0);assert next(it,None) is None
  print('EXACT PASS',(self.a,self.b,self.c),stats,'records',len(records),flush=True)
if __name__=="__main__":
 p=Path(__file__).with_name("golden_two_defect_cert_agent4.b64")
 data=json.loads(zlib.decompress(base64.b64decode(p.read_text())))
 assert [d["params"] for d in data]==[[7,7,0],[8,6,0],[8,7,1],[8,8,3],[9,7,3]]
 for d in data:Problem(*d["params"]).verify(d["tree"])
