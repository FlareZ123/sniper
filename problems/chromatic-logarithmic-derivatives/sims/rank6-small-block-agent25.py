#!/usr/bin/env python3
"""Exact rank-two to rank-one moment-envelope certificate."""
from math import comb, factorial

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c

def lin(*terms):
 c=[0]*max(len(a) for k,a in terms)
 for k,a in terms:
  for i,x in enumerate(a):c[i]+=k*x
 return c

def curv(h,d):
 j=[i*x for i,x in enumerate(h)];jj=[i*(i+1)*x for i,x in enumerate(h)]
 den=mul(h,h);num=lin((1,mul(jj,h)),(-1,mul(j,j)),(-d,den))
 return num,den

def bern(p):
 n=len(p)-1
 return [sum(p[j]*factorial(i)//factorial(i-j)*factorial(n-j) for j in range(i+1)) for i in range(n+1)]

def split(p):
 n=len(p)-1;a=[];b=[];q=p
 for k in range(n+1):
  a.append(q[0]<<(n-k));b.append(q[-1]<<(n-k));q=[x+y for x,y in zip(q,q[1:])]
 return a,b[::-1]

def certify(ps,depth=0):
 if any(min(p)>0 for p in ps):return 1,depth
 if depth>=24:raise AssertionError(('unresolved',depth))
 pairs=[split(p) for p in ps];a,da=certify([p[0] for p in pairs],depth+1);b,db=certify([p[1] for p in pairs],depth+1)
 return a+b+1,max(da,db)

def theta(a,b,c):
 h=mul(mul([1]*a,[1]*b),[1]*c)
 if a>1:
  g=mul(mul([1]*(a-1),[1]*(b-1)),[1]*(c-1))
  for i,x in enumerate(g):h[i+1]-=x
 assert min(h)>=0
 return h

def profiles(d):
 for a in range(1,(d+2)//3+1):
  for b in range(max(a,2),(d+2-a)//2+1):
   c=d+2-a-b
   if c>=b:yield (a,b,c),theta(a,b,c)
 for a in range(2,d//2+1):yield (a,d-a),mul([1]*a,[1]*(d-a))

def run():
 count=nodes=depth=0
 for d in range(3,14):
  nc,dc=curv([1]*(d+1),d+1)
  for name,h in profiles(d):
   n,s=curv(h,d);diff=lin((1,mul(nc,s)),(-1,mul(n,dc)))
   k,l=certify([bern([-x for x in n]),bern(diff)])
   count+=1;nodes+=k;depth=max(depth,l)
  print('through',d,'count',count,'nodes',nodes,'maxdepth',depth)
if __name__=='__main__':run()
