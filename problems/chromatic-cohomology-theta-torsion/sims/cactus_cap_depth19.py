#!/usr/bin/env python3
"""Exact ungraded rational cap-depth diagnostic; only standard library.
The full local theorem is proved analytically in the companion manuscript.
Dimension recursion uses the integral path and support decomposition.
"""
from functools import lru_cache
from itertools import product
from collections import Counter

@lru_cache(None)
def pathfree(m,L):
 p=0
 for j in range(1,L):
  p=(m-1)*p+(m-2 if j%2 else 0)
 return p

def edge(m,p):
 out=Counter()
 for k,v in p.items():
  if k==m:out[m]+=(m-1)*v
  else:
   out[m]+=(k-1)*v;out[m-k]+=v
 return +out

def cap(p,a):
 out=Counter()
 if a:
  for k,v in p.items():out[min(k,a)]+=v
 return out

def hilb(p):return sum(k*v for k,v in p.items())

def path(m,L,p,free=True):
 out=edge(m,p) if L%2 else p.copy()
 if free:out[m]+=pathfree(m,L)*hilb(p)
 return +out

def proper(m,c):
 total=0;n=len(c)
 for o in range(n):
  closed=1;active=Counter()
  for i in list(range(o+1,n))+list(range(o)):
   prev=closed;closed=closed+hilb(active) if i>o else 0
   active=cap(edge(m,active),c[i]);active[c[i]]+=prev if c[i] else 0
  total+=closed+hilb(active)
 return total

@lru_cache(None)
def cf(m,cc):
 n=len(cc)
 if m==1 or 0 in cc:return 0
 if all(a==m for a in cc):
  return m*(m-1)*(pathfree(m,n-1)+(n%2==0))+(m-1)*(n%2)
 marks=[i for i,a in enumerate(cc) if a<m]
 if len(marks)==1:marks=sorted(marks+[next(i for i in range(n) if i not in marks)])
 c=tuple(cc[i] for i in marks);r=len(c)
 gaps=tuple((marks[(i+1)%r]-marks[i])%n for i in range(r))
 ans=0
 for cut in range(r):
  P=pathfree(m,gaps[cut]);
  if not P:continue
  cur=Counter({c[(cut+1)%r]:1})
  for step in range(1,r):
   j=(cut+step)%r
   cur=cap(path(m,gaps[j],cur,j>cut),c[(j+1)%r])
  ans+=P*hilb(cur)
 q=sum(L%2 for L in gaps)
 if q==0:res=(min(c),)
 else:
  first=next(i for i,L in enumerate(gaps) if L%2);cur=[];out=[]
  for j in range(1,r+1):
   i=(first+j)%r;cur.append(c[i])
   if gaps[i]%2:out.append(min(cur));cur=[]
  res=tuple(out)
 if q<=1:H=min(res)
 elif q==2:H=hilb(cap(edge(m,Counter({res[0]:1})),res[1]))
 elif m==2:H=1
 else:
  red=tuple(a-1 for a in res)
  H=proper(m-2,red)+cf(m-2,red)
 return ans+H

def intervals(m,children):
 H=[0]+[cf(m,(k,)+children) for k in range(1,m+1)];H.append(H[-1]);
 out={k:2*H[k]-H[k-1]-H[k+1] for k in range(1,m+1)}
 assert min(out.values())>=0,(m,children,out)
 return {k:v for k,v in out.items() if v}

def check():
 import random
 count=0
 def one(m,c):
  ds=[min(a,m-a) for a in c];D=max(ds)
  for k in intervals(m,c):
   d=min(k,m-k)
   if d>D:
    assert d==D+1 and (len(c)+1)%2==1 and sum(t==D for t in ds)>=2,(m,c,k)
 for m in range(2,9):
  for n in range(3,7):
   for children in product(range(1,m+1),repeat=n-1):
    one(m,children);count+=1
   cf.cache_clear()
   print('PASS',m,n,count,flush=True)
 rng=random.Random(191210)
 for i in range(500):
  m=rng.randrange(2,13);n=rng.randrange(3,15)
  c=tuple(rng.randrange(1,m+1) for _ in range(n-1))
  one(m,c);count+=1
  cf.cache_clear()
 print('TOTAL',count)
if __name__=='__main__':check()
