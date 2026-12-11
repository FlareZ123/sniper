#!/usr/bin/env python3
"""Exact scalar and normalized finite placement certificate for clique23."""
from itertools import combinations
from math import gcd
from functools import lru_cache

@lru_cache(None)
def divs(q):return [j for j in range(1,q+1) if q%j==0]
def cd(x,j):return (x+j-1)//j
@lru_cache(None)
def kd(q,x,y):return min((cd(x,j)+cd(y,j)-1)*j for j in divs(q))

def profiles(q):
 ds=divs(q);mu=max(j for j in ds if 2*j<q)
 for c in range(1,(q+1)//4+1):
  L=max(2*c-1,kd(q,c,c))
  for b in range(1,(q+3-4*c)//2+1):
   if L+2*(b+c-1)>q:continue
   hi=min(q-2*c+1,max(92*b*c//(5*q),92*b*(c-1)//(5*q-23)))
   if hi<2*b+c-1:continue
   dis=min((2*cd(b,j)-1)*j+(cd(b,k)+cd(c,k)-1)*k for j in ds for k in ds if 2*j<q and 2*k<q and j*k<=q)
   if q%2==0:dis=min(dis,q//2+2*b-1)
   lo=max(2*b+c-1,min(dis,max(b+2*c,cd(3*b+4*c-2*mu,2))))
   if lo<=hi:yield b,c,lo,hi,q-(2*b+4*c-3),dis

def sumset(X,Y,q):return {(x+y)%q for x in X for y in Y}
def diff(X,Y,q):return {(x-y)%q for x in X for y in Y}
def ap(x,n,q):return {(x+i)%q for i in range(n)}
def canonical(B,C,q):
 return min((tuple(sorted(u*(x-v)%q for x in B)),tuple(sorted(u*(x-v)%q for x in C))) for v in B for u in range(1,q) if gcd(u,q)==1)
def check(B,C,q,hi):
 if B&C:return None
 S=sumset(B|C,B,q)
 if len(S)>hi or sumset(C,C,q)&S:return None
 return len(S)
def parity(q,b,c,hi):
 p=q//2
 def K(x,y):return min(p,x+y-1) if x and y else 0
 for b0 in range(b+1):
  b1=b-b0
  for c0 in range(c+1):
   c1=c-c0;a0,a1=b0+c0,b1+c1
   d=[max(K(c0,c0),K(c1,c1)), K(c0,c1)]
   e=[max(K(c0,b0),K(c1,b1)),max(K(c0,b1),K(c1,b0))]
   s=[max(K(a0,b0),K(a1,b1)),max(K(a0,b1),K(a1,b0))]
   if any(d[i]+2*e[i]>p or s[i]+d[i]>p for i in range(2)):continue
   if sum(s)>hi or sum(e)>(q-max(2*c-1,sum(d)))//2:continue
   yield b0,c0,d,e,s

def run():
 cnt=dict(profiles=0,composite=0,ap=0,almost_ap=0,parity=0,balanced=0,unbalanced=0)
 survivors=set(); composite=[]
 def test(q,B,C,hi,mode):
  cnt[mode]+=1
  ss=check(B,C,q,hi)
  if ss is not None:survivors.add((q,ss,canonical(B,C,q)))
 for q in range(23,1000):
  if q%4==0 or gcd(q,4849845)>1:continue
  for b,c,lo,hi,slack,dis in profiles(q):
   cnt['profiles']+=1
   assert min(b,c)>=2 and hi<=q-2
   ds=divs(q)
   if len(ds)>2 and not(q%2==0 and len(ds)==4):
    cnt['composite']+=1
    assert dis>hi
    # S proper and A spanning imply A+L has no index-two stabilizer.
    # A cannot be periodic since S is aperiodic. Use at least one A-hole
    # when period j>1.  p+l >= 2*b+2*c-hi by w<=s-b-2*c.
    L=lambda l:min((cd(b+c+(j>1),j)+cd(l,j)-1)*j for j in ds if 2*j<q)
    lower=min(kd(q,c,p)+L(max(1,2*b+2*c-hi-p)) for p in range(1,c+1))
    assert lower>hi
    composite.append((q,b,c,hi,lower))
   elif q%2:
    C=ap(0,c,q)
    if slack==0:
     for y in range(q):test(q,ap(y,b,q),C,hi,'ap')
    else:
     assert (q,b,c,slack)==(23,6,3,2)
     # Either E=C-B or D=C-C has its critical size, so C is AP.
     # E has at most b+c representations in its support size; the
     # cyclic-gap formula then puts B in an interval of length b+1.
     for y in range(q):
      H=ap(y,b+1,q)
      for j in H:test(q,H-{j},C,hi,'almost_ap')
   else:
    p=q//2
    def crt(a,x):return x if x%2==a else x+p
    def lift(X,Y):return {crt(0,x) for x in X}|{crt(1,y) for y in Y}
    for b0,c0,d,e,s in parity(q,b,c,hi):
     cnt['parity']+=1
     b1,c1=b-b0,c-c0
     assert b0==b1 and min(b0,c0,c1)>=2
     if c0==c1:
      assert slack<=1 and p>=2*(b0+c0-1)-1
      # At least one parity mixed difference has its minimal size.
      # Both components equal one interval, hence all four common-step APs.
      C0=ap(0,c0,p)
      for x in range(p):
       C=lift(C0,ap(x,c1,p))
       for y in range(p):
        B0=ap(y,b0,p)
        for z in {(y+x)%p,(y-x)%p}:test(q,lift(B0,ap(z,b1,p)),C,hi,'balanced')
     else:
      assert abs(c0-c1)==1 and slack==1
      if c0<c1:continue # parity translation reduces to larger C0
      assert all((p-d[i])//2==e[i] for i in range(2))
      assert e[0]==e[1]==b0+c0-1<=p-2
      # C0-B0 and C0-B1 are critical in F_p. Vosper implies that C0,B0,B1
      # are common-step APs. C1 is a subset of the literal pool cut out by
      # containment of C1-B1 in E0 and C1-B0 in E1.
      C0=ap(0,c0,p)
      for y in range(p):
       B0=ap(y,b0,p); E0=diff(C0,B0,p)
       for z in range(p):
        B1=ap(z,b1,p); E1=diff(C0,B1,p)
        pool=[x for x in range(p) if diff({x},B1,p)<=E0 and diff({x},B0,p)<=E1]
        for X in combinations(pool,c1):test(q,lift(B0,B1),lift(C0,set(X)),hi,'unbalanced')
 print('counts',cnt,'composite',composite,'survivors',sorted(survivors))
 assert survivors=={(23,12,((0,1,2),(7,8,9,10,11))),(23,16,((0,1,2,3,4),(8,9,10,11)))}
 print('PASS')

if __name__=='__main__':run()
