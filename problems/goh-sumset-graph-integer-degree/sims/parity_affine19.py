#!/usr/bin/env python3
"""Exact parity split and hull exclusions for q=2p prime."""
from functools import lru_cache
from collections import Counter
import sys
@lru_cache(None)
def G(p,a,b,u):
 return min(a*b,min(a,b)*u,a*b-max(k*(min(p,a+b-k)-u) for k in range(min(a,b)+1)))
def support(p,a,b):return min(p,a+b-1) if min(a,b)>0 else 0
def splits(q,b,c,s,t):
 p=q//2
 for c0 in range((c+1)//2,min(c,p)+1):
  c1=c-c0
  if c1>p:continue
  for b0 in range(max(0,b+c1-p),min(b,p-c0)+1):
   b1=b-b0;a0,a1=b0+c0,b1+c1
   if min(a0,a1)==0:continue # spanning A
   even=max(support(p,a0,b0),support(p,a1,b1))
   odd=max(support(p,a0,b1),support(p,a1,b0))
   # allow full parity fibers, unlike the previous AF17 checker
   for s0 in range(max(even,s-p),min(p,s-odd)+1):
    s1=s-s0;u0,u1=p-s0,p-s1
    if c0 and min(c0,u0)+min(c1,u1)<t:continue
    if c1 and min(c1,u0)+min(c0,u1)<t:continue
    if c0*t>G(p,c0,c0,u0)+G(p,c0,c1,u1):continue
    if c1*t>G(p,c1,c1,u0)+G(p,c0,c1,u1):continue
    yield b0,b1,c0,c1,s0,s1

def hull(p,a,b,u,e):
 if e==0:return min(a,b,u)>=2
 if e==1:return min(a,b,u)>=4
 if e==2:return p>=53 and min(a,b,u)>=5
 X=3926*p-9253*(20*e+33)
 return min(a,b,u)>=9*(e+2) and X>=0 and X*X>=9253**2*(8*e+9)
def hull_excludes(row,sp):
 q,B,C,S,t=row;p=q//2;b=sp[:2];c=sp[2:4];s=sp[4:];a=tuple(b[i]+c[i] for i in range(2));u=(p-s[0],p-s[1])
 for i in range(2):
  for j in range(2):
   if not(b[i] and c[i] and b[j]):continue
   e=s[i^j]-a[i]-b[j]+1
   if e<0:continue # full sumset saturation; inverse conditions would fail
   if hull(p,a[i],b[j],u[i^j],e) and t>min(c[1-i],u[1])+e+1:return True
 return False
if __name__=='__main__':
 N=Counter()
 for l in sys.stdin:
  row=tuple(map(int,l.split()));q,b,c,s,t=row
  if q%2 or any(q//2%p==0 for p in range(3,int((q//2)**.5)+1,2)):continue
  n=0;bad=[]
  for sp in splits(q,b,c,s,t):
   n+=1
   if not hull_excludes(row,sp):bad.append(sp);print('BAD',*row,*sp)
  N['rows']+=1;N['splits']+=n;N['bad']+=len(bad)
  print('row',row,'splits',n,'bad',len(bad),file=sys.stderr)
 print(N,file=sys.stderr)
