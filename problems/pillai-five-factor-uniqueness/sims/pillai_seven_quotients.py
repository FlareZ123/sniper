#!/usr/bin/env python3
from math import gcd,prod
from collections import Counter
from bisect import bisect_left,bisect_right
from time import perf_counter
from pillai_six_exact import prime_sieve,factors,lucas,prime,divisors
import sys
CAP=1000000; MAX_TASK=100000
P=prime_sieve(CAP)
class Limit(Exception):pass

def search(c):
 stats=Counter(); records=[]; maxcap=0
 def dfs(A,B,r,ps,lo):
  nonlocal maxcap
  stats[r]+=1
  if stats[r]>1000000:raise Limit('nodes')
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
  if got<r:raise Limit('lookahead')
  if B*R>=c*A*Q:return
  if r==2:
   K=4*B*B-D*(B+1)
   if K>0:
    records.append((ps,A,B,D,K))
    if len(records)>MAX_TASK:raise Limit('records')
   return
  low=max(first,(2**(r-1)*B)//D+1)
  high=(r*2**(r-1)*B-1)//D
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
  start=bisect_left(P,low,lo);end=bisect_right(P,high,start)
  for i in range(start,end):
   q=P[i]
   if B%q==0 or gcd(A*c,2*q-1)>1:continue
   dfs(A*q,B*(2*q-1),r-1,ps+(q,),i+1)
 try:dfs(1,1,7,(),0)
 except Limit as e:return None,stats,str(e),maxcap
 return records,stats,None,maxcap

def solve(c,rs):
 count=Counter();hits=[]
 for ps,A,B,D,K in rs:
  f=factors(K);assert all(lucas(p) for p in f)
  for u in divisors(f):
   if u*u>=K:continue
   count['pairs']+=1
   x,rx=divmod(u+2*B,D);y,ry=divmod(K//u+2*B,D)
   if rx or ry or x<=ps[-1]:continue
   count['integral']+=1
   if not prime(x) or not prime(y):continue
   pp=ps+(x,y);n=prod(pp)
   assert prod(2*p-1 for p in pp)+1==c*n
   hits.append((n,pp,c));print('HIT',hits[-1],flush=True)
 return count,hits
if __name__=='__main__':
 for c in range(int(sys.argv[1]),int(sys.argv[2])+1,2):
  t=perf_counter();rs,stats,err,mx=search(c)
  if err:print('SKIP',c,'reason',err,'stats',dict(stats),'sec',perf_counter()-t,flush=True);continue
  print('READY',c,'tasks',len(rs),'maxcap',mx,'stats',dict(stats),'sec',perf_counter()-t,flush=True)
  if len(rs)>int(sys.argv[3]):continue
  count,hits=solve(c,rs)
  print('COMPLETE',c,'tasks',len(rs),'counts',dict(count),'hits',hits,'sec',perf_counter()-t,flush=True)
