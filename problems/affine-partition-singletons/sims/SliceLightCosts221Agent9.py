#!/usr/bin/env python3
"""Exact leading coefficient and row-cost test. Usage: python script.py 12|13 >cases.txt
Surviving cases printed as t h z... heavy-indices..., diagnostics on stderr."""
from itertools import combinations,product
import sys
from functools import lru_cache
from math import prod
p=17
def orbits(n):
 seen=set()
 for z in combinations(range(p),n):
  if z in seen:continue
  for a in range(1,p):
   for b in range(p):seen.add(tuple(sorted((a*x+b)%p for x in z)))
  yield z
def weights(z):return [pow(prod((x-y)%p for y in z if y!=x)%p,-1,p) for x in z]
def vectors(z,light):
 w=weights(z);t=len(z);D={0:0,1:8,16:8,9:36,8:36};ss=set();k=t-8
 assert len(light)>=k
 a=light[:k]
 M=[[w[i]*pow(w[j],-1,p)*prod((z[i]-z[h])*pow((z[j]-z[h])%p,-1,p) for h in a if h!=j)%p for j in a] for i in light]
 for c in product(D,repeat=k):
  if not any(c):continue
  v=[]
  for row in M:
   x=sum(a*b for a,b in zip(row,c))%p
   if x not in D:break
   v.append(D[x])
  else:ss.add(tuple(v))
 return sorted(ss)
def feasible(vs,l):
 if not vs:return False
 @lru_cache(None)
 def rec(i,left,s):
  if i==len(vs):return all(x==136 for x in s)
  v=vs[i]
  mx=min([left]+[(136-x)//y for x,y in zip(s,v) if y])
  for m in range(mx+1):
   if rec(i+1,left-m,tuple(x+m*y for x,y in zip(s,v))):return True
  return False
 return rec(0,18,(0,)*l)
if __name__=='__main__':
 k=int(sys.argv[1]);assert k in (12,13)
 for t in range(9,k+1):
  for h in ([0] if t==k else range(1,k-t+1)):
   n=cnt=bad=mx=0
   for z in orbits(t):
    for heavy in combinations(range(t),h):
     n+=1;light=tuple(i for i in range(t) if i not in heavy);vs=vectors(z,light);mx=max(mx,len(vs))
     if feasible(vs,len(light)):
      cnt+=1;uniform=all(len(set(v))==1 and v[0] in(8,36) for v in vs)
      bad+=not uniform
      print(t,h,*z,*heavy)
   print(t,h,n,cnt,'nonuniform',bad,'maxvec',mx,flush=True,file=sys.stderr)
   assert bad==0
   if t>=11:assert cnt==0
