#!/usr/bin/env python3
"""Exact scalar certificate for mixed BGGH exponent 2p, 179 <= p < 1024.
All arithmetic integer; the optional lower-range exploration is not a theorem.
Derivation: im-results/oriented-energy-mixed-agent16.md.
"""
from math import isqrt
from collections import Counter
from functools import lru_cache
from fractions import Fraction as Q

SCALE=10**6
# ln(2) = 2 atanh(1/3); bound the tail after seven terms.
assert sum((2*Q(1,3)**(2*i+1)/(2*i+1) for i in range(7)),Q(0))+2*Q(1,3)**15/(15*(1-Q(1,9))) < Q(693148,SCALE)
# pi > 3.14 gives 2/pi^2 < 203/1000.
assert 5000*1000 < 203*24649
F=lambda a: (a+1)**2//4+1
cd=lambda a,b: -((-a)//b)
cs=lambda x: isqrt(x)+(isqrt(x)**2<x)

def primes(lo,hi):
 s=bytearray(b'\x01')*hi; s[:2]=b'\0\0'
 for p in range(2,isqrt(hi-1)+1):
  if s[p]: s[p*p:hi:p]=b'\0'*(((hi-1-p*p)//p)+1)
 return [p for p in range(lo,hi) if s[p]]

def amax(T):
 # largest a with F(a)<=T, T>=1
 if T<1:return -1
 a=isqrt(4*T-1)-1
 assert F(a)<=T and F(a+1)>T
 return a

def layer(c,L):
 if c<=0:return 1
 t,r=divmod(c,L)
 return 1+(L-r)*(F(t)-1)+r*(F(t+1)-1)

def delta(h,m,d):
 return 2*(m-d)*(h-d-1)+4*h-d*d-2*d-4

def linecap_check(p):
 b=cs(4*(p-1)); m0=2*p-1
 assert 7*b<2*m0
 d=max(a+cs(4*(p-F(a))) for a in range(amax(p-1)+1))
 assert d<p-1 and delta(p,m0,d)>=0, (p,d)
 # h>=2p: large p analytic (p>=29); small p h>=100 analytic
 if p<29:
  h=2*p
  while h<100:
   A=amax(h-1)
   assert A+b<h-1,(p,h,A,b)
   # test until origin bound reaches unconditional maximum and delta positive
   m=m0
   while True:
    a=min(A,amax((F(m)-1)//p))
    assert a+b<=m and delta(h,m,a+b)>=0,(p,h,m,a,b)
    if a==A: break
    m+=1
   h*=2
 return b-1

# exact upper log: log(M)=e log2 + log(M/2^e) using atanh series
# round each rational term upward at scale, and geometric tail bound
@lru_cache(None)
def log_upper(M):
 e=M.bit_length()-1
 den=1<<e; num=M-den; v=M+den
 # ln2 <693148/10^6
 L=e*693148
 if num:
  # z<1/3; 7 terms, tail <=2 z^15/(15(1-z^2))
  for i in range(7):
   k=2*i+1
   L+=cd(2*SCALE*num**k,k*v**k)
  L+=cd(2*SCALE*num**15,15*v**13*(v*v-num*num))
 return L

# E upper (integer) 203/1000 q^2 log M (pi>3.14)
def energy_upper(q,M):return (203*q*q*log_upper(M))//(1000*SCALE)

def last_true(lo,hi,ok):
 if lo>hi or not ok(lo):return lo-1
 if ok(hi):return hi
 a,b=lo,hi
 while a<b:
  mid=(a+b+1)//2
  if ok(mid):a=mid
  else:b=mid-1
 return a

def moment_ok(n,C,E):
 if n<=0:return True
 return n*n*n<=C*C*(12*E+n)

def bounds(p,u,d,q,M,L):
 N=1<<u
 lo=cs(4*(N-1)*p**d)-1
 hi=isqrt(4*M-1)
 E=energy_upper(q,M)
 # all S terms outside kernel have nonzero integer residue; a<m/sqrt(p)
 a_sqrt=isqrt(p*SCALE*SCALE)
 hi=min(hi,(E*a_sqrt)//(a_sqrt-SCALE))
 if lo>hi:return None,'energy'
 h=M//q
 # line-cap packing of character fibers (all terms); odd fiber packing after <=4 discarded
 C=(h//p)*L
 hi=last_true(lo,hi,lambda m:moment_ok(m,C,E))
 if lo>hi:return None,'fiberpack'
 C=4*p**(d-1)
 hi=last_true(lo,hi,lambda m:moment_ok(m-4,C,E))
 if lo>hi:return None,'oddpack'
 return (lo,hi,E),'ok'

# P containing p-line, quotient not purely binary. Necessary bound on residual nonzero c.
@lru_cache(None)
def lift_rows(p,u,d,L):
 M=(1<<u)*p**d
 out=[]
 for t in range(1,d):
  for s in range(u+1):
   h=(1<<s)*p**t
   out.append((h,M//h,(h//p)*L,amax(h-1)))
 return out

def budget(p,u,d,L,lo,hi, min_order=0,g=None):
 # given selected T of size B outside reserve; if all lifts P have order >= min_order,
 # show h*layer(c,L_P) >= F(m) or quotient necessarily full.
 target=F(hi); best=lo
 if g is None:g=p
 M=(1<<u)*p**d
 if g<p and g*M<target*p:return -1
 for h,I,Lh,ah in lift_rows(p,u,d,L):
  if h<min_order:continue
  a=min(ah,amax((target-1)//I))
  # if this inequality impossible for a>=0, row already excluded by saturation
  if a<0:continue
  target_count=min(I,cd(target*p,g*h))
  if target_count<=1:continue
  # smallest c with layer(c,Lh)>=target_count; use binary search
  low,high=0,lo+1
  while low<high:
   c=(low+high)//2
   if layer(c,Lh)>=target_count:high=c
   else:low=c+1
  best=min(best,lo-a-low)
  if best<0:return best
 return best

def moment_matching(p,u,d,q,M,L,lo,hi,E):
 # if any oriented matching >2sqrt(h) -> minimal subgroup K has >2sqrt(k),
 # purely binary case excluded, mixed full support and cost 2(floor(2sqrt(k))+1).
 # certify for every mixed subgroup order k of H by budget at lifts of order >=k.
 h=M//q
 # H binary dimension u-(q==2p), odd dimension d-1
 for t in range(1,d):
  for s in range(u+1-(q==2*p)):
   k=(1<<s)*p**t
   cap=isqrt(4*k)
   B=2*(cap+1)
   if B>budget(p,u,d,L,lo,hi,k):return None
 cap=isqrt(4*h)
 # residual m-u-2cap; every f-cell <=cap+1
 C=cap+1
 hi=last_true(lo,hi,lambda m:moment_ok(m-u-2*cap,C,E))
 return hi

def weight_sum_sq(R2,q):
 J=min(isqrt(max(0,R2-1)),(q-1)//2)
 S2=J*(J+1)*(2*J+1)//6
 S4=J*(J+1)*(2*J+1)*(3*J*J+3*J-1)//30
 return (2*J+1)*R2*R2-4*R2*S2+2*S4

def coll_bound(p,N,q,nlo,nhi,E,full=False):
 # optimize positive integer cutoff R2 around weighted optimum 5E/n
 opts={max(1,cd(k*E,nlo)) for k in (2,3,4,5,6,8,10)}
 if full:
  # stationary R2 of ratio inside each interval of constant support
  for J in range((q-1)//2+1):
   A=2*J+1;B=J*(J+1)*(2*J+1)//3
   C=J*(J+1)*(2*J+1)*(3*J*J+3*J-1)//15
   l=J*J+1;h=(J+1)**2
   opts.update((l,h))
   den=E*A-nlo*B
   if den:
    num=E*B-nlo*C
    r=num//den
    if l<=r<=h:opts.add(r)
    if l<=r+1<=h:opts.add(r+1)
 best=0
 for R2 in opts:
  z=R2*nlo-E
  if z<=0:continue
  den=(N*p//q)*weight_sum_sq(R2,q)
  best=max(best,cd(z*z,den))
 return max(0,best-nhi)

def batch_cert(p,u,d,q,M,L,lo,hi,E,full=False):
 h=M//q
 Bmax=budget(p,u,d,L,lo,hi)
 if Bmax<2:return False,None
 opts={max(1,cd(k*h,lo)) for k in range(10,45,2)}
 opts.update((max(1,isqrt(4*h)+j) for j in range(-2,3)))
 if full:opts.update(range(1,min(Bmax//2,lo-1)+1))
 for t in sorted(opts):
  if t<=0 or t>=lo:continue
  s=(h-1)//(F(t)-1)+1
  B=2*t*s
  if B>Bmax:continue
  n=lo-u-4-B
  if n>0 and not moment_ok(n,t+4,E):return True,(t,s,B,n,Bmax)
 return False,None

def direct(p,u,d,q,M,L,lo,hi,E,full=False):
 nlo,nhi=lo-u,hi-u
 if nlo<=0:return False,'reserve',None
 C=coll_bound(p,1<<u,q,nlo,nhi,E,full)
 D=(p**(d-1)-1)//(p-1)
 # some direction has at least ceil(C/D) ordered collisions; weight ratio >=(L+1)/(4L)
 W=cd((L+1)*cd(C,D),4*L)
 if W<=0:return False,'weight',(W,None,None)
 gmin=min(p,cd(F(hi)*p,M))
 if W+1<gmin:return False,'weight',(W,None,None)
 # test full growth and minimal growth; optimize remaining choices when needed.
 opts=list(dict.fromkeys([min(p,W+1),gmin,(gmin+min(p,W+1))//2]))
 if full:opts.extend(range(gmin,min(p,W+1)+1))
 best=None
 for g in opts:
  B=min(2*(g-1),cd((g-1)*nhi,W)+L)
  Bmax=budget(p,u,d,L,lo,hi,g=g)
  if B<=Bmax:return True,'direct',(W,B,Bmax,g)
  if best is None or B-Bmax<best[0]:best=(B-Bmax,W,B,Bmax,g)
 return False,'budget',best[1:]

def check(loP=179,hiP=1024,stopfirst=True,matching=True):
 cnt=Counter(); fails=[]; by_p=Counter(); rows_fail=Counter(); reasons=Counter()
 for p in primes(loP,hiP):
  L=linecap_check(p); cnt['primes']+=1
  for d in range(2,8):
   u=1
   while (1<<u)*p**d<p**8:
    N=1<<u;M=N*p**d
    for q in (p,2*p):
     cnt['rows']+=1
     b,reason=bounds(p,u,d,q,M,L)
     if b is None:cnt['discard_'+reason]+=1;continue
     lo,hi,E=b
     if matching:
      mh=moment_matching(p,u,d,q,M,L,lo,hi,E)
      if mh is not None:
       if mh<lo:cnt['discard_matching']+=1;continue
       if mh<hi:cnt['matching_tightened']+=1;hi=mh
     ok,reason,detail=direct(p,u,d,q,M,L,lo,hi,E)
     if ok:cnt['whole']+=1;continue
     bok,bd=batch_cert(p,u,d,q,M,L,lo,hi,E)
     if bok:cnt['whole_batch']+=1;continue
     todo=[(lo,hi)];leaves=0;bad=0;rs=Counter()
     while todo:
      a,b=todo.pop()
      ok,reason,detail=direct(p,u,d,q,M,L,a,b,E)
      if ok:leaves+=1;continue
      bok,bd=batch_cert(p,u,d,q,M,L,a,b,E)
      if bok:leaves+=1;cnt['batch_leaves']+=1;continue
      if a==b:
       ok,reason,detail=direct(p,u,d,q,M,L,a,b,E,True)
       if ok:leaves+=1;continue
       bok,bd=batch_cert(p,u,d,q,M,L,a,b,E,True)
       if bok:leaves+=1;cnt['batch_leaves']+=1;continue
       if matching:
        mh=moment_matching(p,u,d,q,M,L,a,b,E)
        if mh is not None and mh<a:cnt['discard_matching_point']+=1;continue
       bad+=1;rs[reason]+=1
       if len(fails)<100: fails.append((p,u,d,q,a,reason,detail))
       if stopfirst:
        print('FAIL',fails[-1],flush=True);return cnt,fails,by_p,rows_fail,reasons
      else:
       c=(a+b)//2;todo.extend(((a,c),(c+1,b)))
     cnt['split']+=1;cnt['split_leaves']+=leaves
     if bad:
      by_p[p]+=bad;rows_fail[p]+=1;reasons.update(rs)
    u+=1
  if by_p[p]:print('p',p,'bad points',by_p[p],'bad rows',rows_fail[p],flush=True)
 print('DONE',dict(cnt),'fail primes',dict(by_p),'bad rows',dict(rows_fail),'reasons',dict(reasons),flush=True)
 return cnt,fails,by_p,rows_fail,reasons

if __name__=='__main__':
 import sys
 loP=int(sys.argv[1]) if len(sys.argv)>1 else 179
 hiP=int(sys.argv[2]) if len(sys.argv)>2 else 1024
 assert 13<=loP<hiP<=1024
 cnt,fails,by_p,rows_fail,reasons=check(loP,hiP)
 assert not fails, fails[:20]
 assert cnt['rows']==sum(cnt[k] for k in ('discard_energy','discard_fiberpack','discard_oddpack','discard_matching','whole','whole_batch','split'))
 if (loP,hiP)==(179,1024):
  assert cnt['primes']==132 and cnt['rows']==49252
 print('PASS exact oriented-energy mixed exponent certificate')
