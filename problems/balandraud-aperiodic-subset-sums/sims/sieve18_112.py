#!/usr/bin/env python3
"""Exact necessary-row reduction for BGGH exponent 18, not a complete proof."""
from fractions import Fraction as Q
from math import isqrt, comb
from collections import defaultdict
from itertools import product

def F(m):return 1+(m+1)**2//4
def A(m,q):
 b=(F(m)-1)//q
 return isqrt(4*b-1)-1 if b else -1

def cb(n,k):return comb(n,k) if 0<=k<=n else 0

def prob(m,u,a,b,k):
 D=8*a+2*b;r=a+b;L=Q(1)
 for j in range(k):
  t=D-k+j;z=min(b,t//2)+max(0,t-2*b)//8
  L*=Q(max(0,m-j-A(m,3**(r-z))),m-j)
 U=Q((2**u-1)*max(sum(cb(w,h)*cb(m-w,k-h) for h in range((w+1)//2,k+1)) for w in range(m-A(m,2),m+1)),comb(m,k))
 return L>U

def dims(a,b):
 c=[1]
 for q in [9]*a+[3]*b:
  d=[0]*(len(c)+q-1)
  for i,x in enumerate(c):
   for j in range(q):d[i+j]+=x
  c=d
 return c

def cyclic():
 # C2 x C9, all 16 noninvolution terms; every included involution creates period.
 S=[x for x in range(1,18) if x!=9];mask=(1<<18)-1;seen=0
 def rot(a,k):return ((a<<k)|(a>>(18-k)))&mask
 def rec(i,m,B):
  nonlocal seen
  if i==len(S):
   seen+=1
   if B!=rot(B,9) and B!=rot(B,6):assert B.bit_count()>=F(m)
   return
  rec(i+1,m,B);rec(i+1,m+1,B|rot(B,S[i]))
 rec(0,0,1);print('cyclic C18 exact subsets',seen,flush=True)

def weighted_rank1(m,u):
 N=2**u
 for n3 in range(min(A(m,3),2*N)+1):
  n1=m-n3
  if n1>6*N:continue
  win=False
  for l in range(3):
   k=8-3*l
   if k>n1 or l>n3:continue
   den=cb(n1,k)*cb(n3,l);mx=0
   for w1,w3 in product(range(n1+1),range(n3+1)):
    if w1+w3<m-A(m,2) or n3-w3>A(m,6):continue
    bad=sum(cb(w1,i)*cb(n1-w1,k-i)*cb(w3,j)*cb(n3-w3,l-j) for i in range(k+1) for j in range(l+1) if 2*(i+3*j)>=w1+3*w3)
    mx=max(mx,bad)
   if (N-1)*mx<den:win=True;break
  if not win:return False
 return True

def sieve():
 coarse=[];res=[];probcut=0;weightedcut=0
 for a in range(1,11):
  for b in range(11-a):
   D=8*a+2*b;P=9**a*3**b;R=3**(a+b)
   if P>=F(7*D-1):continue
   for u in range(1,18):
    N=2**u;M=N*P
    if M==18:continue # handled exhaustively
    if M-P>=F(7*D-1):break
    for m in range(1,7*D):
     if F(m-1)>=M or M-P>=F(m) or m>N*(P-1) or A(m,18)<0:continue
     vals=[(R-1,Q(1,2)**(m-A(m,3))),((N-1)*(R-1),Q(867,1000)**(m-A(m,6))),(P-R,Q(94,100)**(m-A(m,9))),((N-1)*(P-R),Q(985,1000)**(m-A(m,18)))]
     if sum(c*x for c,x in vals)<1 or (F(m)-1)*(1+sum(c*x*x for c,x in vals))<M:continue
     coarse.append((m,u,a,b))
     if m-D>=A(m,3) and m-A(m,2)>2*D:continue
     if all(m>A(m,3*2**r)+(r+1)*(D-1)+2*r for r in range(u+1)):continue
     w=[k for k in range(1,min(D,m)+1) if prob(m,u,a,b,k)]
     d=dims(a,b)
     if D in w or N*(1+sum(d[k] for k in w))>=min(F(m),M):probcut+=1;continue
     if a==1 and b==0 and weighted_rank1(m,u):weightedcut+=1;continue
     res.append((m,u,a,b))
 print('coarse',len(coarse),'probability exclusions',probcut,'weighted rank-one exclusions',weightedcut,'residual',len(res))
 assert (len(coarse),probcut,weightedcut,len(res))==(501,24,2,140)
 groups=defaultdict(list)
 for m,u,a,b in res:groups[u,a,b].append(m)
 for k,v in sorted(groups.items()):print(k,v)
if __name__=='__main__':cyclic();sieve()
