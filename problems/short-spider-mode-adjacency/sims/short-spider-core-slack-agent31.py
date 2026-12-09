#!/usr/bin/env python3
"""Finite exact certificates for the short-spider hub correction argument."""
def mul(A,B):
 p=[0]*(len(A)+len(B)-1)
 for i,a in enumerate(A):
  for j,b in enumerate(B):p[i+j]+=a*b
 return p

def at(p,i):return p[i] if 0<=i<len(p) else 0

def add(A,B):return [at(A,i)+at(B,i) for i in range(max(len(A),len(B)))]

A=B=[1];nrows=0
for c in range(1024):
 V=[0]+B;P=add(A,V);S=add(mul(A,[1,1]),V);T=mul(P,[1,2])
 for i in range(2*c+1):
  delta=at(A,i)**2-at(A,i-1)*at(A,i+1)
  D1=at(S,i)*at(P,i)-at(S,i+1)*at(P,i-1)
  D2=at(S,i)*at(T,i+1)-at(S,i+1)*at(T,i)
  DP=at(P,i)**2-at(P,i-1)*at(P,i+1)
  assert 4*min(D1,D2,DP)>=delta and at(P,i)<=3*at(A,i),(c,i)
  nrows+=1
 A=mul(A,[1,3,2]);B=mul(B,[1,3,1])
print('core slack rows c=0..1023:',nrows)
