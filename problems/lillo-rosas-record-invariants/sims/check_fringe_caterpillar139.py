#!/usr/bin/env python3
"""Exact fringe-profile and rooted caterpillar tests via max-label pruning."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache as C
from math import factorial, comb
from itertools import combinations

@C(None)
def size(t):return 1+sum(map(size,t))
def canon(f):return tuple(sorted(f,key=lambda t:(size(t),t)))
@C(None)
def forests(n,lo=1):
 if n==0:return ((),)
 return tuple((t,)+f for k in range(lo,n+1) for t in trees(k) for f in forests(n-k,k) if not f or k<size(f[0]) or t<=f[0])
@C(None)
def trees(n):return forests(n-1)
@C(None)
def peels(t):
 out=[(size(t),())]
 for i,u in enumerate(t):
  for k,g in peels(u):out.append((k,(canon(t[:i]+g+t[i+1:]),)))
 return tuple(out)
@C(None)
def R(f):
 n=sum(map(size,f));out=defaultdict(int)
 if not n:return {():1}
 for i,t in enumerate(f):
  for k,g in peels(t):
   h=canon(f[:i]+g+f[i+1:]);factor=factorial(n-1)//factorial(n-k)
   for p,c in R(h).items():out[tuple(sorted(p+(k,),reverse=True))]+=factor*c
 assert sum(out.values())==factorial(n)
 return dict(out)

def true_profile(t):return Counter(k for k,g in peels(t))
def reconstruct(n,p):
 fac=factorial(n);m={n:1}
 for k in range(1,n//2+1):
  j=n-k;c=F(p.get((j,k),0),fac)
  if j==k:
   v=c*n*k;assert v.denominator==1;m[k]=int(v);continue
  val=c*n*k*j;assert val.denominator==1
  candidates=[]
  for large in (0,1):
   if (val-j*large)%k:continue
   small=(val-j*large)//k
   if 0<=small<=(n-1)//k and (k!=1 or small>=1):candidates.append((int(small),large))
  if len(candidates)>1:
   assert k>=2 and n%k==0
   positive=p.get((k,)*(n//k),0)>0
   candidates=[(a,b) for a,b in candidates if (a>0)==positive]
  assert len(candidates)==1,(n,k,candidates,val,p)
  m[k],m[j]=candidates[0]
 return Counter({k:v for k,v in m.items() if v})

def is_cat(t):return sum(bool(c) for c in t)<=1 and all(is_cat(c) for c in t)
def expected(p,n):return F(sum(len(k)*v for k,v in p.items()),factorial(n))
def cat_for(profile):
 sizes=sorted((k for k in profile if k>=2),reverse=True)
 if not sizes:return ()
 if any(profile[k]!=1 for k in sizes):return None
 T=None
 for i in range(len(sizes)-1,-1,-1):
  x=sizes[i];y=sizes[i+1] if i+1<len(sizes) else 0
  T=canon(([T] if T is not None else [])+[()]*(x-y-1))
 return T

def cat_seq(t):
 out=[]
 while t:
  out.append(sum(not c for c in t));t=next((c for c in t if c),())
 return tuple(out)

def E_from_intervals(a):
 h=len(a);n=h+sum(a);e=[F(0)]*(n+1)
 for i in range(h):
  L=0
  for j in range(i,h):
   L+=a[j];B=int(j+1<h)
   for ell in range(L+1):
    m=j-i+1+ell;A=j+ell;b=L-ell+B
    e[m]+=F(comb(L,ell)*factorial(A)*factorial(b),factorial(A+b+1))
 e[1]+=n-sum(m*e[m] for m in range(1,n+1))
 return tuple(e)

def E_from_R(t):
 n=size(t);p=R((t,));e=[F(0)]*(n+1)
 for part,c in p.items():
  for m in part:e[m]+=F(c,factorial(n))
 return tuple(e)

def E_leading(a,b):
 h=len(a);n=h+sum(a)
 def prefix(x):
  p=set();s=0
  for c in x[:-1]:s+=c+1;p.add(s)
  return p
 P,P2=prefix(a),prefix(b);S={n-k for k in P};S2={n-k for k in P2};k=min((P^P2)|(S^S2));m=n-k
 ans=F(0)
 if k in P^P2:
  P0=P if k in P else P2;r=1+sum(j<k for j in P0);ans+=F(1 if k in P else -1,m+r)
 if k in S^S2:ans+=F(1 if k in S else -1,m*(m+1))
 return k,ans

def main():
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--max-order',type=int,default=12);args=ap.parse_args()
 total=cats=extremal=intervals=pairs=0
 for n in range(1,args.max_order+1):
  groups=defaultdict(list)
  for t in trees(n):
   p=R((t,));m=true_profile(t);assert reconstruct(n,p)==m,(n,t,m,reconstruct(n,p))
   total+=1;cats+=is_cat(t);T=cat_for(m)
   if T is not None:
    assert true_profile(T)==m
    e=expected(p,n);ec=expected(R((T,)),n)
    assert e<=ec and ((e==ec)==is_cat(t)),(t,T,e,ec)
    if is_cat(t):assert t==T
    extremal+=1
   if n>1 and is_cat(t):
    a=cat_seq(t);e=E_from_intervals(a);assert e==E_from_R(t)
    groups[len(a)].append((a,e));intervals+=1
  for ls in groups.values():
   for (a,e),(b,f) in combinations(ls,2):
    k,d=E_leading(a,b)
    assert d and all(e[n-j]==f[n-j] for j in range(k)) and e[n-k]-f[n-k]==d
    pairs+=1
  print('order',n,'types',len(trees(n)),'cumulative',total,'caterpillars',cats,'extremal',extremal,'intervals',intervals,'pairs',pairs,flush=True)
 print('PASS',total,'profiles;',extremal,'extremal comparisons;',intervals,'interval identities;',pairs,'leading coefficient comparisons',flush=True)
if __name__=='__main__':main()
