#!/usr/bin/env python3
"""Termwise height certificates; optional interval subdivision."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
import sympy as sp
import repunit_symbolic13 as src
from universal11_20 import expr,strip,rootbound,verify_resultant,A,K
from gen_review20 import quotients

@lru_cache(None)
def floor_power(S,e):
 return int(sp.integer_nthroot(3**(S*e.numerator),e.denominator)[0])

def data(b,g,low,up,d,hs):
 h,m,l=hs;T=h+(2+b)*m+(1+2*b)*l
 C=F(100,99)**sum(hs)*10**max(h,l)*low**(-m-2*l)
 out=[]
 for r in src.reduce(src.base(11,d,hs),g):
  if src.wd(r,g)[0]>=T:continue
  H=src.certify(11,r,hs)
  terms=[(T-i[0]-g*j,C*abs(int(c))*up**j) for j,v in enumerate(H) for i,c in v.items() if c]
  assert all(e>0 for e,c in terms)
  out.append((H,terms))
 return out

def short(terms,S):return sum(c/floor_power(S,e) for e,c in terms)<1

def thresh(terms):
 if not short(terms,94):return 95
 l,r=5,94
 while l<r:
  m=(l+r)//2
  if short(terms,m):r=m
  else:l=m+1
 return l

def pair(b,g,low,up,d,hs,verify=False):
 rows=sorted((thresh(t),i,H,t) for i,(H,t) in enumerate(data(b,g,low,up,d,hs)))
 for (s,i,H,t),(s2,j,I,u) in combinations(rows,2):
  S=max(s,s2)
  if S>94:continue
  f=strip(sp.Poly(expr(src.primitive(H)),A,K,domain=sp.QQ));g0=strip(sp.Poly(expr(src.primitive(I)),A,K,domain=sp.QQ))
  if f.degree(K)<=0 or g0.degree(K)<=0:continue
  R=sp.resultant(f.as_expr(),g0.as_expr(),K)
  if R==0:continue
  while S<=94 and not rootbound(R,S)[0]:S+=1
  if S>94:continue
  if verify:
   assert short(t,S) and short(u,S)
   for P in [H,I]:
    for z,e in enumerate(hs):
     if e:quotients(expr(P),z,e)
   count=verify_resultant(f,g0,R)
   print('verified',b,g,S,d,hs,rootbound(R,S)[1],count,flush=True)
  return S,i,j
 return 95,-1,-1

def run(i,parts=1,verify=False):
 from universal11_20 import params
 d,hs,b,g,low,up=params(i)
 if i==14:return [pair(b,g,low,up,d,hs,verify)]
 result=[]
 for z in range(parts):
  l=b+(g-b)*z/parts;r=b+(g-b)*(z+1)/parts
  result.append(pair(l,r,low if z==0 else F(1),up if z==parts-1 else F(1),d,hs,verify))
 return result
PARTS=(1,1,1,4,1,1,2,2,2,2,1,4,1,1,1)
if __name__=='__main__':
 import sys
 start=int(sys.argv[1]) if len(sys.argv)>1 else 0;end=int(sys.argv[2]) if len(sys.argv)>2 else 15
 for i in range(start,end):
  rr=run(i,PARTS[i],True)
  assert all(s<=63 for s,_,_ in rr),(i,rr)
  print('interval',i,'thresholds',rr,flush=True)
 print('SHARPEN PASS',start,end,flush=True)
