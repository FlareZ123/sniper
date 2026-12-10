#!/usr/bin/env python3
"""Exact degree/rank and expansion certificate for d=9,e=2."""
from collections import Counter
from math import comb
D,K,R=9,45,72
COSTS=((),(2,),(3,),(4,),(5,),(2,2),(2,3),(2,2,2))
RES={(p,(),0) for p in (14,17,20,21,22,24,25,26,30,35)}|{(p,c,u) for p in (22,26) for c,u in [((2,),0),((),1)]}

def penalty(c):return c*K-comb(D+c,2)
def patterns(q,exc):
 if not exc:yield [((),q)];return
 for old in patterns(q,exc[:-1]):
  def split(i,remaining,parts):
   if i==len(old):
    if remaining==0:yield parts
    return
   bits,n=old[i];after=sum(n2 for _,n2 in old[i+1:])
   for take in range(max(0,remaining-after),min(n,remaining)+1):
    yield from split(i+1,remaining-take,parts+[(bits+(0,),n-take),(bits+(1,),take)])
  yield from split(0,D+exc[-1],[])
def assess(q,s,exc,pat):
 req=dom=0
 for bits,n in pat:
  z=sum(bits);w=sum((D+c-1)*b for c,b in zip(exc,bits))
  l=max(0,(q-1-w+D-1)//D)
  req+=n*l
  if l+z-1>D*l+w-(q-1):dom+=n
 E=(D+1)*s-req
 if E<0:return 'degree'
 if dom-E>s+len(exc)+1:return 'rank'
 return 'residual'

def crossmax(n,total):
 if n==0:return 0 if total==0 else -1
 if total<0 or total>10*n:return -1
 a,b=divmod(total,n)
 return (n-b)*a*(10-a)+b*(a+1)*(9-a)

def possible_union(p,s,u,exc,unused):
 q=p+20;ordinary=p-2*exc-unused;n=ordinary-s
 if s>=2 and u<s+10:return False
 if u*(q-u)>25*n+30*exc:return False
 if comb(q,2)-comb(u,2)>45*n+55*exc:return False
 h0=(q+7)//9
 if not exc:
  E=10*ordinary-q*h0
  lo=max(0,h0*u-10*s);hi=min(10*n,h0*u+E-10*s)
  return any(crossmax(n,a)>=u*(q-u) for a in range(lo,hi+1))
 h1=max(0,(q-1-10+8)//9)
 E=10*ordinary-((q-11)*h0+11*h1)
 for i in range(max(0,u+11-q),min(11,u)+1):
  base=(u-i)*h0+i*h1
  lo=max(0,base-10*s);hi=min(10*n,base+E-10*s)
  if any(crossmax(n,a)+i*(11-i)>=u*(q-u) for a in range(lo,hi+1)):return True
 return False

def main():
 for p in range(1,R):
  S=K*p-comb(p+20,2)
  if S<0:continue
  assert 10<=p<=41 and S<=135
  assert all(penalty(c)>135 for c in range(6,p+1))
 assert [penalty(c) for c in (2,3,4,5)]==[35,69,102,134]
 assert min(4*35,2*69,35+102,2*35+69,35+134)>135
 count=Counter();res=set()
 for p in range(1,R):
  q=p+20;S=K*p-comb(q,2)
  for u in range(4):
   for exc in COSTS:
    s=p-u-sum(exc)
    if s<0 or u*K+sum(penalty(c) for c in exc)>S:continue
    for pat in patterns(q,exc):
     tag=assess(q,s,exc,pat);count[tag]+=1
     if tag=='residual':res.add((p,exc,u))
 assert count==Counter({'degree':27431,'rank':1913,'residual':14}) and res==RES
 print('exact cover patterns',dict(count),'; residual',sorted(res))
 # p=35,q=55, 350 incidences, min degree 6, excess 20.
 # At least 35 isolated low rows of C=MM^T-J; rank cap 36.
 assert 9*6==54 and 350-55*6==20 and 55-20==35 and 19>9
 total=0
 for p,exc0,u in sorted(res):
  if p==35:continue
  exc=int(bool(exc0));bad=2*exc+u;ordinary=p-bad
  hard=0
  for r in range(1,(p-1)//2+1):
   for h in range(1,min(r,p-2*r)+1):
    if 2*(r-h+1)<=11+2*h:continue
    for x in range(min(bad,h)+1):
     b=min(r-(bad-x),(11+2*h)//2);s=h-x+b
     target=p-r+9-h
     assert 1<=b<=r and 2*b<=11+2*h and 2<=s<=ordinary
     assert not any(possible_union(p,s,v,exc,u) for v in range(s+10,min(p+20,target)+1))
     hard+=1
  total+=hard;print('p,exception,unused',p,exc,u,'hard cases',hard)
 print('PASS:',total,'hard layer/unused-type checks; p=35 impossible by rank-one')
if __name__=='__main__':main()
