#!/usr/bin/env python3
"""Exact certificate for support-minimal p=5 family B majority bounds.
The literal small-cap maxima are independently computed by affine_caps31.cpp.
No optimization solver is required.
"""
from math import comb
from fractions import Fraction
from itertools import combinations_with_replacement
from functools import lru_cache
A=[None,None,[0,-100,100,0,125,-60,0],[100,-109,56,-33,67,-17,8],[111,-105,56,-24,37,-15,4],[177,-109,42,-25,25,-8,3],[182,-90,34,-20,18,-5,1],[238,-84,22,-19,13,-2,1],[293,-86,23,-18,11,-2,1],[362,-83,17,-17,9,-1,1],[474,-94,18,-18,8,-1,1],[432,-71,12,-14,6,-1,1],[493,-51,-4,-14,5,4,1],[565,-70,9,-13,5,0,1]]
EXACT={(2,0):-61,(2,1):-11,(2,2):59,(3,0):-71,(3,1):-46,(3,2):-9,(3,3):25,(4,3):-17,(4,4):5}

def check_majorants():
 checked=0
 for m in range(2,14):
  n=2*m+1
  for c in combinations_with_replacement(range(n+1),4):
   z=n-sum(c)
   if z<0:continue
   M=max(c);B=max(0,M-m-1);w=int(z>0 and M<=m)
   f=[1,z,comb(z,2),sum(comb(t,2) for t in c),sum(comb(t,3) for t in c),comb(z,3),z*sum(comb(t,2) for t in c)]
   assert 100*(4*B-w)<=sum(a*b for a,b in zip(A[m],f)),(m,c,z)
   checked+=1
 return checked

@lru_cache(None)
def partitions(n,cap):
 if n==0:return [()]
 return [(k,*s) for k in range(min(n,cap),0,-1) for s in partitions(n-k,k)]

def bound(m,pa):
 n=2*m+1;E=sum(comb(k,2) for k in pa);T=sum(comb(k,3) for k in pa)
 if m==0:return -3100
 if m==1:return {0:-4100,1:6900,3:46900}[E]
 if m==2 and E==3 and T==1:return 16900
 c2=comb(n,2);c3=comb(n,3);R=(n-2)*E-3*T;S=c3-R-T
 assert min(R,S,T)>=0
 rhs=[156,31*n,6*c2+25*E,25*c2+100*E,5*S+25*R+125*T,S+6*R+31*T,15*S+25*R]
 v=sum(x*y for x,y in zip(A[m],rhs))
 if T==0 and E<=m and (m,E) in EXACT:v=100*EXACT[m,E]
 if m>=3 and len(pa)>=7:
  C=sum(pa[:6]);K=rhs[4]-c3
  b=m+int(K*max((Fraction(c-m-1,comb(c,3)) for c in range(m+2,C+1)),default=Fraction(0)))
  num=(31*n)**2;den=31*n+2*(6*c2+25*E);union=(num+den-1)//den
  bad=K//comb(m+1,3) if C>=m+1 else 0
  w=max(0,union-bad)
  v=min(v,100*(4*b-w))
 return v

def dp(cap,limit=13):
 D={}
 for m in range(14):
  for pa in partitions(2*m+1,cap if m<=3 else min(cap,4)):
   E=sum(comb(k,2) for k in pa)
   if E>limit:continue
   k=(m,E);D[k]=max(D.get(k,-10**20),bound(m,pa))
 d={(0,0):0}
 for _ in range(12):
  nd={}
  for (s,e),v in d.items():
   for (m,E),u in D.items():
    if s+m>13 or e+E>limit:continue
    k=s+m,e+E;nd[k]=max(nd.get(k,-10**20),v+u)
  d=nd
 return [d.get((13,e)) for e in range(limit+1)]

def cap2_profiles(E):
 opts=[(m,e,bound(m,(2,)*e+(1,)*(2*m+1-2*e))) for m in range(14) for e in range(m+1)]
 @lru_cache(None)
 def f(k,m,e,l):
  if k==0:return 0 if m==e==0 else -10**20
  return max((b+f(k-1,m-u,e-c,j) for j in range(l,len(opts)) for u,c,b in [opts[j]] if u<=m and c<=e),default=-10**20)
 out=[]
 def rec(k,m,e,l,v,path):
  if v+f(k,m,e,l)<62400:return
  if k==0:out.append((v,path));return
  for j in range(l,len(opts)):
   u,c,b=opts[j]
   if u<=m and c<=e:rec(k-1,m-u,e-c,j,v+b,path+[(u,c)])
 rec(12,13,E,0,0,[])
 return out

if __name__=='__main__':
 print('majorants checked',check_majorants())
 a=dp(9);b=dp(2)
 print('general',a,'cap2',b)
 assert a==[-35389,-24389,-18326,15611,21674,32674,61674,72674,83674,112674,123674,134674,163674,174674]
 assert b==[-35389,-24389,-18326,-7326,3674,14674,20737,31737,42737,53737,58800,69800,74800,81800]
 assert max(a[:7])<62400 and max(b[:11])<62400
 for E,count in [(11,2),(12,4),(13,3)]:
  rows=cap2_profiles(E);assert len(rows)==count
  print('cap2 E=',E,'profiles',count)
  for v,path in sorted(rows,reverse=True):print(v,sorted((x,path.count(x)) for x in set(path)))
