#!/usr/bin/env python3
"""Necessary exact profile LP for a maximum-clique core with small exterior components.
Certificate rows are integer. SciPy only proposes rays; Python integer check decides.
"""
from collections import defaultdict
from itertools import permutations,combinations
from functools import lru_cache
from math import comb,ceil
import json,sys,time

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def shift(a):return (-a[3],a[0],a[1]-3*a[3],a[2])
def add(a,b):return tuple(x+y for x,y in zip(a,b))
@lru_cache(None)
def power(n):
 return (1,0,0,0) if n==0 else add(power(n-1),shift(power(n-1)))
@lru_cache(None)
def term(j,k):return power(k) if j==0 else shift(term(j-1,k))
def lin(*parts):
 d=defaultdict(int)
 for f,x in parts:
  if f:
   for k,v in x.items():d[k]+=f*v
 return {k:v for k,v in d.items() if v}

@lru_cache(None)
def shapes(s,cliques_only=False):
 pairs=list(combinations(range(s),2));index={e:i for i,e in enumerate(pairs)}
 if cliques_only:codes=[(1<<len(pairs))-1]
 else:
  maps=[]
  for p in permutations(range(s)):maps.append([index[tuple(sorted((p[a],p[b])))] for a,b in pairs])
  seen=set();codes=[]
  for e in range(1<<len(pairs)):
   if e in seen:continue
   edges=[i for i in range(len(pairs)) if e>>i&1]
   seen.update(sum(1<<pm[i] for i in edges) for pm in maps)
   A=[0]*s
   for i in edges:a,b=pairs[i];A[a]|=1<<b;A[b]|=1<<a
   q=1;old=0
   while old!=q:
    old=q
    for a in range(s):
     if q>>a&1:q|=A[a]
   if q==(1<<s)-1:codes.append(e)
 out=[]
 for e in codes:
  A=[0]*s
  for i,(a,b) in enumerate(pairs):
   if e>>i&1:A[a]|=1<<b;A[b]|=1<<a
  cl=[True]*(1<<s)
  for S in range(1,1<<s):
   b=S&-S;v=b.bit_length()-1;T=S^b;cl[S]=cl[T] and not (T&~A[v])
  allc=[S for S in range(1,1<<s) if cl[S]];q=max((S.bit_count() for S in allc),default=0)
  V=[]
  for S in range(1<<s):
   c=tuple(sum(T.bit_count()==j and T&S==T for T in allc) for j in range(1,q+1));V.append(c)
  counts=V[-1];ext=[0,0]+[max((sum(T.bit_count()==j and T&S==S for T in allc) for S in allc if S.bit_count()==j-1),default=0) for j in range(2,q+1)]
  lo={(j,h):min(v[j-1] for v in V if v[0]==h) for j in range(2,q+1) for h in range(s+1)}
  out.append((e,q,counts,tuple(sorted(set(V))),ext,lo))
 return out

