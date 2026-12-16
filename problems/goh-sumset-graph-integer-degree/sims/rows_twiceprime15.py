#!/usr/bin/env python3
"""Exact necessary rows for M(C_(2p)) >= num/den or the weighted prime quotient.
Usage: python3 rows_twiceprime15.py p num den ambient|quotient
Output: b c s t b0 b1 c0 c1 s0 s1. Classical bounds and explicit graph
incidences only, no inverse-progression hypotheses.
"""
from functools import lru_cache
from collections import Counter
import sys
p,num,den=map(int,sys.argv[1:4]);q=2*p
assert p in (23,29,31) and num>0 and den>0
@lru_cache(None)
def K(a,b):return min(p,a+b-1) if min(a,b)>0 else 0
@lru_cache(None)
def G(a,b,u):
 return min(a*b,min(a,b)*u,a*b-max(k*(min(p,a+b-k)-u) for k in range(min(a,b)+1)))
def kn(a,b):return min(((a+j-1)//j+(b+j-1)//j-1)*j for j in (1,2,p,q))
@lru_cache(None)
def mass(a,b,c,d,k):
 return max(i*min(p,a+b-i)+j*min(p,c+d-j) for i in range(min(k,a,b)+1) for j in [min(k-i,c,d)])
@lru_cache(None)
def mixed(b0,b1,c0,c1,s0,s1,t):
 b=b0+b1;c=c0+c1;g=c-t;u=q-s0-s1;cs=(c0,c1)
 for z in range(2):
  r=[0]+[mass(c0,cs[z],c1,cs[1^z],l) for l in range(1,c+1)]
  e=[0]+[mass(b0,cs[z],b1,cs[1^z],k) for k in range(1,min(b,c)+1)]
  for l in range(max(1,g+1),c+1):
   for k in range(max(1,g),min(b,c)+1):
    if 2*g*(l-g)<=k*l and k*r[l]+2*(l-g)*e[k]>k*l*p:return False
    if k>=2*g and g*(k+l)<=k*l and k*r[l]+2*l*e[k]>k*l*p:return False
  if 2*t-u>g:
   if r[1]+e[1]>p:return False
   for k in range(max(1,2*g),min(b,c)+1):
    if 2*e[k]>k*(p-r[1]):return False
 return True

def disjoint(b0,b1,c0,c1,s0,s1):
 return (max(K(b0,b0),K(b1,b1))+max(K(b0,c0),K(b1,c1))<=s0 and K(b0,b1)+max(K(b0,c1),K(b1,c0))<=s1)

def terminal(row):
 b,c,s,t,b0,b1,c0,c1,s0,s1=row
 B=(b0,b1);C=(c0,c1);S=(s0,s1);A=(b0+c0,b1+c1);U=(p-s0,p-s1)
 if disjoint(b0,b1,c0,c1,s0,s1):return 'D'
 h=s-b-c-t
 if h<0:return None
 lb=1
 for k in range(1,min(b,c)+1):
  M=0
  for z in range(2):
   R=mass(b0,B[z],b1,B[z^1],k);E=mass(b0,C[z],b1,C[z^1],k)
   M+=max(0,k*(R+E)-k*k*S[z])
  lb=max(lb,(M+b*c-1)//(b*c))
 for e in range(2):
  for l0 in range(min(b0,B[e])+1):
   for l1 in range(min(b1,B[e^1])+1):
    if l0+l1<lb:continue
    if e==0 and ((0<b0<p and l0==b0) or (0<b1<p and l1==b1)):continue
    z0=min(U[e],s0-max(K(A[0],l0),K(A[1],l1)))
    z1=min(U[e^1],s1-max(K(A[0],l1),K(A[1],l0)))
    if z0<0 or z1<0 or z0+z1<t:continue
    Z=(z0,z1)
    for pp0 in range(min(b0-l0,C[e])+1):
     w0=b0-l0-pp0
     for pp1 in range(min(b1-l1,C[e^1])+1):
      if not(pp0+pp1):continue
      w1=b1-l1-pp1
      if w0+w1>h:continue
      P=(pp0,pp1)
      for y0 in range(max(0,A[0]-A[e]-w0,t-c1),min(c0,t+h-w0-w1)+1):
       for y1 in range(max(0,A[1]-A[e^1]-w1,t-y0),min(c1,t+h-w0-w1-y0)+1):
        if any(P[i] and min(y0,Z[i])+min(y1,Z[i^1])<t for i in range(2)):continue
        if any(P[i]*t>G(P[i],y0,Z[i])+G(P[i],y1,Z[i^1]) for i in range(2)):continue
        return 'O'
 return None

def ambient():
 counts=Counter()
 for b in range(1,q):
  for c in range(2,q-b+1):
   for s in range(2*b+c-1,q):
    t=(num*s+den*b-1)//(den*b)
    if t>min(c-1,q-s):continue
    u=q-s
    if (kn(c,c)-1)*max(0,2*t-u)>c*(c-1):continue
    counts['cardinality']+=1
    for c0 in range((c+1)//2,min(c,p)+1):
     c1=c-c0
     for b0 in range(max(0,b+c1-p),min(b,p-c0)+1):
      b1=b-b0;a0,a1=b0+c0,b1+c1
      even=max(K(a0,b0),K(a1,b1));odd=max(K(a0,b1),K(a1,b0))
      for s0 in range(max(even,s-p),min(p,s-odd)+1):
       s1=s-s0;u0,u1=p-s0,p-s1
       if c0 and min(c0-1,u0)+min(c1,u1)<t:continue
       if c1 and min(c1-1,u0)+min(c0,u1)<t:continue
       if c0*t>G(c0,c0,u0)+G(c0,c1,u1):continue
       if c1*t>G(c1,c1,u0)+G(c0,c1,u1):continue
       counts['parity']+=1
       if t>s-b-c and not disjoint(b0,b1,c0,c1,s0,s1):continue
       counts['component']+=1
       if not mixed(b0,b1,c0,c1,s0,s1,t):continue
       counts['packing']+=1
       row=(b,c,s,t,b0,b1,c0,c1,s0,s1);kind=terminal(row)
       if kind:counts[kind]+=1;yield row
 print(dict(counts),file=sys.stderr)

def quotient():
 for b in range(1,p):
  for c in range(1,p+1-b):
   for s in range(2*b+c-1,p):
    t=(num*s+den*b-1)//(den*b)
    if t<=min(2*c-1,2*(p-s)):yield b,c,s,t,b,0,c,0,s,0

if __name__=='__main__':
 mode=sys.argv[4];assert mode in ('ambient','quotient')
 for row in ambient() if mode=='ambient' else quotient(): print(*row)
