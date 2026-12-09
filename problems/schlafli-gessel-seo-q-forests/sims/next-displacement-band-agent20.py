#!/usr/bin/env python3
"""Exact diagnostics for the two leading displacement bands of the A=0 kernel.
Uses polynomial arithmetic in q=1+r (truncated only at the declared degree).
The proof, not this finite replay, covers all orders and gaps.
"""
from collections import defaultdict
from itertools import combinations
from math import comb
from functools import lru_cache
import random
R=12
# univariate polynomials in r, represented as tuples with zero extension
zero=(); one=(1,)
def trim(a):
 a=list(a)
 while a and not a[-1]: a.pop()
 return tuple(a)
def add(a,b,sgn=1):return trim([(a[i] if i<len(a) else 0)+sgn*(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))])
def mul(a,b):
 if not a or not b:return zero
 c=[0]*min(R+1,len(a)+len(b)-1)
 for i,v in enumerate(a):
  for j,w in enumerate(b[:len(c)-i]):c[i+j]+=v*w
 return trim(c)
def prod(*aa):
 c=one
 for a in aa:c=mul(c,a)
 return c
@lru_cache(None)
def qpow(n):return tuple(comb(n,k) for k in range(min(n,R)+1))
@lru_cache(None)
def qint(n):
 c=zero
 for h in range(n):c=add(c,qpow(h))
 return c
@lru_cache(None)
def qbin(n,k):
 if k<0 or k>n:return zero
 if k in (0,n):return one
 return add(qbin(n-1,k),mul(qpow(n-k),qbin(n-1,k-1)))
@lru_cache(None)
def direct(u,v):
 d=v-u
 if not 0<=d<=u:return zero,zero
 p=mul(qpow(d*(d-1)//2),qbin(u,d))
 if d==u:return p,zero
 A=add(mul(qint(u-d),add(qpow(v),qpow(u-1))),(u-d,),-1)
 return p,mul(p,A)
@lru_cache(None)
def path(u,v):
 # Paths in columns -u,...,0, height starts 0.
 # Each edge with rise 1 may carry either of the two marks.
 states={0:(one,zero)}
 for h in range(u-1,-1,-1):
  nexts={}
  for y,(a,b) in states.items():
   mark=add(qpow(2*h+y+1),one,-1)
   if y==0:mark=add(mark,mul(qpow(h),qint(h+1)))
   for step,w,c in ((1,one,mark),(2,qpow(h),zero)):
    A,B=nexts.get(y+step,(zero,zero))
    nexts[y+step]=(add(A,mul(a,w)),add(B,mul(w,add(b,mul(a,c)))))
  states=nexts
 return states.get(v,(zero,zero))
def mulpair(a,b):return mul(a[0],b[0]),add(mul(a[0],b[1]),mul(a[1],b[0]))
def addpair(a,b,sgn=1):return add(a[0],b[0],sgn),add(a[1],b[1],sgn)
@lru_cache(None)
def det(I,J):
 if not I:return one,zero
 if len(I)==1:return path(I[0],J[0])
 out=(zero,zero)
 for j,v in enumerate(J):
  a=path(I[0],v)
  if a[0] or a[1]:out=addpair(out,mulpair(a,det(I[1:],J[:j]+J[j+1:])),(-1)**j)
 return out
def main():
 count=0
 for u in range(25):
  for v in range(2*u+3):
   assert path(u,v)==direct(u,v),(u,v,path(u,v),direct(u,v))
   count+=1
 print('entry mark identities',count)
 rng=random.Random(222724)
 counts=[]
 for m in range(2,9):
  checked=0
  for _ in range(350):
   I=tuple(sorted(rng.sample(range(1,21),m)))
   # Select monotone feasible endpoints, rejecting collisions.
   J=tuple(sorted(rng.randint(u,2*u) for u in I))
   if len(set(J))!=m or not all(u<=v<=2*u for u,v in zip(I,J)):continue
   d=det(I,J)
   assert all(x>=0 for p in d for x in p),(I,J,d)
   checked+=1
  counts.append(checked)
 print('arbitrary minor mark diagnostics by order 2..8',counts,'total',sum(counts))
if __name__=='__main__':main()
