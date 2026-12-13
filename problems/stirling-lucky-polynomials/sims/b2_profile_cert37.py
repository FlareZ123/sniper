"""Finite exact cluster-profile certificate for the mixed two-positive theorem.
Each profile records the doubled count, adjacent edges, matching rank and
suffix-loss weights (and root-adjacency lower bound on the odd-unit count).
This relaxes all singleton placements/carries except the leading singleton
and the forced first root. No history enumeration is performed.
"""
from math import factorial as fac
from fractions import Fraction as F
from itertools import product
from functools import lru_cache
from b2_scalar37 import scalar, coefmax, caps

def residuals(hmax):
 for h in range(12,hmax+1):
  for a in range(h):
   for u in range(h-a):
    t=h+2-a-u
    if t<3:continue
    for L in range(a+1):
     aug=int(a==1 and L==1)
     D=1 if aug else fac(a+1)//(L+1)
     C=2*(a+u)-2-L-aug
     if (u+2)*(u+1)*coefmax(C)*fac(h-u)<=D*fac(h):continue
     for R in range((t+aug)//2+1):
      S=max(0,2*R+C)
      if (u+2)*(u+1)*S*(S+1)*fac(h-u)<=2*D*2**R*fac(h):continue
      for A in range(max(R,aug),min(2*R,t+aug-1)+1):
       for K in range(2,min(t,(2*h-t)//2+1,A+C,t+aug-A)+1):
        bound,_=scalar(h,a,u,L,R,A,K,aug)
        if bound>fac(h):yield h,a,u,L,R,A,K

# Tuple profile: (m, A, R, suffix-data for s=1 and s=2).
# Each suffix datum is (lost matching rank, remaining double adjacency,
# upper permitted number of rank-1 positive openings), or (-1,0,0) unavailable.
# Rank 1 at the higher of two adjacent positive labels is forbidden by
# positive-even propagation; we use only the necessary upper bound on rank1.
@lru_cache(None)
def profiles(maxm,first,aug):
 out=set()
 for m in range(1,maxm+1):
  for bits in product((0,1),repeat=m-1):
   # bits 1 = adjacent doubled labels, 0 = gap 2.
   def rank(k):
    run=1;R=0
    for bit in ((1,)*aug+bits[:k-1]):
     if bit:run+=1
     else:R+=run//2;run=1
    return R+run//2 if k else 0
   R=rank(m);data=[]
   for s in (1,2):
    if s>m-first:
     data.extend((-1,0,0));continue
    k=m-s
    data.extend((R-rank(k),sum(bits[:max(0,k-1)]),s-int(s==2 and bits[-1]==1)))
   out.add((m,sum(bits)+aug,R,sum(bits),*data))
 return tuple(sorted(out))

def check(cell):
 h,a,u,L,R,A,K=cell;t=h+2-a-u;aug=int(a==1 and L==1)
 D=1 if aug else fac(a+1)//(L+1)
 # scaled integral bound: scale = D*2^R*2 absorbs half weight for s=2
 scale=D*2**(R+1);Efac=(u+2)*(u+1)*fac(h-u)
 cap0=[scale*caps(h-1,z) for z in range(h+1)]
 cap1=[scale*caps(h,z) for z in range(h+1)]
 target=scale*fac(h)
 fs=profiles(t-K+1,1,aug);gs=profiles(t-K+1,0,0)
 maxbound=0;count=0;fails=[]
 def evaluate(ps):
  nonlocal maxbound,count
  count+=1
  # collect candidate suffix sets with weight and lower odd-unit constraint;
  # no rank-profile equality is assumed, only bounds on unit count.
  cs=[];base=t-2-sum(p[3] for p in ps)
  for i,p in enumerate(ps):
   if p[7]>=0:  # s=2 available
    zlo=max(1,base+p[3]-p[8])
    cs.append((i,-1,2**p[7],zlo))
   if p[4]<0:continue
   for j in range(i):
    q=ps[j]
    if q[4]<0:continue
    zlo=max(1,base+p[3]-p[5]+q[3]-q[5])
    cs.append((i,j,2**(1+p[4]+q[4]),zlo))
  even_bound=sum(w for _,_,w,_ in cs)*Efac
  if even_bound<=target:
   maxbound=max(maxbound,even_bound)
   return
  # First cluster is distinguished; any remaining cluster may be terminal.
  # We also allow no terminal even endpoint.
  for z in range(max(1,base),h+1):
   common=0;diff=[0]*K;term0=[0]*K
   for i,j,w,zlo in cs:
    if z<zlo:continue
    v0=min(Efac*w,cap0[z]);v1=min(Efac*w,cap1[z])
    common+=v0
    diff[i]+=v1-v0;term0[i]+=v0
    if j>=0:diff[j]+=v1-v0;term0[j]+=v0
   for term in range(1,K):
    if z==h-1:
     bound=min(common-term0[term],scale*fac(h-1))+term0[term]+diff[term]
    elif z==h:
     bound=min(common+diff[term],target)
    else:bound=common+diff[term]
    maxbound=max(maxbound,bound)
    if bound>target and len(fails)<5:fails.append((ps,z,term,F(bound,target)))
   bound=min(common,scale*fac(h-1)) if z==h-1 else common
   maxbound=max(maxbound,bound)
   if bound>target and len(fails)<5:fails.append((ps,z,None,F(bound,target)))
 def go(ps,lo,m,aa,rr,k):
  if k==0:
   if m==aa==rr==0:evaluate(ps)
   return
  if m<k or aa<0 or rr<0 or aa>m-k or not rr<=aa<=2*rr:return
  for ix in range(lo,len(gs)):
   p=gs[ix];s,b,c=p[:3]
   if s>m-k+1:break
   if b<=aa and c<=rr:go(ps+(p,),ix,m-s,aa-b,rr-c,k-1)
 for p in fs:
  m,aa,rr=p[:3]
  go((p,),0,t-m,A-aa,R-rr,K-1)
 return count,F(maxbound,target),fails

if __name__=='__main__':
 import sys
 hmax=int(sys.argv[1]) if len(sys.argv)>1 else 33
 total=0;bad=0;mx=0;cells=0
 for c in residuals(hmax):
  n,b,fail=check(c);total+=n;mx=max(mx,b);bad+=bool(fail);cells+=1
  print(c,'profiles',n,'bound',b,'fail',len(fail),flush=True)
  for f in fail[:2]:print('FAIL',f,flush=True)
 print('TOTAL',cells,'profiles',total,'bad cells',bad,'max ratio',mx,flush=True)
 assert bad==0
