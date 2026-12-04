#!/usr/bin/env python3
"""Exact small clique-complement rank reduction via Bernstein disjunctions."""
from math import comb, factorial
from itertools import combinations
from functools import lru_cache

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

def comps(n,p):
 if p==1:
  if n>=1:yield (n,)
 else:
  for i in range(1,n-p+2):
   for rest in comps(n-i,p-1):yield (i,)+rest

@lru_cache(None)
def terms(edges):
 p=len(edges);v=max(max(e) for e in edges)+1;r=p-v+1;N=1<<p
 a=[[0]*(r+1) for _ in range(N)]
 for m in range(N):
  par=list(range(v));k=0
  def root(x):
   while par[x]!=x:x=par[x]
   return x
  for i,(u,vv) in enumerate(edges):
   if m>>i&1:
    x,y=root(u),root(vv)
    if x==y:k+=1
    else:par[x]=y
  a[m][k]=1
 for j in range(p):
  for m in range(N):
   if m>>j&1:a[m]=[x-y for x,y in zip(a[m],a[m^(1<<j)])]
 return [(m,k,c) for m in range(N) for k in range(r+1) if (c:=(-1)**k*sum(a[m][j]*comb(j,k) for j in range(k,r+1)))]

def poly(edges,ls):
 p=len(edges);v=max(max(e) for e in edges)+1;r=p-v+1;M=sum(ls);h=[0]*(M+1);s=[0]*(1<<p)
 for m in range(1,1<<p):
  b=m&-m;s[m]=s[m^b]+ls[b.bit_length()-1]
 for m,k,c in terms(edges):h[s[m]-k]+=c
 for _ in range(r):
  for j in range(1,M+1):h[j]+=h[j-1]
 assert h[0]==1 and min(h)>=0 and not any(h[M-r:]);return h[:M-r]

C3=((0,1),)*3
C4=((0,1),)*4
TRI=((0,1),(0,2),(0,2),(1,2),(1,2))
K4=tuple(combinations(range(4),2))

def hs(cores,d,r):
 for E in cores:
  for ls in comps(d+r,len(E)):
   # All labelled lengths, no orbit prune. Simplicity is exact.
   units=[e for e,l in zip(E,ls) if l==1]
   if len(set(units))!=len(units):continue
   yield tuple(poly(E,ls))

def disj(h,w,tri=False):
 n,d=curv(h,w)
 if tri:
  t,s=curv([1,1],0);n,d=lin((1,mul(n,s)),(-1,mul(t,d))),mul(d,s)
 c,e=curv([1]*(w+2),w+1)
 diff=lin((1,mul(c,d)),(-1,mul(n,e)))
 return certify([bern([-x for x in n]),bern(diff)])

def main():
 for L in range(3,7):
  n,d=curv([1]*(L-1),L-2);p=bern([-x for x in n]);assert min(p)>=0 and p[0]>0
 print('CYCLE edge attachment L=3..6 PASS')
 families=[]
 families.append(('theta edge',[(w,h) for w in range(2,11) for h in sorted(set(hs([C3],w+1,2)))],False))
 families.append(('rank3 triangle',[(w,h) for w in range(1,9) for h in sorted(set(hs([C4,TRI,K4],w+2,3))) if h[2]<6],True))
 families.append(('two cycles',[(w,mul([1]*(a+1),[1]*(w-a+1))) for w in range(2,15) for a in range(1,w//2+1)],False))
 for name,rows,t in families:
  nodes=dep=0
  for w,h in rows:
   k,l=disj(h,w,t);nodes+=k;dep=max(dep,l)
  print(name,len(rows),'nodes',nodes,'maxdepth',dep,'PASS')
if __name__=='__main__':main()
