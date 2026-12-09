#!/usr/bin/env python3
"""Finite exact certificates for all a=0 boundary comparisons b+c<48."""
from functools import lru_cache

def mul(A,B):
 p=[0]*(len(A)+len(B)-1)
 for i,a in enumerate(A):
  for j,b in enumerate(B):p[i+j]+=a*b
 return tuple(p)
def at(p,i):return p[i] if 0<=i<len(p) else 0
def add(A,B):return tuple(at(A,i)+at(B,i) for i in range(max(len(A),len(B))))
@lru_cache(None)
def power(P,n):
 return (1,) if n==0 else mul(P,power(P,n-1))
def trim(P):
 P=list(P)
 while P and not P[-1]:P.pop()
 assert P and all(v>0 for v in P)
 return tuple(P)
@lru_cache(None)
def R(a,b,c):
 C=(1,1);G=(1,2);A=(1,3,2);B=(1,3,1)
 P=mul(power(G,b),add(mul(power(C,a),power(A,c)),(0,)+power(B,c)))
 if a==0:
  Q=(0,)*(b+c+1)+power(C,c)
  P=add(P,tuple(-v for v in Q))
 return trim(P)
def lr(A,B):
 sa=next(i for i,v in enumerate(A) if v)
 sb=next(i for i,v in enumerate(B) if v)
 assert all(v>0 for v in A[sa:]) and all(v>0 for v in B[sb:])
 return sa<=sb and len(A)<=len(B) and all(at(A,i)*at(B,i+1)>=at(A,i+1)*at(B,i) for i in range(max(len(A),len(B))))
def maxmode(P):return max(i for i,v in enumerate(P) if v==max(P))
def main():
 n=0
 for d in range(48):
  for b in range(d+1):
   c=d-b
   pairs=[(R(1,b,c),R(0,b,c))]
   if b:pairs.append((R(0,b,c),R(1,b-1,c)))
   if c:pairs.append((R(0,b,c),R(0,b+1,c-1)))
   for S,T in pairs:
    assert lr(T,S) and lr(S,(0,)+T),(b,c,S,T)
    assert 0<=maxmode(S)-maxmode(T)<=1
    n+=1
 print('boundary LR sandwiches b+c<48:',n)
 n=0
 for a,dmax in [(2,5),(3,8)]:
  for d in range(dmax):
   S=R(a,d+1,0);T=R(a+1,d,0)
   assert 0<=maxmode(S)-maxmode(T)<=1,(a,d)
   n+=1
 print('largest-mode exceptional c=0 cases:',n)
if __name__=='__main__':main()
