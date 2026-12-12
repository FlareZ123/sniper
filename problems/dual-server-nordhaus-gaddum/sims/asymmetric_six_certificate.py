#!/usr/bin/env python3
"""Exact b=6 asymmetric-reference frontier and uniform order-49 cutoff."""
from fractions import Fraction as Q
from b5_mixture_certificate import H
from interleaved_agent1 import dense,low,hybrid,sequential,interleave
from stratified_frontier_agent1 import gamma_split2,gamma_split3,anchor3
D=10**8
# (n,e,d): theta, lambda, weighted color allocations (rT,bT,rX,bX,integer weight)
MIX={
 (38,2,9):(23616,519554,[(7,1,0,6,74203593),(7,2,0,5,25796407)]),
 (37,2,9):(41561,973242,[(6,1,0,6,41287726),(7,1,0,5,39057044),(7,1,0,6,19655230)]),
 (36,2,9):(51233,1069993,[(6,1,0,5,37244633),(7,1,0,5,62755367)]),
 (35,2,9):(44830,1053669,[(6,1,0,5,44552868),(7,1,0,5,55447132)])
}
# Four single-digit counts per minimum degree d=2,3,... (rT,bT,rX,bX).
REF={
 35:"1144 2113 2232 3223 5106 6106 7106",
 37:"1144 2113 2232 3223 5107 6106 7106",
 39:"1144 2113 2232 3223 4215 6107 7106",
 40:"1144 2114 2232 3223 3333 6107 7106 8106",
 41:"1144 2113 2232 3215 4216 6107 7107 8106",
 42:"1144 2113 2232 3215 4216 6107 7107 8106",
 43:"1144 2113 2232 3214 4216 5216 7107 8106",
 44:"1144 2113 2232 3215 4216 5216 7107 8106",
 45:"1144 2113 2232 3214 4216 5217 6216 8107",
 46:"1144 2113 2232 3214 4217 5217 6216 8107",
 47:"1144 2113 2232 3214 4217 5217 6217 7117",
 48:"1144 2113 2232 3214 4217 5217 6217 7117",
 49:"1144 2113 2232 3214 4217 5218 6217 7216",
 50:"1144 2113 2232 3214 4217 5218 6217 7216",
 51:"1144 2113 2222 3214 4217 5218 6218 7217",
 52:"1144 2113 2232 3214 4218 5218 6218 7217",
}

def mix2(n,e,d,A,w):
 key=(n,e,d)
 if key not in MIX:return False
 theta,lam,wt=MIX[key];M=n-e;p=M-d
 assert lam>=0 and sum(z for *_,z in wt)==D
 for r,s,x,y,z in wt:
  assert min(r,s,x,y)>=0 and r+s<=d and x+y<=p and z>0
  assert e==2 or r+x>0 and s+y>0
 def cost(g,h,j,a,r,s,x,y):
  k=r+s if g==0 else x+y;m=d if g==0 else p
  if k==m:return Q(1)
  T=d-(g==0);X=p-(g!=0)
  R=H(T,r,h)*H(X,x,j);B=H(T,s,h)*H(X,y,j)
  f=(R+B)/2 if a else R+B-H(T,r+s,h)*H(X,x+y,j)
  return Q(k,m)+Q(m-k,m)*f
 def bound(g,h,j,a):
  cross=j if g==0 else -h
  return (sum(z*cost(g,h,j,a,r,s,x,y) for r,s,x,y,z in wt)+theta*cross+lam*a)/D
 status=range(2) if w else (0,)
 T=max(bound(0,h,j,a) for h in range(2,d) for j in range(max(1,d-h),p+1) for a in status)
 X=max((bound(1,h,j,a) for h in range(2,d+1) for j in range(max(0,d-h),p-1) for a in status),default=Q(0))
 U=max(bound(2,d,0,a) for a in status)
 val=e+d*T+(p-1)*X+U-Q(lam*w,D)
 assert val<A+1,(key,val,A)
 return True

def ref(n,d,A,alloc):
 r,s,x,y=alloc;p=n-d
 assert r+s<=d and x+y<=p and min(alloc)>=0 and r+x>0 and s+y>0
 z=Q(r+s+x+y);mx=[Q(0)]*2
 for g,m in ((0,d),(1,p)):
  k=r+s if g==0 else x+y
  if k==m:continue
  T=d-(g==0);X=p-(g==1)
  for h in range(1,T+1):
   deg=max(d,A-d if h==1 else 0)
   j=max(1 if g==0 else 0,deg-h)
   if j>p-(0 if g==0 else 2):continue
   R=H(T,r,h)*H(X,x,j);B=H(T,s,h)*H(X,y,j);Z=H(T,r+s,h)*H(X,x+y,j)
   mx[g]=max(mx[g],R+B-Z)
 z+=(d-r-s)*mx[0]+Q(p-x-y,p)*(p-1)*mx[1]
 if r*s==0:z+=Q(p-x-y,p)
 assert z<A+1,(n,d,z,A)
 return z

def verify_q2(n):
 A=(n-1)//2
 for e,w in ((0,0),(2,4)):
  M=n-e
  for d in range(3,M):
   assert dense(M,e,w,d,A) or low(M,e,w,d,2,A) or hybrid(M,e,d,2,A) or mix2(n,e,d,A,w),(n,e,d)

def verify_ref(n):
 A=(n-1)//2;words=REF[n].split();L=next(d for d in range(2,n) if dense(n,0,0,d,A))
 assert len(words)==L-2
 for d,word in enumerate(words,2):
  assert len(word)==4
  ref(n,d,A,tuple(map(int,word)))
 assert all(dense(n,0,0,d,A) for d in range(L,n))
 return len(words)

def verify_high(n):
 cap=(n+2)//2
 for b in range(7,cap+1):
  A=3*(n-1)//b;a=sequential(n,b,0)
  if a<b:return b-1
  assert a<=A or interleave(n,b,0,A) is not None or gamma_split2(n,b,A) or anchor3(n,b,A) or gamma_split3(n,b,A),(n,b)
 return cap

if __name__=='__main__':
 for n in range(35,53):verify_q2(n)
 print('PASS b6 minimum common zero or >=2: 35..52')
 assert set(REF)=={35,37,*range(39,53)}
 total=sum(verify_ref(n) for n in sorted(REF))
 print('PASS b6 minimum common one: 35,37,39..52; single-reference witnesses',total)
 for n in range(49,53):print('PASS b>=7',n,'smaller invariant cap',verify_high(n))
 print('PASS uniform cutoff 49, combining earlier b<=4, b5 mixture, and n>=53')
