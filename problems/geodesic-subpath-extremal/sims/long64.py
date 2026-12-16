#!/usr/bin/env python3
"""Exact trace envelope and analytic tail for all narrow blocks of k>=14."""
from collections import defaultdict
from fractions import Fraction as F
from math import comb
r=F(911,1000)
# One-hole matrix Gram block, after clearing denominators.
for a in (2,3):
 for b in (2,3):
  x=911**2*a*b-1000**2*(b-1)
  y=911**2*a*b-1000**2*b*(a-1)
  assert min(x,y,x*y-1000**4*(b-1)**2*(a-1))>=0

def comps(N,n,prefix=()):
 if n==0:
  yield prefix;return
 for v in range(1,N-n+2):yield from comps(N-v,n-1,prefix+(v,))

def traces(k):
 for nr in range(2,6):
  for a in comps(k+1,nr):
   if nr==4 and a[1]!=1 and a[2]!=1:continue
   if nr==5 and (a[1]!=1 or a[3]!=1):continue
   if nr%2==0 and a>a[::-1]:continue
   for sign in ([1,-1] if nr%2==0 else [1]):
    p=[0]
    for i,b in enumerate(a):p.append(p[-1]+(sign if i%2==0 else -sign)*b)
    lo=min(p);p=[x-lo for x in p];h=max(p)+1;d=sum(a)
    if h>k+2:continue
    v=[0]*h;v[p[0]]=1
    for u,z in zip(p,p[1:]):
     for j in range(u+(1 if z>u else -1),z+(1 if z>u else -1),1 if z>u else -1):v[j]+=1
    if max(v)>3:continue
    if d==2 and p[0]==p[-1]:continue
    c=[0]*h
    for i in range(min(p[0],p[1]),max(p[0],p[1])+1):c[i]+=1
    for i in range(min(p[-1],p[-2]),max(p[-1],p[-2])+1):c[i]+=1
    e=A=M=0
    for j in range(h):
     ep=(j==p[0])+(j==p[-1])
     if nr==2 and j==p[1]:continue
     if ep==2 or ep==1 and c[j]==2:e+=1
     elif ep==1:pass
     elif c[j]:A+=1
     else:M+=1
    for l in range(k+3-h):
     i,j=sorted((l+p[0],l+p[-1]))
     if d>min(i+j,2*(k+1)-i-j):continue
     L=l==0;R=l+h-1==k+1
     if L and (v[0]!=1 or nr!=2 or p[1]!=0):continue
     if R and (v[-1]!=1 or nr!=2 or p[1]!=h-1):continue
     assert 0<i<=j<=k
     t=k-h+L+R
     yield i,j,d,e+A-t+(i!=j),A+M+(i!=j)

def envelope(k):
 # A common exact denominator 6^(k+2), every term is 2^u/3^v.
 den=6**(k+2);G=defaultdict(int)
 pow2=[2**i for i in range(2*k+8)];pow3=[3**i for i in range(k+3)]
 for i,j,d,u,v in traces(k):
  assert k+2+u>=0 and 0<=v<=k+2
  G[i,j,d]+=pow2[k+2+u]*pow3[k+2-v]
 best=defaultdict(int)
 for (i,j,d),x in G.items():best[i,j]=max(best[i,j],x)
 excess=F(sum(best.values()),den)
 loss=F(0)
 for i in range(k+2):
  for j in range(i+1,k+2):
   z=min(j,k)-max(i,1)+1
   if z>=1:loss+=(1-r**(z-1))/3**(k-z)
 assert excess<loss,(k,excess,loss)
 return excess,loss

# Infinite tail: number of traces, omitting monotone and singleton terms.
# For fixed span and E extra visits, S_N(E)-1 is an upper bound.
# Per trace normalized count <= (27/2)*(2/3)^k*(3/4)^t,
# where t is the number of omitted internal layers.
# Sum (t+4)*(3/4)^t over t>=0 and E=0..t+2.
A=F(3,4)
M=[1/(1-A)]
for m in range(1,6):M.append(A*sum(comb(m,j)*M[j] for j in range(m))/(1-A))
# polynomial in N: coefficients of S_N(E)-1, ascending degree in E.
p=[[F(0),F(1,2),F(1,2)], [F(0),F(1,3),F(1,2),F(1,6)], [F(0),F(-1,4),F(1,4)]]
def val(poly,x):return sum(c*x**i for i,c in enumerate(poly))
def shift(poly,h):return [sum(c*comb(i,j)*h**(i-j) for i,c in enumerate(poly) if i>=j) for j in range(len(poly))]
def mul(u,v):
 z=[F(0)]*(len(u)+len(v)-1)
 for i,x in enumerate(u):
  for j,y in enumerate(v):z[i+j]+=x*y
 return z
tail=[4/(1-A)+A/(1-A)**2,1/(1-A)]
coef=[]
for poly in p:
 small=tail[0]*(val(poly,0)+val(poly,1))
 large=sum(c*M[j] for j,c in enumerate(mul(shift(poly,2),tail)))
 coef.append(F(27,2)*(small+large))
print('tail coefficients',*coef,flush=True)
assert coef==[69066,331722,27648],coef
# Full monotone loss includes the four choices of boundary inclusion.
threshold=41
P=lambda N:sum(c*N**i for i,c in enumerate(coef))
assert P(threshold+1)*F(2,3)**threshold<4*(1-r**(threshold-1))
assert F(2,3)*(threshold+2)**2<(threshold+1)**2
# Slopes: Al,Ar <= 12*k*(2/3)^k W, 2T >= 2(1-r^(k-1))W.
assert 12*14*F(2,3)**14<2*(1-r**13)
assert F(2,3)*15<14
print('tail k>=',threshold,'and slopes k>=14 certified',flush=True)
for k in range(14,threshold):
 x,y=envelope(k)
 print(k,'excess ceiling',-(-1000000*x.numerator//x.denominator),'loss floor',1000000*y.numerator//y.denominator,flush=True)
