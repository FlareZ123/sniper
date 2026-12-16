#!/usr/bin/env python3
import itertools,math,sys,json,time, functools, argparse, subprocess
import sympy as sp
from sympy.polys.matrices import DomainMatrix
from sympy.polys.domains import ZZ
from sympy.matrices.normalforms import hermite_normal_form
from fractions import Fraction as F
sys.set_int_max_str_digits(0)

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  if x:
   for j,y in enumerate(b):
    if y:c[i+j]+=x*y
 return c
@functools.lru_cache(None)
def power(a,k):
 b=[1]
 for _ in range(k):b=mul(b,a)
 return tuple(b)
def rem(a,b):
 a=list(a);d=len(b)-1;assert b[-1]==1
 for i in range(len(a)-1,d-1,-1):
  c=a[i]
  if c:
   for j,v in enumerate(b[:-1]):a[i-d+j]-=c*v
 return (a[:d]+[0]*d)[:d]
@functools.lru_cache(None)
def polyrem(L,p,n,d):
 M=power((1,)*L,p)
 return tuple(rem([0]*n+[(-1)**(d-i)*math.comb(d,i) for i in range(d+1)],M))
@functools.lru_cache(None)
def kexp(D,h):
 ans=[{(0,0):1}]
 for j in range(D):
  row={}
  def add(e,l,c):
   if e<h:row[e,l]=row.get((e,l),0)+c
  for (e,l),c in ans[-1].items():
   if l==0:add(e,1,c)
   else:add(e,1,c);add(e,0,12*c);add(e+1,0,c)
  ans.append(row)
 return ans

def matrix(plan,b):
 h,m,u,v,w=plan;D=int(w//b);mons=[(i,j) for j in range(D+1) for i in range(int(w-b*j)+1)]
 ke=kexp(D,h);cols=[]
 for i,j in mons:
  col=[]
  for r in range(h):
   for l in range(2):
    c=ke[j].get((r,l),0)
    col.extend(c*math.comb(i,e) if e<=i else 0 for e in range(h-r))
  for e in range(m):
   p=m-e
   if j<e:col.extend([0]*(p*12))
   else:
    c=(-1)**(j-e)*math.comb(j,e)
    col.extend(c*z for z in polyrem(13,p,i+D-j,D-j))
  for e in range(u):
   p=u-e
   col.extend(polyrem(12,p,i,0) if j==e else [0]*(p*11))
  for e in range(v):
   p=v-e
   if j<e:col.extend([0]*(p*11))
   else:col.extend(math.comb(j,e)*z for z in polyrem(12,p,i+D-j,0))
  cols.append(col)
 return mons,list(map(list,zip(*cols)))

def egcd(a,b):
 s,t,x,y=1,0,0,1
 while b:
  q,a,b=a//b,b,a%b;s,x=x,s-q*x;t,y=y,t-q*y
 return a,s,t

def kernel(M,n):
 dm=DomainMatrix.from_list(M,ZZ)
 rr,den,pivs=dm.rref_den(method='FF');den=int(den);rows=rr.to_list();rows=[[int(v) for v in r] for r in rows]
 free=[j for j in range(n) if j not in pivs];d=len(free)
 if d<2:return None
 V=[[-rows[i][j] for j in free] for i in range(len(pivs))]
 L=[[int(i==j) for j in range(d)] for i in range(d)]
 for w in V:
  g=math.gcd(den,*w);mod=abs(den//g);w=[x//g for x in w]
  if mod==1:continue
  val=[sum(x*y for x,y in zip(z,w))%mod for z in L]
  if not any(val):continue
  k=next(i for i,z in enumerate(val) if z);L[0],L[k]=L[k],L[0];val[0],val[k]=val[k],val[0]
  for j in range(1,d):
   b=val[j]
   if not b:continue
   a=val[0];g,s,t=egcd(a,b);x,y=L[0],L[j]
   L[0]=[s*xx+t*yy for xx,yy in zip(x,y)];L[j]=[-(b//g)*xx+(a//g)*yy for xx,yy in zip(x,y)];val[0],val[j]=g,0
  mult=mod//math.gcd(mod,val[0]);L[0]=[x*mult for x in L[0]]
  L=[list(map(int,r)) for r in hermite_normal_form(sp.Matrix(L).T).T.tolist()]
 full=[]
 for l in L:
  z=[0]*n
  for j,x in zip(free,l):z[j]=x
  for j,w in zip(pivs,V):
   a,b=divmod(sum(x*y for x,y in zip(l,w)),den);assert not b;z[j]=a
  full.append(z)
 assert all(all(sum(a*b for a,b in zip(row,z))==0 for row in M) for z in full)
 return full

def reduce_at(B,mons,b,scale):
 factors=[2**int(scale*(i+b*j)) for i,j in mons]
 M=[[x*f for x,f in zip(row,factors)] for row in B]
 raw=f"{len(M)} {len(factors)}\n"+"\n".join(" ".join(map(str,row)) for row in M)+"\n"
 r=[list(map(int,l.split())) for l in subprocess.check_output(["./rectlll"],input=raw.encode(),timeout=120).decode().splitlines()];out=[]
 for row in r:
  zz=[]
  for x,f in zip(row,factors):
   a,b=divmod(int(x),f);assert not b;zz.append(a)
  g=math.gcd(*zz);zz=[x//g for x in zz];out.append(zz)
 return out

