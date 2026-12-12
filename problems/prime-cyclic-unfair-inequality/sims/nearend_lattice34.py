#!/usr/bin/env python3
"""Exact signed lattice projection and rational counterpart recovery."""
import math,sys
from nearend34 import gate,recurrence,viable
import sympy as sp
from degree4_gate34 import T

def lattice(K,E,B):
 u=(1,E);v=(0,K)
 def dot(a,b):return a[0]*b[0]+a[1]*b[1]
 while True:
  if dot(v,v)<dot(u,u):u,v=v,u
  a,b=dot(u,u),dot(u,v)
  if 2*abs(b)<=a:break
  m=(abs(b)+a//2)//a
  if b<0:m=-m
  w=(v[0]-m*u[0],v[1]-m*u[1]);assert dot(w,w)<dot(v,v);v=w
 assert abs(u[0]*v[1]-u[1]*v[0])==K
 N=B*(abs(u[0])+abs(u[1]))//K
 def good(x,y):return 1<=x<=B and 1<=abs(y)<=B and math.gcd(x,y)==1 and math.gcd(x,K)==1
 for s in (-1,1):
  x,y=s*u[0],s*u[1]
  if good(x,y):yield x,y
 def ceil(a,b):return -((-a)//b)
 for n in range(-N,N+1):
  if not n:continue
  lo,hi=-2*K,2*K
  for a,b,L,H in ((u[0],n*v[0],1,B),(u[1],n*v[1],-B,B)):
   if a<0:a=-a;b=-b;L,H=-H,-L
   if a==0:
    if not L<=b<=H:lo,hi=1,0
   else:lo=max(lo,ceil(L-b,a));hi=min(hi,(H-b)//a)
  for m in range(lo,hi+1):
   x,y=m*u[0]+n*v[0],m*u[1]+n*v[1]
   if good(x,y):yield x,y

def recover(q,K,w):
 F=sp.Poly(T**q-1,T,domain=sp.QQ)
 P=sp.Poly.from_dict({(i,):int(a) for i,a in enumerate(w) if a},T,domain=sp.QQ)
 Z=sp.Poly.from_dict({(i,):K for i in range(1,q)},T,domain=sp.QQ)
 V=(sp.invert(P,F)*Z).rem(F)
 v=tuple(V.nth(i) for i in range(q))
 if any(x<0 or x.q!=1 for x in v):return None
 return tuple(map(int,v))

def scan(q,d):
 N=F=E=W=0;proj=smallx=smally=0;maxK=0
 for K,k,a in gate(q,d):
  N+=1;maxK=max(maxK,K);cap=math.isqrt(K);scalar_cap=(K-1)//(k*k) if k else K
  B=cap;v=None;seen=set()
  for s,z in lattice(K,a[d-2],B):
   assert (z-a[d-2]*s)%K==0 and (s,z) not in seen;seen.add((s,z));proj+=1
   if s>scalar_cap:continue
   if z>0:
    X=tuple(s*x%K for x in a)
    if max(X)>B or X[d-3]-X[d-2]!=k*s or not viable(X):continue
    smallx+=1;Y=recover(q,K,X)
    if Y is None:continue
   else:
    if v is None:v=recurrence(q,d,K,a)
    Y=tuple(s*x%K for x in v)
    if max(Y)>B or Y[-d-1]-Y[-d-2]!=k*s or not viable(Y):continue
    smally+=1;XX=recover(q,K,Y)
    if XX is None or any(XX[i] for i in range(d+1,q)):continue
    X=XX[:d+1]
   E+=1
   if max(X)*max(Y)>K or not viable(X) or not viable(Y):continue
   if X[d-1]!=0 or any(X[i]<=0 for i in range(d+1) if i!=d-1):continue
   if math.gcd(X[0]*X[-1]*Y[-d+1],K)!=1:continue
   Z=[sum(X[l]*Y[(j-l)%q] for l in range(d+1)) for j in range(q)]
   if Z==[0]+[K]*(q-1):print('WITNESS',K,k,X,Y);W+=1
 print('LATTICE RESULT',q,d,'classes',N,'projections',proj,'small X/Y',smallx,smally,'integer pairs',E,'witnesses',W,'maxK',maxK,flush=True)
if __name__=='__main__':
 d=int(sys.argv[1])
 for q in map(int,sys.argv[2:]):scan(q,d)
