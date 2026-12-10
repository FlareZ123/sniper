"""Finite residual for low-defect ternary weighted-envelope theorem."""
from itertools import combinations
from math import gcd
from functools import lru_cache
from collections import Counter
from ternary_quot57 import check,quotients

def egcd(a,b):
 if b==0:return a,1,0
 g,x,y=egcd(b,a%b);return g,y,x-(a//b)*y

def hnf(d,u,v):
 g,x,y=egcd(d,u[2]);b,s,t=egcd(g,v[2]);X=s*y*u[1]+t*v[1]
 h=gcd(d*d,d*u[1],d*u[2],d*v[1],d*v[2],u[1]*v[2]-u[2]*v[1])
 a=h//b;c=X%a
 assert (u[1]-u[2]//b*c)%a==0 and (v[1]-v[2]//b*c)%a==0
 return a,b,c

classify=lru_cache(None)(check)
def candidate(d,u,v):
 gu=gcd(d,*u);gv=gcd(d,*v);a,b,c=hnf(d,u,v);h=a*b
 if h==gu*gv:return False
 if h>73:return False
 f,o=classify(a,b,c,8)
 if f is None or f<=3:return False
 assert f==o and h<=1+f+f*f
 s=gcd(a,b,c);exp=h//s;m=exp//s;q=d//exp
 assert d%exp==0
 extra=(q*d if m==3 else 0)+3*(2*f+1)
 return 2*(2*q//3)+extra//(3*d)>2*q-2

if __name__=='__main__':
 # If d>2f+1, the ordinary bound works. The extra m=3 term
 # also works for q>=4 when d>2f+1; otherwise q<=3 or d<=17.
 degrees=set()
 for a,b,c in quotients(73):
  f,o=classify(a,b,c,8)
  if f is None or f<=3 or a*b>1+f+f*f:continue
  s=gcd(a,b,c);exp=a*b//s;m=exp//s
  for q in range(1,max(3,(2*f+1)//exp)+1):
   d=exp*q
   if d<=7 or m==1:continue
   if 2*(2*q//3)+((q*d if m==3 else 0)+3*(2*f+1))//(3*d)>2*q-2:degrees.add(d)
 assert degrees=={8,9,10,11,12,13,14,15,16,17,18,27}
 C=Counter()
 for d in sorted(degrees):
  V=[(a,b,d-a-b) for a in range(d) for b in range(d-a+1) if b<d and d-a-b<d]
  for u,v in combinations(V,2):
   if any(x==y==0 for x,y in zip(u,v)):continue
   if not candidate(d,u,v):continue
   rows=tuple(sorted(zip(u,v)));rev=tuple(sorted(zip(v,u)));R=min(rows,rev)
   if tuple(zip(u,v))!=R:continue
   C[d]+=1;print(3,d,*u,*v)
 assert sum(C.values())==273
 print('counts',C,file=__import__('sys').stderr)
