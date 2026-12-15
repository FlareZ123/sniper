#!/usr/bin/env python3
"""Recover arbitrary spider arm lengths from record PGF and trunk length.
All computations are exact; tests use independent maximum-label peeling.
"""
from collections import Counter
from fractions import Fraction as F
from math import factorial, prod
from functools import lru_cache
from check import parts
from factors import counts, mul

def add(a,b):
 c=[F(0)]*max(len(a),len(b))
 for i,v in enumerate(a):c[i]+=v
 for i,v in enumerate(b):c[i]+=v
 return c

def scale(a,q):return [v*q for v in a]

def rising(k,j):return prod(range(k,k+j))
def falling(k,j):return prod(range(k-j+1,k+1))

@lru_cache(None)
def path_lead(s):
 a=[1]
 for i in range(s):a=mul(a,[1,i])
 return a

@lru_cache(None)
def logB(s,m):
 # [v^i] B_s(v,x), as polynomials in x.
 B=[]; L=[[F(0)]]
 for i in range(m+1):
  b=[]
  for j in range(min(i,s)+1):
   a=path_lead(s-j)
   b.append((falling(s,j)**2//factorial(j))*(a[i-j] if i-j<len(a) else 0))
  B.append(b)
  if i:
   a=[F(v) for v in b]
   for j in range(1,i):a=add(a,scale(mul(L[j],B[i-j]),-F(j,i)))
   L.append(a)
 return tuple(L[m])

@lru_cache(None)
def log_coeffs(m):
 # Interpolate [v^m] log B_s(v,x) in s by exact forward differences.
 # Degree <=m+1; leading coefficients have alternating common sign.
 vals=[list(logB(s,m)) for s in range(m+2)]
 basis=[F(1)];out=[[F(0)] for _ in range(m+2)]
 for j in range(m+2):
  for i,q in enumerate(basis):out[i]=add(out[i],scale(vals[0],q))
  vals=[add(vals[i+1],scale(vals[i],-1)) for i in range(len(vals)-1)]
  basis=scale(mul(basis,[-j,1]),F(1,j+1))
 lead=F((-1)**(m-1),m*(m+1))
 assert out[-1][0]==lead and all(v*lead>=0 for v in out[-1]) and not any(out[0])
 # Additional point beyond interpolation sample, including the small-s range.
 assert add(logB(m+3,m),scale(eval_s(out,m+3),-1))==[0]*max(len(logB(m+3,m)),len(eval_s(out,m+3)))
 return out

def eval_s(a,s):
 r=[F(0)]
 for p in reversed(a):r=add(scale(r,s),p)
 return r

def decode(pgf,k):
 n=len(pgf)-1;N=n-k
 assert N>=1 and k>=1 and pgf[-1]>0
 a=path_lead(k);q=[F(x,pgf[-1]) for x in reversed(pgf)]
 J=[]
 for m in range(N):J.append(q[m]-sum(a[j]*J[m-j] for j in range(1,min(m,len(a)-1)+1)))
 p=[0,N]; L=[[F(0)]]; C=[[F(1)]]
 def integ(b):return sum(c*F(rising(k,j),falling(N,j)) for j,c in enumerate(b) if c)
 for m in range(1,N):
  aa=log_coeffs(m);base=[F(0)]
  for j in range(1,m+1):base=add(base,scale(aa[j],p[j]))
  prev=[F(0)]
  for j in range(1,m):prev=add(prev,scale(mul(L[j],C[m-j]),F(j,m)))
  power=(J[m]-integ(add(base,prev)))/integ(aa[-1])
  assert power.denominator==1 and power>=1
  p.append(int(power));Lm=add(base,scale(aa[-1],power));L.append(Lm);C.append(add(Lm,prev))
 # Newton identities for elementary symmetrics, then recover positive integer roots.
 e=[1]
 for j in range(1,N+1):
  val=sum((-1)**(i-1)*e[j-i]*p[i] for i in range(1,j+1))
  q,r=divmod(val,j);assert r==0 and q>=0
  if not q:break
  e.append(q)
 poly=[(-1)**i*x for i,x in enumerate(e)] # descending coefficients
 ans=[]
 for s in range(1,N+1):
  while len(poly)>1:
   tmp=[poly[0]]
   for x in poly[1:]:tmp.append(x+s*tmp[-1])
   if tmp[-1]:break
   poly=tmp[:-1];ans.append(s)
 assert poly==[1] and sum(ans)==N
 return tuple(ans)

def path(s):
 t=()
 for _ in range(s-1):t=(t,)
 return t

def spider(k,p):
 t=tuple(sorted(map(path,p)))
 for _ in range(k-1):t=(t,)
 return t

def main():
 import argparse
 pa=argparse.ArgumentParser();pa.add_argument('--n',type=int,default=12);a=pa.parse_args()
 tested=0
 for n in range(2,a.n+1):
  for k in range(1,n):
   for p in parts(n-k):
    if len(p)<2:continue
    pgf=[F(x,factorial(n)) for x in counts(spider(k,p))]
    got=decode(pgf,k);assert got==p,(n,k,p,got)
    tested+=1
  print('through',n,'decoded',tested,flush=True)
 print('PASS: independent peeling/power-sum decoder',tested)
if __name__=='__main__':main()
