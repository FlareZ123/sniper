#!/usr/bin/env python3
"""Exact adaptive scalar sieve for odd primes 37 <= p < 1024.
This code searches sufficient certificates, and reports genuinely unresolved rows.
"""
from math import isqrt
from collections import Counter, defaultdict

LOW,HIGH=37,1024
Q=10**6

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def F(m):return 1+(m+1)**2//4
def cs(n):
 r=isqrt(n);return r+(r*r<n)
def cd(a,b):return (a+b-1)//b

def logup(M):
 # natural log upper bound on a fixed-point scale using atanh series.
 # M=2^k*y, 1<=y<2; z=(y-1)/(y+1)<1/3.
 k=M.bit_length()-1;P=1<<k;A=M-P;B=M+P
 # bound log 2 < 693148/10^6; 8 terms, then tail < 1/10^8.
 num=k*693148
 for j in range(8):
  e=2*j+1;num+=cd(2*Q*A**e,e*B**e)
 return num+1

def bound_m(p,N,d,M,L):
 lo=cs(4*(N-1)*p**d)-1
 hi=min(isqrt(4*M-1),(16*p*p*L)//(15*Q))
 if lo>hi:return None,'energy'
 A=5+5*p**(d-1);rhs=225*p**(2*d)*L
 def allowed(m):return m<=A or Q*m*(m-A)**2<=rhs
 if not allowed(lo):return None,'packing'
 if not allowed(hi):
  a,b=lo,hi
  while a<b:
   mid=(a+b+1)//2
   if allowed(mid):a=mid
   else:b=mid-1
  hi=a
 return (lo,hi),'surviving'

def budget(p,u,d,M,lo,hi,Lline):
 # All possible lifts P with odd part and proper quotient retaining odd part.
 # Upper origin occupancy from F(a)<=h-1 and (M/h)F(a)<F(hi).
 choices=[]
 for r in range(1,d):
  h=p**r
  for v in range(u+1):
   K=min(h-1,(F(hi)-1)//(M//h))
   a=max(0,isqrt(max(0,4*K-1))-1)
   choices.append((h,a))
   h*=2
 target=Lline*(hi*hi+2*hi+4)
 def okay(B):
  for h,a in choices:
   c=lo-B-a
   if c<0 or 4*h*Lline+p*c*c+2*h*Lline*c<target:return False
  return True
 if not okay(0):return -1
 a,b=0,lo-1
 while a<b:
  mid=(a+b+1)//2
  if okay(mid):a=mid
  else:b=mid-1
 return a

def logratio_up(a,b):
 # a/b>=1. Same exact atanh reduction, with arbitrary positive rational input.
 k=max(0,a.bit_length()-b.bit_length())
 while a<(b<<k):k-=1
 while a>=(b<<(k+1)):k+=1
 P=b<<k;A=a-P;B=a+P
 num=k*693148
 for j in range(8):
  e=2*j+1;num+=cd(2*Q*A**e,e*B**e)
 return num+1

def energylog(M,hi,L):
 D=F(hi)-1
 if D>=M:return 2*L
 return min(2*L,logratio_up((M-1)*D,M-D))

def partial_ok(p,u,d,M,lo,hi,Lline,b,B):
 # b-point subset of affine p-line, cost B, binary reserve disjoint.
 if B>=lo or (b<p and b*M<p*F(hi)):return False
 for r in range(1,d):
  h=p**r
  for v in range(u+1):
   K=min(h-1,(F(hi)-1)//(M//h));a=max(0,isqrt(max(0,4*K-1))-1)
   c=lo-B-a
   if c<0:return False
   mult=h//p*Lline;t,s=divmod(c,mult)
   zz=1+(mult-s)*(F(t)-1)+s*(F(t+1)-1)
   if b*(h//p)*zz<F(hi):return False
   h*=2
 return True

def weight(p,N,d,u,M,lo,hi,L,Lline,Bmax,mode):
 nlo,nhi=lo-u,hi-u
 if mode=='direct':
  # E/q^2 <= log_recip/pi^2, pi^2>49/5; R/(q/p) <= p sqrt(25 log_recip/(49 n)).
  elog=energylog(M,hi,L)
  r=isqrt((25*elog*Q)//(49*nlo))+1
  Cnum=16*15*Q*nlo*nlo;Cden=25*N*(15*Q+16*p*r)
  D=(p**(d-1)-1)//(p-1)
  wn=(Lline+1)*(Cnum-nhi*Cden);wd=4*D*Lline*Cden
 elif mode=='all':
  D=(p**d-1)//(p-1)
  wn=(Lline+1)*(nlo*nlo-nhi*N);wd=4*D*Lline*N
 else:raise ValueError(mode)
 if wn<=0:return False
 low=max(2,min(p,cd(p*F(hi),M)));high=min(p,wn//wd+1)
 for b in range(low,high+1):
  g=b-1
  # Terminal cost refinement: x<=2sqrt(g_remaining)+1, and
  # 2sqrt(g_remaining) - (n/W)g_remaining <= W/n.
  # To use n=nhi and W_lower exactly, all prefix costs <= weight*nhi/W.
  B=min(2*g,cd(g*nhi*wd,wn)+Lline,cd(g*nhi*nhi*wd*wd+wn*wn+wn*nhi*wd,wn*nhi*wd))
  if partial_ok(p,u,d,M,lo,hi,Lline,b,B):return True
 return False

def batch(p,N,d,u,lo,hi,L,Bmax,h,q,mixed):
 # Pure odd mode: group H_odd, binary+residue cells. Mixed mode: H=ker f.
 # Search all plausible t until the maximum possible lower occupancy bound fails.
 # This is a sufficient certificate search, not a necessity test.
 extra=4 if mixed else 0;labels=1 if mixed else N
 maxn=lo-u-extra
 if maxn<2 or Bmax<2:return False
 def enough(n,t):
  if n<1:return False
  r=isqrt((L*Q)//n)+1
  return 128*Q*n>25*labels*(8*Q+9*q*r)*(t+extra)
 # B >= 8 t h/(t+1)^2 >= 2h/t for t>=1, so t>=2h/Bmax.
 t0=max(1,cd(2*h,Bmax))
 for t in range(t0,min(Bmax//2,lo-1)+1):
  if not enough(maxn,t):break
  s=(h-1)//(F(t)-1)+1;B=2*t*s
  if B>Bmax:continue
  n=maxn-B
  if enough(n,t):return True
 return False

def packed(n,cap):
 # Minimal squared norm in integer cells with capacity cap, relaxing the finite modulus.
 if n<=cap:return 0
 r=(n-cap)//(2*cap);rest=n-cap-2*cap*r
 return cap*r*(r+1)*(2*r+1)//3+rest*(r+1)**2

def adaptive_growth(p,N,d,u,M,lo,hi,L,Bmax,q,mixed):
 # A sequence of disjoint batches, each certified against the worst residual size.
 extra=4 if mixed else 0;labels=1 if mixed else N*p//q
 n0=lo-u-extra;cost=0;growth=0
 el=energylog(M,hi,L);E_num=5*q*q*el;E_den=49*Q
 h=M//q if mixed else p**(d-1)
 def enough(t):
  n=n0-cost-2*(t-1)
  return n>0 and E_den*packed(n,labels*(t+(3 if mixed else 0)))>E_num
 while cost+2<=Bmax and enough(1):
  a,b=1,min((Bmax-cost)//2,lo-1)
  while a<b:
   t=(a+b+1)//2
   if enough(t):a=t
   else:b=t-1
  t=a;cost+=2*t;growth+=F(t)-1
  if growth>=h:return growth,cost
 return growth,cost

def cert(p,N,d,u,M,lo,hi,L):
 Lline=cs(4*(p-1))-1;Bmax=budget(p,u,d,M,lo,hi,Lline)
 if Bmax<2:return None
 for mode in ('direct','all'):
  if weight(p,N,d,u,M,lo,hi,L,Lline,Bmax,mode):return mode
 if batch(p,N,d,u,lo,hi,L,Bmax,p**(d-1),p,False):return 'pure_batch'
 if all(batch(p,N,d,u,lo,hi,L,Bmax,M//q,q,True) for q in (p,2*p)):return 'mixed_batch'
 if all(adaptive_growth(p,N,d,u,M,lo,hi,L,Bmax,q,True)[0]>=M//q for q in (p,2*p)):return 'adaptive_mixed'
 if d==2:
  # Both character types must certify a (possibly partial) prime-line lift.
  for q in (p,2*p):
   ok=False
   for B in range(2,Bmax+1,2):
    g,cost=adaptive_growth(p,N,d,u,M,lo,hi,L,B,q,False)
    if g and partial_ok(p,u,d,M,lo,hi,Lline,min(p,1+g),cost):ok=True;break
   if not ok:break
  else:return 'adaptive_partial'
 return None

def check():
 counts=Counter(); fails=defaultdict(list); by_p=Counter(); maxp=0
 for p in range(LOW,HIGH):
  if not prime(p):continue
  counts['primes']+=1
  for d in range(2,6):
   u=1
   while (1<<u)*p**d<p**6:
    N=1<<u;M=N*p**d;L=logup(M);counts['group_rows']+=1
    bounds,why=bound_m(p,N,d,M,L)
    if bounds is None:counts['discard_'+why]+=1;u+=1;continue
    lo,hi=bounds;counts['surviving']+=1
    todo=[(lo,hi)];leaves=0;bad=[];splits=0
    while todo:
     a,b=todo.pop();mode=cert(p,N,d,u,M,a,b,L)
     if mode:counts[mode]+=1;leaves+=1;continue
     if a==b:bad.append(a);continue
     c=(a+b)//2;todo.extend(((a,c),(c+1,b)));splits+=1
    if bad:
     fails[p].append((u,d,min(bad),max(bad),len(bad)));maxp=max(maxp,p);by_p[p]+=len(bad)
    counts['split_nodes']+=splits
    counts['leaf_success']+=leaves
    counts['leaf_fail']+=len(bad)
    u+=1
  if p<200 or p in (251,257,509,521,997):print('p',p,'fail',fails.get(p,[]),flush=True)
 print('counts',dict(counts),'maxp',maxp,'failing primes',len(fails),flush=True)
 return counts,dict(fails)
if __name__=='__main__':
 counts,fails=check();print('fails',fails,flush=True)
 assert counts['primes']==161 and counts['group_rows']==13477
 assert counts['leaf_fail']==459
 assert max(fails)==89
 assert all(d==2 for rows in fails.values() for _,d,_,_,_ in rows)
 print('PASS p>=97 and odd rank>=3 for 37<=p<1024')
