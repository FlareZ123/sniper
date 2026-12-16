from functools import lru_cache
from collections import Counter

def realize(d):
 n=len(d); D=tuple(Counter(d)[i] for i in range(n))
 @lru_cache(None)
 def opts(mask):
  p=[i for i in range(n) if mask>>i&1];s=len(p);r=[]
  def go(t,rem,ls):
   if t==s:
    r.append((tuple(rem),tuple(ls)));return
   for a in range(1,s-t+1):
    ds=[p[k]+s-a-2*t for k in range(t,t+a)]
    rem1=list(rem)
    for x in ds:
     rem1[x]-=1
    if min(rem1)>=0:go(t+a,rem1,ls+[a])
  go(0,D,[]);return r
 @lru_cache(None)
 def f(mask,rem):
  if not mask:return () if not any(rem) else None
  b=mask&-mask;m=mask^b;sub=m
  while 1:
   q=sub|b
   for rr,ls in opts(q):
    v=tuple(rem[i]-D[i]+rr[i] for i in range(n))
    if min(v)>=0:
     t=f(mask^q,v)
     if t is not None:return ((q,ls),)+t
   if not sub:break
   sub=(sub-1)&m
  return None
 t=f((1<<n)-1,D)
 if t is not None:
  ans=[([i for i in range(n) if q>>i&1],ls) for q,ls in t]
  A=[];B=[]
  for p,ls in ans:
   t=0
   for a in ls:A+=p[t:t+a];t+=a
  for p,ls in reversed(ans):
   t=0
   for a in ls:B+=p[t:t+a][::-1];t+=a
  C=list(range(n-1,-1,-1)); ranks=[{x:i for i,x in enumerate(z)} for z in (A,B,C)]
  wins=[0]*n
  for i in range(n):
   for j in range(i+1,n):
    v=sum(r[i]<r[j] for r in ranks);assert v in (1,2)
    wins[i if v==2 else j]+=1
  assert sorted(wins)==sorted(d)
  return ans

if __name__=='__main__':
 import sys
 for l in sys.stdin:
  d=tuple(map(int,l.split(',')));print(d,realize(d),flush=True)
