#!/usr/bin/env python3
"""Finite regression for A39's exact torsion-free inverse classification."""
from itertools import combinations

def add(A,B):return {a+b for a in A for b in B}
def identities(A,n):
 B={sum(t) for t in combinations(A,2)}
 D={sum(t) for t in combinations(A,3)}
 m=n//2
 M={0}
 for j in range(m-1):M=add(M,B)
 N=add(M,B)
 return (N,N) if n%2==0 else (add(N,A),add(M,D))
def literal(A,n):
 states={(x,x,x) for x in A}
 for _ in range(n-1):states={(f,y,s+y) for f,x,s in states for y in A if x!=y}
 return {s for f,x,s in states},{s for f,x,s in states if f!=x}
def is_ap(A):return len({y-x for x,y in zip(A,A[1:])})<=1
def equality_cases(A,n):
 k=len(A);ap=is_ap(A)
 if n==2:
  eq=ap or k==3 or (k==4 and A[0]+A[3]==A[1]+A[2]);return eq,eq
 return ap,ap or (n,k) in {(3,3),(3,4),(5,3)}
def check(A,n):
 k=len(A);L,C=identities(A,n)
 loL=n*(k-2)+1+n%2;loC=n*(k-2)+(1 if n%2==0 else -2)
 assert len(L)>=loL and len(C)>=loC,(A,n)
 assert (len(L)==loL,len(C)==loC)==equality_cases(A,n),(A,n,len(L),len(C))
 return L,C
if __name__=='__main__':
 cnt=lit=0
 for k in range(3,9):
  for A in combinations(range(11),k):
   for n in range(2,13):
    LC=check(A,n);cnt+=1
    if A[-1]<7 and k<=5 and n<=9:
     assert LC==literal(A,n),(A,n);lit+=1
 print('inverse classification profiles:',cnt,'literal word DP crosschecks:',lit)
 for A in [(0,1,3),(0,1,3,7)]:
  print('non-AP published inverse exception:',A,sorted(check(A,3)[1]))
