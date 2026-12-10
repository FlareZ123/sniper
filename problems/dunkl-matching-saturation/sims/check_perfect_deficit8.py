#!/usr/bin/env python3
"""Exact scalar certificate for the perfect deficit-eight theorem.
All loops enumerate cost/atom patterns or integer bounds, never graphs.
"""
from collections import Counter
from math import comb

D=8; K=36; R=56
COSTS=((),(2,),(3,),(4,),(2,2),(2,3),(2,2,2))
RESIDUAL={(13,29),(14,30),(16,32),(17,33),(20,36),(21,37),(24,40),(25,41)}

def penalty(c):return c*K-comb(D+c,2)

def patterns(q,exc):
 if not exc:
  yield [((),q)];return
 for old in patterns(q,exc[:-1]):
  # Split each prior atom by membership in the new exceptional block.
  def split(i,remaining,parts):
   if i==len(old):
    if remaining==0:yield parts
    return
   bits,n=old[i]
   after=sum(n2 for _,n2 in old[i+1:])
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
 if total<0 or total>9*n:return -1
 a,b=divmod(total,n)
 return (n-b)*a*(9-a)+b*(a+1)*(8-a)

def possible_union(p,s,u):
 q=p+16;n=p-s
 if s>=2 and u<s+9:return False
 if u*(q-u)>20*n:return False
 if comb(q,2)-comb(u,2)>36*n:return False
 h0=(q-1+7)//8;E=9*p-q*h0
 lo=max(0,h0*u-9*s);hi=min(9*n,h0*u+E-9*s)
 return any(crossmax(n,a)>=u*(q-u) for a in range(lo,hi+1))

def maxdisjoint(p):
 q=p+16;h0=(q-1+7)//8;E=9*p-q*h0
 lo=max(0,h0*9-9);hi=h0*9+E-9
 return max(i for i in range(p) if any(crossmax(p-1-i,a)>=9*(q-9) for a in range(lo,hi+1)))

def main():
 for p in range(1,R):
  S=K*p-comb(p+16,2)
  if S<0:continue
  assert 8<=p<=33 and S<=90
  assert all(penalty(c)>90 for c in range(5,p+1))
 assert [penalty(c) for c in (2,3,4)]==[27,53,78]
 assert 4*27>90 and 2*53>90 and 27+78>90 and 2*27+53>90
 count=Counter();res=set()
 for p in range(1,R):
  q=p+16;S=K*p-comb(q,2)
  for u in range(3):
   for exc in COSTS:
    s=p-u-sum(exc)
    if s<0 or u*K+sum(penalty(c) for c in exc)>S:continue
    for pat in patterns(q,exc):
     tag=assess(q,s,exc,pat);count[tag]+=1
     if tag=='residual':
      assert not exc and u==0 and s==p
      res.add((p,q))
 assert count==Counter({'degree':10744,'rank':72,'residual':8}) and res==RESIDUAL
 print('exact cover patterns',dict(count),'; residual',sorted(res))
 # q=33,41: isolated low-degree rows, trace/Frobenius rank bound.
 for p in (17,25):
  q=p+16;h0=(q-1+7)//8;delta=h0-1;E=9*p-q*h0
  assert 8*h0==q-1
  for H in range(1,min(q,E)+1):
   L=q-H
   if L>p+1:continue
   X2=(E-H+1)**2+H-1
   A=H*delta+E; B=H*delta**2+10*delta*E+9*X2
   assert A*A>B*(p+1-L)
 # q=32,40: low degree rows have off-diagonal sum 1; Schur bound.
 for p in (16,24):
  q=p+16;h0=(q-1+7)//8;delta=h0-1;E=9*p-q*h0
  assert E==16 and 8*h0-(q-1)==1 and delta*(delta+1)>9
  for H in range(1,E+1):
   L=q-H
   if L>p+1:continue
   assert H in (15,16)
   if H==15:assert p+1-L==0 and E-H==1 and H-1>=1
   else:assert p+1-L==1 and H-1>9 and E==H
 print('rank refinements exclude p=16,17,24,25')
 for p in (13,14,20,21):
  q=p+16;md=maxdisjoint(p)
  assert md=={13:0,14:2,20:2,21:4}[p]
  layers=[]
  for r in range(1,(p-1)//2+1):
   for h in range(1,min(r,p-2*r)+1):
    if h==1 and r+8>=3*(r-h)+2:continue
    if h>=2 and 8+2*h>=2*(r-h+1):continue
    if (p,r,h)==(21,5,1):
     # Two bad pairs force zero analytically; otherwise at least 4 good.
     b=4
    else:b=min(r,4+h) if h>=2 else min(r-md//2,5)
    assert 1<=b<=r and 2*b<=8+2*h
    s=h+b;target=p-r+8-h
    assert not any(possible_union(p,s,u) for u in range(s+9,min(q,target)+1))
    layers.append((r,h,b,target))
  print('p',p,'max disjoint',md,'hard layers (r,h,b,target)',layers)
 print('PASS: perfect deficit eight scalar proof obligations')
if __name__=='__main__':main()
