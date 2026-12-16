#!/usr/bin/env python3
"""Exact small-spider fiber diagnostics and explicit positive-weight obstructions."""
from collections import defaultdict

def parts(n,m=1):
 if n==0:yield ()
 for x in range(m,n+1):
  for p in parts(n-x,x):yield (x,)+p

def neighborhoods(ls):
 n=1+sum(ls);g=[1<<i for i in range(n)];v=1;legs=[]
 for L in ls:
  u=0;leg=[]
  for _ in range(L):g[u]|=1<<v;g[v]|=1<<u;u=v;leg.append(v);v+=1
  legs.append(leg)
 return n,g,legs

def omission_sets(n,g):return [x for x in range(1<<n) if all(x&v!=v for v in g)]

def check_fibers(n,g):
 A=omission_sets(n,g); C=defaultdict(lambda:[0,0]);ct=0
 for i,x in enumerate(A):
  a=x.bit_count()
  for y in A[i:]:
   b=y.bit_count();d=abs(a-b)
   if d not in (0,2):continue
   key=(x&y,x^y)
   C[key][d//2]+=1 if x==y or d==2 else 2
   ct+=1
 return not any(x<y for x,y in C.values()),len(C),ct

def obstruction(ls,legs):
 active=[i for i,L in enumerate(ls) if L!=2]
 if len(active)>=3:
  I={legs[i][1] for i in active[:3] if ls[i]>=3};D={0}|{legs[i][0] for i in active[:3]}
 elif len(active)==2 and all(ls[i]>=3 for i in active) and len(ls)>=3:
  short=next(i for i,L in enumerate(ls) if L==2)
  I={legs[i][0] for i in range(len(ls)) if i!=short};D={0,legs[short][0]}|{legs[i][1] for i in active}
 else:return None
 return I,D

def check_obstruction(n,g,I,D):
 I0=sum(1<<i for i in I);Dm=sum(1<<i for i in D); C=set(range(n))-I-D
 for x in range(1<<n):
  if x&~Dm:continue
  ok=all((x|I0)&v!=v for v in g)
  assert ok==(not(x&1) or x==1),(g,I,D,x)
 M=64*(1<<n); w=[M*M if i in I else 7*M if i==0 else M if i in D else 1 for i in range(n)]
 p=[0]*(n+1)
 for x in omission_sets(n,g):
  z=1
  for i in range(n):
   if x>>i&1:z*=w[i]
  p[x.bit_count()]+=z
 j=len(I)+2;assert p[j]**2<p[j-1]*p[j+1]

def main():
 instances=good=bad=fibers=pairs=0
 for N in range(1,11):
  for ls in parts(N):
   n,g,legs=neighborhoods(ls); ob=obstruction(ls,legs);want=ob is None
   got,a,b=check_fibers(n,g);assert got==want,(ls,got,want)
   if ob:check_obstruction(n,g,*ob);bad+=1
   else:good+=1
   instances+=1;fibers+=a;pairs+=b
 print('spiders, weighted LC, weighted counterexamples, fibers, unordered pairs:',instances,good,bad,fibers,pairs)
if __name__=='__main__':main()
