#!/usr/bin/env python3
"""Exact arithmetic verification of the periodic winding obstruction."""
from collections import defaultdict, Counter
from fractions import Fraction as Q
from pathlib import Path
import sys
f=(2,2,1,-1,-2,-1,-1,-1,-2,-1,1,2,2)
a,b=509,1483
S=(-5,-3,-1,1,3,5)
def conv(v):
 c=[0]*(len(v)+len(f)-1)
 for i,x in enumerate(v):
  for j,y in enumerate(f):c[i+j]+=x*y
 return sum(map(abs,c))
def solve(w):
 n=len(w);A=[[Q(0) for _ in range(n)]+[Q(w[i])] for i in range(n)]
 for i in range(n):
  for j,x in enumerate(f):A[i][(i+j)%n]+=x
 for i in range(n):
  j=next(j for j in range(i,n) if A[j][i]);A[i],A[j]=A[j],A[i]
  c=A[i][i];A[i]=[x/c for x in A[i]]
  for j in range(n):
   if j==i:continue
   c=A[j][i]
   if c:A[j]=[x-c*y for x,y in zip(A[j],A[i])]
 v=[r[-1] for r in A]
 assert all(sum(x*v[(i+j)%n] for j,x in enumerate(f))==w[i] for i in range(n))
 return v
def verify(path):
 C=defaultdict(list);count=0
 for line in Path(path).read_text().splitlines():
  n,*v=map(int,line.split());assert n==len(v)>0 and n<=47 and any(v)
  B=conv(v);assert B==conv(v[::-1]);C[n]+=[(tuple(v),B),(tuple(v[::-1]),B)];count+=1
 assert count==1936
 print('cuts',count)
 old={()}
 for n in range(1,48):
  new=set()
  for w in old:
   for s in S:
    z=w+(s,)
    if n>1 and z[1:] not in old:continue
    if any(b*abs(sum(i*j for i,j in zip(z,v)))>a*B for v,B in C[n]):continue
    new.add(z)
  if n>1:
   while True:
    P={w[:-1] for w in new};R={w[1:] for w in new};core={w for w in new if w[:-1] in R and w[1:] in P}
    if core==new:break
    new=core
  old=new;print(n,len(old),flush=True)
 assert len(old)==228
 P={w[:-1]:w[1:] for w in old};assert len(P)==len(old) and set(P)==set(P.values())
 seen=set();cycles=[]
 for start in sorted(P):
  if start in seen:continue
  q=start;w=[]
  while q not in seen:
   seen.add(q);w.append(q[0]);q=P[q]
  assert q==start
  v=solve(w);m=max(map(abs,v));cycles.append((len(w),m))
  print('period',len(w),'norm',m,'word',w)
 assert Counter(cycles)==Counter({(26,Q(43449,117157)):2,(30,Q(37,77)):1,(26,Q(535,1483)):1,(26,Q(509,1483)):1,(44,Q(2643,6073)):1,(25,Q(22531,56981)):2})
 t=[-415,-509,209,-263,209,-509,-415,-399,271,363,-363,-271,399,415,509,-209,263,-209,509,415,399,-271,-363,363,271,-399]
 assert max(map(abs,t))==509 and all(sum(x*t[(i+j)%26] for j,x in enumerate(f))%1483==0 and (sum(x*t[(i+j)%26] for j,x in enumerate(f))//1483)%2 for i in range(26))
 print('EXACT OPTIMUM',Q(2)/(1-min(m for _,m in cycles)))
if __name__=='__main__':verify(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_suffix('.cuts.txt'))
