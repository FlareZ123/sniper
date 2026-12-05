from math import gcd
from bisect import bisect_left,bisect_right
from collections import Counter
from time import perf_counter
from pillai_seven_quotients import P,solve,Limit
import sys
CAP=1000000; MAX_TASK=100000

def split(c):
 shards=[]
 def dfs(A,B,r,ps,lo):
  if ps and ps[0]>2 and c%8!=2:return
  if ps and c%3==0 and ps[0]!=3:return
  if gcd(c,B)>1:return
  D=2**r*B-c*A
  if D<=0:return
  Q=R=1;got=0;first=None
  for q in P[lo:lo+500]:
   if B%q==0 or gcd(A*c,2*q-1)>1:continue
   if first is None:first=q
   Q*=q;R*=2*q-1;got+=1
   if got==r:break
  assert got==r
  if B*R>=c*A*Q:return
  if len(ps)==2:
   shards.append((A,B,r,ps,lo));return
  low=max(first,(2**(r-1)*B)//D+1);high=(r*2**(r-1)*B-1)//D
  if low>high:return
  def ok(q):return B*(2*q-1)**r<c*A*q**r
  if not ok(low):return
  a,b=low,high+1
  while a+1<b:
   m=(a+b)//2
   if ok(m):a=m
   else:b=m
  high=a;assert high<=CAP
  for i in range(bisect_left(P,low,lo),bisect_right(P,high)):
   q=P[i]
   if B%q==0 or gcd(A*c,2*q-1)>1:continue
   dfs(A*q,B*(2*q-1),r-1,ps+(q,),i+1)
 dfs(1,1,7,(),0);return shards

def search(c,initial):
 stats=Counter();records=[];maxcap=0
 def dfs(A,B,r,ps,lo):
  nonlocal maxcap
  stats[r]+=1
  if stats[r]>1000000:raise Limit('nodes')
  D=2**r*B-c*A
  if D<=0:return
  Q=R=1;got=0;first=None
  for q in P[lo:lo+500]:
   if B%q==0 or gcd(A*c,2*q-1)>1:continue
   if first is None:first=q
   Q*=q;R*=2*q-1;got+=1
   if got==r:break
  if got<r:raise Limit('lookahead')
  if B*R>=c*A*Q:return
  if r==2:
   K=4*B*B-D*(B+1)
   if K>0:
    records.append((ps,A,B,D,K))
    if len(records)>MAX_TASK:raise Limit('records')
   return
  low=max(first,(2**(r-1)*B)//D+1);high=(r*2**(r-1)*B-1)//D
  if low>high:return
  def ok(q):return B*(2*q-1)**r<c*A*q**r
  if not ok(low):return
  a,b=low,high+1
  while a+1<b:
   m=(a+b)//2
   if ok(m):a=m
   else:b=m
  high=a;maxcap=max(maxcap,high)
  if high>CAP:raise Limit(('cap',high,ps))
  for i in range(bisect_left(P,low,lo),bisect_right(P,high)):
   q=P[i]
   if B%q==0 or gcd(A*c,2*q-1)>1:continue
   dfs(A*q,B*(2*q-1),r-1,ps+(q,),i+1)
 try:dfs(*initial)
 except Limit as e:return None,stats,str(e),maxcap
 return records,stats,None,maxcap

if __name__=='__main__':
 for c in (86,88,92,94,106,122):
  ss=split(c);print('SHARDS',c,len(ss),[s[3] for s in ss],flush=True)
  for s in ss:
   t=perf_counter();rs,stats,err,mx=search(c,s)
   if err:print('SKIP',c,s[3],err,flush=True);continue
   print('READY',c,s[3],len(rs),mx,flush=True)
   if len(rs)>int(sys.argv[1]):continue
   counts,hits=solve(c,rs)
   print('COMPLETE',c,s[3],len(rs),dict(counts),hits,'sec',perf_counter()-t,flush=True)