def lower_lines(lo,s,j):
 # Integer lines a*x+b <= all points (x,lo[j,x]), including horizontal min.
 lines={(0,min(lo[j,h] for h in range(s+1)),1)}
 from math import gcd
 for i in range(s+1):
  for k in range(i+1,s+1):
   a=lo[j,k]-lo[j,i];d=k-i;b=d*lo[j,i]-a*i
   if all(a*h+b<=d*lo[j,h] for h in range(s+1)):
    g=gcd(gcd(abs(a),abs(b)),d);lines.add((a//g,b//g,d//g))
 return sorted(lines)

class System:
 def __init__(self,r,m,smax,cliques_only=False,integer_counts=False,filter_shape=None):
  self.r=r;self.m=m;self.smax=min(m,smax);self.var=[];self.ub=[];self.idx={};self.rows=[];self.rhs=[];self.names=[];self.types=[];self.Tf={};self.Tr={}
  for s in range(1,self.smax+1):
   for e,q,c,V,ext,lo in shapes(s,cliques_only):
    if q>r or (filter_shape is not None and not filter_shape(s,e,q)):continue
    typ=(s,e);self.types.append((typ,q,c,V,ext,lo));Lmax=m//s if integer_counts else ceil(m/s)
    self.new(('L',typ),Lmax)
    for j in range(1,q+1):
     for k in range(r-j+1):self.new(('X',typ,j,k),Lmax*c[j-1])
    for a in range(1,r+1):
     for i,v in enumerate(V):
      om=max((j+1 for j,x in enumerate(v) if x),default=0)
      if om<=r-a:self.new(('Y',typ,a,i),Lmax*C(r,a))
  for typ,q,c,V,ext,lo in self.types:
   s,e=typ;L={self.idx['L',typ]:1};
   if integer_counts:self.le(L,m//s,('integer-count-cap',typ))
   for j in range(1,q+1):self.eq(lin((1,self.T(typ,q,V,0,j,0)),(-c[j-1],L)),0,('count',typ,j))
   for a in range(1,r+1):
    yy={i:self.idx['Y',typ,a,i] for i in range(len(V)) if ('Y',typ,a,i) in self.idx}
    self.eq(lin((1,{idx:1 for idx in yy.values()}),(-C(r,a),L)),0,('local-count',typ,a))
    for j in range(1,min(q,r-a)+1):
     f={self.idx['X',typ,j,k]:C(k,a) for k in range(a,r-j+1)}
     self.eq(lin((1,f),(-1,{idx:V[i][j-1] for i,idx in yy.items() if V[i][j-1]})),0,('moment',typ,a,j))
   # Forward clique thresholds.
   for j in range(2,q+1):
    ej=ext[j];lines=lower_lines(lo,s,j)
    for k in range(1,r-j+1):
     T=self.T(typ,q,V,0,j,k);prev=self.T(typ,q,V,0,j-1,k)
     self.le(lin((j,T),(-ej,prev)),0,('shadow',typ,j,k))
     d=(k+(j-1)*r+j-1)//j
     if d<=r:
      T1=self.T(typ,q,V,0,1,d)
      for aa,b,den in lines:self.le(lin((aa,T1),(b,L),(-den,T)),0,('overlap',typ,j,k,aa,b,den))
     d=(r+(j-1)*(k-1)+j)//j
     if d<=r:self.le(lin((ej,self.T(typ,q,V,0,j-1,d)),(-1,T),(c[j-1]-ej*c[j-2],L)),0,('pred',typ,j,k))
   # Reverse threshold inequalities on common exterior vertex count, no clique assumption.
   for a in range(2,r+1):
    for l in range(1,s+1):
     T=self.T(typ,q,V,1,a,l);prev=self.T(typ,q,V,1,a-1,l)
     if not T:continue
     self.le(lin((a,T),(-(r-a+1),prev)),0,('reverse-shadow',typ,a,l))
     d=(l+(a-1)*s+a-1)//a
     if d<=s:
      T1=self.T(typ,q,V,1,1,d)
      for h in range(a-1,r+1):
       aa=C(h,a-1);b=C(h,a)-aa*h;self.le(lin((aa,T1),(b,L),(-1,T)),0,('reverse-overlap',typ,a,l,h))
     d=(s+(a-1)*(l-1)+a)//a
     if d<=s:self.le(lin((r-a+1,self.T(typ,q,V,1,a-1,d)),(-1,T),(-(a-1)*C(r,a),L)),0,('reverse-pred',typ,a,l))
  self.le({self.idx['L',typ]:typ[0] for typ,*_ in self.types},m,('budget',))
  for i in range(4):
   d={}
   for typ,q,*_ in self.types:
    for j in range(1,q+1):
     for k in range(r-j+1):
      v=term(j,k)[i]
      if v:d[self.idx['X',typ,j,k]]=v
   self.eq(d,-power(r)[i],('root',i))
 def new(self,key,U):self.idx[key]=len(self.var);self.var.append(key);self.ub.append(U)
 def le(self,d,b,name):
  if not d:
   assert b>=0
   return
  self.rows.append(d);self.rhs.append(b);self.names.append(name)
 def eq(self,d,b,name):self.le(d,b,name+('+',));self.le(lin((-1,d)),-b,name+('-',))
 def T(self,typ,q,V,ori,j,k):
  cache=self.Tf if ori==0 else self.Tr;key=(typ,j,k)
  if key in cache:return cache[key]
  if ori==0:d={self.idx['X',typ,j,h]:1 for h in range(k,self.r-j+1)}
  else:d={self.idx['Y',typ,j,i]:1 for i,v in enumerate(V) if v[0]>=k and ('Y',typ,j,i) in self.idx}
  cache[key]=d;return d
 def check(self,w):
  assert all(isinstance(a,int) and a>=0 for a in w) and len(w)==len(self.rows)
  col=[0]*len(self.var);b=0
  for a,row,rhs in zip(w,self.rows,self.rhs):
   if a:
    b+=a*rhs
    for j,x in row.items():col[j]+=a*x
  lower=sum(min(0,c)*U for c,U in zip(col,self.ub))
  return lower-b,b,lower

if __name__=='__main__':
 import base64,zlib
 from pathlib import Path
 raw=zlib.decompress(base64.b64decode(Path(sys.argv[1]).read_text()));pos=0
 def get():
  global pos
  a=0;k=0
  while True:
   x=raw[pos];pos+=1;a|=(x&127)<<k;k+=7
   if x<128:return a
 assert [len(shapes(s)) for s in range(1,6)]==[1,1,2,6,21]
 total=0
 for r in range(4,26):
  S=System(r,26-r,5);w=[0]*len(S.rows);n=get();i=0
  for _ in range(n):
   i+=get();assert 0<=i<len(w) and not w[i];w[i]=get();assert w[i]>0
  gap,b,lo=S.check(w);assert gap>0,(r,gap,b,lo)
  total+=n;print('PASS',r,len(S.types),len(S.var),len(S.rows),n,gap,flush=True)
 assert pos==len(raw);print('ALL 22 PASS',total)
