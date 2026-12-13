#!/usr/bin/env python3
# Exact integer sieve for the rank-one collision-free BGGH small frontier.
from math import isqrt
from functools import lru_cache
from collections import Counter,defaultdict
F=lambda n:1+(n+1)**2//4
def Z(c,h):
 c=max(c,0);d,r=divmod(c,h);return 1+(h-r)*(F(d)-1)+r*(F(d+1)-1)
@lru_cache(None)
def divs(n):return [d for d in range(1,n+1) if n%d==0]
@lru_cache(None)
def prime(n):return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def origin(m,h,q):return [a for a in range(min(m-1,h//2-1 if h%2==0 else h-1)+1) if F(a)<h and q*F(a)<F(m)]
@lru_cache(None)
def budget(m,M,d):
 b=m
 for h in divs(M):
  if h%d or h==M:continue
  q=M//h
  for a in origin(m,h,q):
   L=max(h//2,F(a)) if h%2==0 else F(a)
   if q*L>=F(m):continue
   z=min(q,(F(m)-q*L+h-L-1)//(h-L))
   cap=h//2 if h%2==0 else h
   c=next(c for c in range(m+1) if max(c+1,Z(c,cap))>=z)
   b=min(b,m-a-c)
 return b


@lru_cache(None)
def odd_cap(m,M,h,a):
 B=budget(m,M,h);cap=h
 if B>=2:cap=min(cap,h-F(a))
 if prime(h) and B>=2:
  L=B//2
  for n in range(2,cap+1):
   k=min(L,n//2)
   if k*(n-k)>=h-F(a):
    cap=n-1;break
 return cap

def gaps(m,M,u):
 e=m+u+1
 gs=[]
 for h in divs(M):
  if h==1 or h==M:continue
  q=M//h
  if q<=3:continue # no proper symmetric generating coset set of size>=3 if q<=3
  best=q
  for a in origin(m,h,q):
   o=min(2*a+1,a+u+1)
   if h%2==0:
    o=min(o,h//2+1)
    for eps in range(1+(q%2==0)):
     # cap: min(C*h/2+1, o+eps*(h/2+1)+k*h)
     k=max(1,(e-o-eps*(h//2+1)+h-1)//h,(e-1-(1+eps)*h//2+h-1)//h)
     C=1+eps+2*k
     best=min(best,C)
   else:
    r=odd_cap(m,M,h,a);B=budget(m,M,h)
    for eps in (0,1):
     o1=h if eps else min(o,h)
     if o1+2*r>=e: k=1
     elif B>=4:
      c=min(h//2,r);z=1 if r>h//2 else 0
      if c==0:continue
      k=max(2,(e-o1-2*z+2*c-1)//(2*c))
     else:
      if r==0:continue
      k=max(1,(e-o1+2*r-1)//(2*r))
     C=1+eps+2*k
     best=min(best,C)
  if best<q:gs.append(((best-1)*h,h-1))
 return gs

def can_bound(m,M,u,N,gs,extra=False):
 e=m+u+1; a=N-F(m-1);d=M-N
 # A symmetric, includes 0; t absent; |A|=e.
 # upper sum using cap min(j*a,d). Kneser ball lower
 # check partial overlaps too, via every layer endpoint and k=2d-1
 # exact known capacity first shell e-1; later min over possible H.
 c0=0;D=0;su=0
 vosper=extra and e<=M//2 and all(g>=e+2 for g,h0 in gs)
 for j in range(1,M):
  C=min(M-1,j*(e-1))
  for g,h0 in gs:C=min(C,j*g+h0)
  C=max(C,e-1)
  if vosper:
   # parity since size symmetric, starts odd, growth >= e+1 except at most one step
   # first shell e-1 = (e+1)-2; after j, >=j(e+1)-3 or M-2
   C=max(C,min(M-2,j*(e+1)-3))
   if c0>=M-2:C=M-1
  C=max(C,c0)
  # partial overlap: choose endpoints <=2d-1, or exact k=2d-1
  k=min(C,2*d-1)
  if k>c0 and d*(k-d+1)>a*(D+j*(k-c0)):return False
  su+=(C-c0)*min(j*a,d)
  D+=j*(C-c0)
  c0=C
  if C==M-1:return su>=N*d
  if j*a>=d:
   return su+(M-1-C)*d>=N*d
 raise RuntimeError

if __name__=='__main__':
 import time,sys
 lo,hi=map(int,sys.argv[1:]) if len(sys.argv)>1 else (3,63)
 t=time.time(); cnt=Counter(); by=defaultdict(Counter);rem=[]
 for m in range(lo,hi+1):
  for M in range(2,2*F(m),2):
   if M<=F(m-1) or M//2<=m:continue
   for u in range(1 if m%2 else 2,m+1,2):
    if m+u+1>M//2+1:continue
    cnt['rows']+=1
    gs=gaps(m,M,u)
    Ns=[N for N in range(max(F(m-1)+1,M//2),min(F(m),M)) if can_bound(m,M,u,N,gs,extra=True)]
    if not Ns:cnt['closed']+=1;by[m]['closed']+=1
    else:rem.append((m,M,u,min(Ns),max(Ns)));by[m]['remaining']+=1
  if m%5==0:print(m,cnt,'elapsed',time.time()-t,flush=True)
 print(cnt,'remaining',len(rem),'max m',max(x[0] for x in rem),'M',max(x[1] for x in rem))
 print('closed per m:',[(m,by[m]['closed'],by[m]['remaining']) for m in sorted(by)])
 print('max u per m',[(m,max((u for m0,M,u,N0,N1 in rem if m0==m),default=0)) for m in sorted(by)])
 with open(f'boundary-{lo}-{hi}.tsv','w') as f:
  for row in rem:f.write(' '.join(map(str,row))+'\n')
