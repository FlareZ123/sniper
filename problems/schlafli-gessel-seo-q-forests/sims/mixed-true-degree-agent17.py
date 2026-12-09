#!/usr/bin/env python3
"""Independent exact regression of mixed true-degree/upper-band and Newton claims."""
from collections import defaultdict
from functools import lru_cache
from itertools import permutations, product
from math import comb
from fractions import Fraction

def mul(P,Q):
 R=defaultdict(int)
 for (a,b,d),x in P.items():
  for (c,e,f),y in Q.items():R[a+c,b+e,d+f]+=x*y
 return {k:v for k,v in R.items() if v}
@lru_cache(None)
def entry(n):
 P={(0,0,0):1}
 for i in range(1,n):
  Q={(0,0,i):1}
  Q.update({(1,0,j):1 for j in range(i)})
  Q.update({(0,1,j):1 for j in range(i,n)})
  P=mul(P,Q)
 return P
@lru_cache(None)
def determinant(I,J):
 m=len(I);R=defaultdict(int);D=None
 for p in permutations(range(m)):
  Q={(0,0,0):1}
  for i,j in enumerate(p):Q=mul(Q,entry(I[i]+J[j]))
  if p==tuple(range(m)):D=Q
  sign=(-1)**sum(p[i]>p[j] for i in range(m) for j in range(i+1,m))
  for k,v in Q.items():R[k]+=sign*v
 return {k:v for k,v in R.items() if v},D

def grade(P,a,b):return {d:v for (aa,bb,d),v in P.items() if (aa,bb)==(a,b)}
def coeff(P,h):return sum(v*comb(d,h) for d,v in P.items() if d>=h)
def pred(n,a,b):
 C=sum(max(x-1,0) for x in n)
 if a+b>C:return None
 costs=sorted(j for x in n for j in range(1,x))
 increments=C-b
 cost=sum(costs[:increments]);ways=1
 if 0<increments<len(costs):
  threshold=costs[increments-1]
  ways=comb(costs.count(threshold),increments-sum(c<threshold for c in costs))
 D=sum(x*(x-1) for x in n)-a-b-cost
 return D,comb(C-b,a)*ways

def band(I,J):
 s=I[0]+J[0];p=min(y-x for x,y in zip(I,I[1:]));q=min(y-x for x,y in zip(J,J[1:]))
 f=lambda n:comb(n-1,2) if n>=2 else 0
 L=f(s)+f(s+p+q);lam=2**max(2,p,q);g=p*q
 K=0
 while lam*(K+1)**g<=L**g:K+=1
 return K

def vand(I):
 d=1
 for i in range(len(I)):
  for j in range(i+1,len(I)):d*=I[j]-I[i]
 return d

def lists(alpha,m):
 return tuple(i+sum(alpha[:i+1]) for i in range(m)),tuple(i+sum(alpha[m:m+i+1]) for i in range(m))

cases=[((0,1),(0,1)),((0,2),(1,3)),((2,3),(2,5)),((1,4),(2,4)),((2,4),(3,6)),((0,1,2),(0,1,2)),((0,1,3),(0,2,3)),((1,2,3),(1,2,3)),((1,3,4),(1,2,4))]
grades=signs=0
for I,J in cases:
 P,Q=determinant(I,J);n=[x+y for x,y in zip(I,J)];C=sum(max(x-1,0) for x in n);m=len(I);K=band(I,J)
 for a in range(C+1):
  for b in range(C-a+1):
   R,S=grade(P,a,b),grade(Q,a,b);D,c=pred(n,a,b)
   assert R and max(R)==D and R[D]==c,(I,J,a,b,D,max(R) if R else None)
   assert max(S)==D and S[D]==c
   grades+=1
   for h in range(max(0,D-K),D+1):
    assert 2**m*coeff(R,h)>=(m+1)*coeff(S,h)>=0,(I,J,a,b,h)
    signs+=1
 assert all(a+b<=C for a,b,d in P)

checks=0
for m,alpha in [(2,(0,1,0,1)),(2,(1,0,1,0)),(2,(1,1,1,0)),(3,(0,0,1,0,0,1)),(3,(1,0,0,0,0,1))]:
 I,J=lists(alpha,m);P,_=determinant(I,J);n=[x+y for x,y in zip(I,J)];C=sum(max(x-1,0) for x in n);R=defaultdict(Fraction)
 for beta in product(*(range(v+1) for v in alpha)):
  U,V=lists(beta,m);Q,_=determinant(U,V);w=Fraction((-1)**sum(x-y for x,y in zip(alpha,beta)),vand(U)*vand(V))
  for x,y in zip(alpha,beta):w*=comb(x,y)
  for k,v in Q.items():R[k]+=w*v
 for a in range(C+1):
  for b in range(C-a+1):
   D,c=pred(n,a,b);delta=D+1
   for t,x in enumerate(alpha):
    if not x:continue
    z=list(alpha);z[t]-=1;U,V=lists(z,m);old=pred([x+y for x,y in zip(U,V)],a,b)
    if old:delta=min(delta,D-old[0])
   assert delta>=1
   S=grade(P,a,b);T={d:v for d,v in grade(R,a,b).items() if v};den=vand(I)*vand(J)
   assert max(T)==D and T[D]==Fraction(c,den)
   for h in range(max(0,D-delta+1),D+1):
    assert coeff(T,h)==Fraction(coeff(S,h),den)
    if a==0 or b==0 or h>=D-band(I,J):assert coeff(T,h)>=0
    checks+=1
print('PASS grades',grades,'determinant band coefficients',signs,'Newton degree-separation coefficients',checks)
