from stars import Problem
from pairfilter import compat
from refine import kneed
from fractions import Fraction as F
from collections import Counter
from functools import lru_cache

def covers(P,types,callback=None,limit=None):
 stats=Counter();seen=set();out=[];N=len(types)
 by_i=[[] for i in range(6)]
 for k,z in enumerate(types):
  for i,t in enumerate(z[1]):
   if t:by_i[i].append(k)
 @lru_cache(None)
 def allowed(i,j,k):return compat(P,types[j],types[k],i)
 best=[[F(0)]*(t+1) for t in P.t]
 for i,t in enumerate(P.t):
  for k in range(1,t+1):
   best[i][k]=max((types[j][4][i]+best[i][k-types[j][1][i]] for j in by_i[i] if types[j][1][i]<=k),default=F(-100))
 def walk(sel,rem,caps,lo,hi,pivot,start):
  if limit is not None and stats['leaf']>=limit:return
  if not any(rem):
   key=tuple(sorted(sel))
   if key in seen:return
   seen.add(key);stats['leaf']+=1
   if callback is None or callback(P,[types[k] for k in key],(lo,hi)):out.append(key);stats['pass']+=1
   return
  for i in range(6):
   kn=kneed(P.R[i],P.c[i],P.C,lo)
   if kn is None or caps[i]+best[i][rem[i]]+P.D[i]<=kn and lo==0 or kn is not None and caps[i]+best[i][rem[i]]+P.D[i]<kn:return
  i=next(i for i,t in enumerate(rem) if t)
  if i!=pivot:start=0
  for j in by_i[i]:
   if j<start:continue
   z=types[j];r,n,lab,sig,cap,iv,gz=z
   if any(x>y for x,y in zip(n,rem)):continue
   lo2=max(lo,iv[0]);hi2=min(hi,iv[1])
   if hi2<=0 or hi2<lo2:continue
   ok=True
   for k in range(6):
    if n[k] and P.b[k]==3 and P.t[k]==2 and rem[k]==1:
     old=next(t for t in sel if types[t][1][k])
     if not allowed(k,old,j):ok=False;break
   if not ok:continue
   walk(sel+[j],tuple(x-y for x,y in zip(rem,n)),tuple(x+y for x,y in zip(caps,cap)),lo2,hi2,i,j)
 walk([],P.t,(F(0),)*6,F(0),P.ehi,-1,0)
 return out,stats
