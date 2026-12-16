#!/usr/bin/env python3
"""Explicit witnesses with maximum-clique-ending defect caps 3 and 4."""
from itertools import combinations
DATA=[(3,13,[520,478,6145,447,383,255],[32,56,0,50,42,27],[(295936,1),(401920,5),(278817,8),(459136,1),(475550,2),(459200,1)],37),(4,13,[4368,2072,607,831,2863,4847,383],[96,68,50,112,108,93,59],[(917504,1),(819200,1),(1015808,1),(821248,1),(935936,7),(823312,4),(983887,1)],36)]
def graph(r,cm,em,att):
 q=len(cm);assert len(em)==q;n=r+q+sum(k for a,k in att);A=[0]*n
 def edge(i,j):A[i]|=1<<j;A[j]|=1<<i
 for i,j in combinations(range(r),2):edge(i,j)
 for i in range(q):
  assert not(em[i]>>i&1)
  for j in range(i):
   assert (em[i]>>j&1)==(em[j]>>i&1)
   if em[i]>>j&1:edge(r+i,r+j)
  for j in range(r):
   if cm[i]>>j&1:edge(r+i,j)
 i=r+q
 for mask,k in att:
  assert 0<=mask<1<<(r+q)
  for _ in range(k):
   for j in range(r+q):
    if mask>>j&1:edge(i,j)
   i+=1
 return A

def check(m,r,cm,em,att,N):
 A=graph(r,cm,em,att);n=len(A);assert n==N
 order=list(range(r+len(cm),n))+list(range(r,r+len(cm)))+list(range(r));later=(1<<n)-1;defects=[]
 for i in order:
  later^=1<<i;S=A[i]&later;w=[j for j in range(n) if S>>j&1];defects.append(sum(not(A[j]>>k&1) for j,k in combinations(w,2)))
 assert max(defects)<=m
 C=[0]*(n+1)
 def rec(S,k):
  C[k]+=1
  while S:
   b=S&-S;S-=b;v=b.bit_length()-1;rec(S&A[v],k+1)
 rec((1<<n)-1,0);assert C[r]>0 and not any(C[r+1:]);Q=C[:];print('WITNESS',n,'cap',max(defects),'clique coefficients',C[:r+1])
 for j in range(n,3,-1):c=Q[j];Q[j]=0;Q[j-2]-=3*c;Q[j-4]-=c
 assert not any(Q)
 print('PASS',n,'defects',defects[:n-r])
if __name__=='__main__':
 for data in DATA:check(*data)
 check(4,13,[2192,1152,3073,1263,1247,2239,1151],[68,52,67,112,106,90,61],[(823296,1),(958464,2),(952320,1),(835584,2),(934912,1),(837632,6),(919719,1),(984239,1)],35)
