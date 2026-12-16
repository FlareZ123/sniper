#!/usr/bin/env python3
"""Literal even orbit, sparse-long capacity, and fixed-positive-set root quotient checks."""
from collections import Counter,defaultdict
from itertools import product
from math import factorial
import sys

def carries(c):
 q=0;Q=[]
 for x in c+(0,)*(sum(c)+1):
  q=max(0,q+x-1);Q.append(q)
 return Q

def adjacent(c,S=None):
 pairs=[];i=0
 while i+1<len(c):
  if c[i]==c[i+1]==2 and (S is None or i not in S and i+1 not in S):
   pairs.append((i,i+1));i+=2
  else:i+=1
 return pairs

def check(c):
 Q=carries(c);t=c.count(2);u=sum(x==1 and Q[j]>0 and Q[j]%2==0 for j,x in enumerate(c));a=sum(x==1 and Q[j]==0 for j,x in enumerate(c))
 pairs=adjacent(c);rename={b:a for a,b in pairs}
 blocks=[]
 for j,x in enumerate(c):
  if x==2:
   if not blocks or j-blocks[-1][-1]>2:blocks.append([])
   blocks[-1].append(j)
 fibers=Counter();orbits=Counter();conditional=Counter();hist=short=0
 def walk(s,w,E):
  nonlocal hist,short
  if not any(s):
   hist+=1;fibers[w]+=1
   skel=tuple(j for j,d in E if d%2==0);key=tuple(rename.get(j,j) for j in skel);orbits[w,key]+=1
   if all(d%2 or d<=2 for d in w):
    short+=1;B=frozenset(j for j,d in E if d==2 and c[j]==2);conditional[w,B]+=1
   return
  qs=carries(s);m=max((i for i,x in enumerate(s) if x==1),default=-1)
  for j,x in enumerate(s):
   if not ((x==1 and j==m)or(x==2 and j>m)):continue
   b=j
   while qs[b]>0:b+=1
   d=b-j;walk(s[:j]+(x-1,)+s[j+1:],w+(d,),E+((j,d),))
 walk(c,(),())
 shortOrbits=0
 for (w,k),v in orbits.items():
  J=sum(d>=4 and d%2==0 for d in w)
  assert v<=2**min(J,len(pairs))
  if J==0:assert v==1;shortOrbits+=1
 for (w,B),v in conditional.items():
  z=t-len(B)+a;b=len(B)+u;D=factorial(u)*factorial(a)*2**len(adjacent(c,B))
  for block in blocks:D*=factorial(sum(j in B for j in block))
  assert v*D<=factorial(z)*factorial(b)
 return hist,len(fibers),len(orbits),short,shortOrbits,len(conditional)

def main():
 lim=int(sys.argv[1]) if len(sys.argv)>1 else 7
 tot=[0]*6
 for n in range(lim+1):
  cur=[0]*6
  for c in product(range(3),repeat=n):cur=[x+y for x,y in zip(cur,check(c))]
  tot=[x+y for x,y in zip(tot,cur)];print(n,*cur,flush=True)
 print('TOTAL histories fibers even_orbits short_histories short_orbits fixed_B:',*tot)
if __name__=='__main__':main()
