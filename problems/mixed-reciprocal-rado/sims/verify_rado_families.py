#!/usr/bin/env python3
"""Exact certificates for fixed reciprocal arities; no SAT solver needed."""
from fractions import Fraction as F
from functools import lru_cache
from math import gcd
import sys,time

@lru_cache(None)
def residuals(l,a):
 out=[]
 for y in range(1,a):
  def gen(r,lo,xs):
   t=l-len(xs)
   out.append((y,xs,r,F(t)/r))
   if t==1:return
   for x in range(lo,a):
    z=r-F(1,x)
    if z>0:gen(z,x,xs+(x,))
  gen(F(1,y),y+1,())
 return tuple(out)

@lru_cache(None)
def means(l,a):return tuple(sorted(set(m for _,_,_,m in residuals(l,a))))

def special_19_9():
 # Red [5,94] except 6, plus 96. Every blue input > its target.
 # Small blue set is {1,2,3,4,6}; all other blue values >=95, excluding 96.
 small=(1,2,3,4,6); N=854; l=9
 cases=set()
 for y in small:
  def gen(r,lo,j):
   t=l-j
   if t==0:assert r>0;return
   if r>0 and F(t,95)>=r:cases.add((t,r))
   if t==1:return
   for x in small:
    if x>=lo and r>F(1,x):gen(r-F(1,x),x,j+1)
    if x>=lo and r==F(1,x) and t==1:raise AssertionError
  gen(F(1,y),y+1,0)
 assert cases=={(8,F(1,12))},cases
 def possible(r,t,lo):
  if t==0:return r==0
  if r<=0 or r>F(t,lo) or r<F(t,N):return False
  if t==1:
   x=1/r;return x.denominator==1 and lo<=x<=N
  return any(possible(r-F(1,x),t-1,x) for x in range(max(lo,int(1/r)+1),min(N,int(t/r))+1))
 assert all(not possible(F(1,12)-F(m,95),8-m,97) for m in range(9))
 return 5

def amax(k,l):
 if (k,l)==(19,9):return special_19_9()
 for a in range(l,0,-1):
  if all(not(k*a<=m<=k*l*a-1) for m in means(l,a)):return a
 raise AssertionError

def pairs(N,l):return {(1<<i)|(1<<(l*i)) for i in range(1,N//l+1)}

def extra_edges(N,l,b,two=False):
 es=pairs(N,l)
 for y,xs,r,M in residuals(l,b):
  mask=1<<y
  for x in xs:mask|=1<<x
  if M.denominator==1 and y<M<=N:es.add(mask|1<<int(M))
  t=l-len(xs)
  if not two or t<2:continue
  # X <= M <= Y, and X > m/r is necessary for positive residual.
  for m in range(1,t):
   for x in range(max(b,y+1,int(m/r)+1),min(N,int(M))+1):
    z=F(t-m)/(r-F(m,x))
    if z.denominator==1 and x<=z<=N:es.add(mask|1<<x|1<<int(z))
 return es

def close(N,k,es,a):
 es=sorted(es,key=lambda m:(m.bit_count(),m)); mask=(1<<(N+1))-2
 R=1<<a;B=(1<<a)-2
 def bits(x):
  while x:
   v=x&-x;yield v.bit_length()-1;x^=v
 rounds=0
 while True:
  old=R,B; rounds+=1
  for e in es:
   if e&R:continue
   u=e&~B
   if not u:return True,rounds
   if u&(u-1)==0:R|=u
  if R&B:return True,rounds
  rs=list(bits(R)); sums=[1]
  # At most k exact red summands, with repetitions. Discard out-of-range values.
  for _ in range(k):
   v=0
   for x in rs:v|=sums[-1]<<x
   sums.append(v&mask)
  B|=sums[k]
  if R&B:return True,rounds
  # For an unknown x, any m copies together with k-m known red summands
  # equal to a known red target force x blue. Use min red to bound m.
  low=rs[0];hi=rs[-1]
  for x in range(1,hi+1):
   if (R|B)>>x&1:continue
   if x>low:
    mmax=min(k,(hi-k*low)//(x-low))
   else:mmax=k
   for m in range(1,mmax+1):
    if (sums[k-m]<<(m*x))&R:B|=1<<x;break
  if R&B:return True,rounds
  if old==(R,B):return False,rounds

def formula(k,l):
 # Exact proof by the three modular representations in the manuscript.
 for r in (l-1,l+1,l-2):
  if r==1:continue
  d=l*r-1; s=l-r; g=gcd(d,s)
  if k*(r-1)%g:return False
  mod=d//g
  beta=((-k*(r-1)//g)*pow(s//g,-1,mod))%mod if mod>1 else 0
  alpha=l*(k*(r-1)+beta*s)//d
  gamma=k-alpha-beta
  if alpha<0 or gamma<1:return False
  assert alpha+gamma*l*r+beta*l*l==k*l
 return True

def check(l,stop=None):
 # Use the safe independent cubic cutoff, not the source's displayed finite threshold.
 K=max((l+1)**3,1+max(int(m/l) for m in means(l,l)))
 exceptions=[];fails=[];extra=[];pairtests=0;direct=0;larger=0;maxround=0
 start=time.monotonic()
 for k in range(l+1,min(K,stop or K)):
  a=amax(k,l);N=k*l*a
  if a<l:exceptions.append((k,a))
  if k>=(l+1)**3 or formula(k,l):direct+=1
  else:
   pairtests+=1;ok,rd=close(k*l,k,pairs(k*l,l),1);maxround=max(maxround,rd)
   if not ok:fails.append((k,a,1));print('PAIR_FAIL',k,l,flush=True)
  for b in range(a+1,l+1):
   larger+=1;ok,rd=close(N,k,extra_edges(N,l,b),b);maxround=max(maxround,rd)
   if not ok:
    extra.append((k,b));ok,rd=close(N,k,extra_edges(N,l,b,True),b);maxround=max(maxround,rd)
   if not ok:fails.append((k,a,b));print('EXTRA_FAIL',k,l,a,b,flush=True)
  if k%100==0:print('progress',l,k,'seconds',round(time.monotonic()-start,1),flush=True)
 print('L',l,'K',K,'pairtests',pairtests,'direct',direct,'larger',larger,'two_large',extra,'fails',fails,'maxround',maxround,'elapsed',round(time.monotonic()-start,2),flush=True)
 groups=[]
 for k,a in exceptions:
  if groups and groups[-1][2]==a and groups[-1][1]==k-1:groups[-1]=(groups[-1][0],k,a)
  else:groups.append((k,k,a))
 print('A_GROUPS',l,groups,flush=True)
 return not fails and (stop is None or stop>=K)

if __name__=='__main__':
 for l in map(int,sys.argv[1:] or range(3,10)):
  assert check(l)
