#!/usr/bin/env python3
"""Near-critical fiber reduction in C2 x Fp, exact finite hull geometry.
Inverse hypotheses: e=0 Vosper; e=1 Hamidoune--Rodseth; e=2
Hamidoune--Serra--Zemor (p>=53). All use conservative min(a,b,u)>=e+3.
For same parity use A9 single-hull bound e+1. For cross parity derive a
safe cap by all common-step hull pairs and monochromatic adjacent blocks.
"""
from functools import lru_cache
from itertools import combinations
from collections import Counter
import sys
p=int(sys.argv[1]);maxe=2 if p>=53 else 1
F=(1<<p)-1

def rot(x,v):return ((x<<v)|(x>>(p-v)))&F

def masks(a,h):
 L=a+h;full=(1<<L)-1
 for H in combinations(range(1,L-1),h):yield full^sum(1<<x for x in H)

def positions(x):
 while x:
  b=x&-x;yield b.bit_length()-1;x^=b

def b_masks(b,h,H):
 # Only holes in the first H or last H positions can affect the sumset.
 # Any other h-j holes may be placed arbitrarily in the middle.
 L=b+h;ends=sorted((set(range(1,H))|set(range(L-H,L-1)))&set(range(1,L-1)))
 middle=[x for x in range(1,L-1) if x not in ends];full=(1<<L)-1
 for j in range(h+1):
  if h-j>len(middle):continue
  for hs in combinations(ends,j):yield full^sum(1<<x for x in hs)^sum(1<<x for x in middle[:h-j])

@lru_cache(None)
def caps(a,b,e):
 s=a+b-1+e;ans=[0]*(a+1)
 for ha in range(e+1):
  for hb in range(e+1):
   H=ha+hb;LA=a+ha;LB=b+hb
   assert min(LA,LB)>H and LA+LB-1<=p
   BM=list(b_masks(b,hb,H))
   for A in masks(a,ha):
    ax=list(positions(A));gaps=[y-x for x,y in zip(ax,ax[1:])];vv=set(gaps)
    for B in BM:
     T=0
     for y in positions(B):T|=A<<y
     r=s-T.bit_count();ee=e-r
     if r<0 or max(ha,hb)>ee:continue
     weights={v:(rot(T,v)&~T).bit_count()+r for v in vv}
     for D in set(weights.values()):
      if D<=min(ans[1:-1]):continue
      poss=1;block=1
      for v in gaps:
       if weights[v]>=D:poss|=poss<<block;block=1
       else:block+=1
      poss|=poss<<block
      for bi in range(1,a):
       if poss>>bi&1:ans[bi]=max(ans[bi],D)
 return tuple(ans)

def test(r):
 b,c,s,d,b0,b1,c0,c1,s0,s1=r;B=(b0,b1);C=(c0,c1);A=(b0+c0,b1+c1);S=(s0,s1);U=(p-s0,p-s1)
 # If all C is a full prime fiber, the ordinary diagonal is necessarily
 # attained in every nonempty even complement. This rejects the special p43 row.
 for i in range(2):
  if C[i]==p and U[0] and d>U[0]-1+min(C[1-i],U[1]):return 'fullC'
 for i in range(2):
  if not(B[i] and C[i]):continue
  for j in range(2):
   z=i^j;e=S[z]-A[i]-B[j]+1
   if e<0 or e>maxe or min(A[i],B[j],U[z])<e+3:continue
   other=min(C[1-j]-int(i==1-j),U[1-z]);D=d-other
   if D<=0:continue
   if i==j:
    if D>e+1:return ('same',e)
   elif D>2*e+1:return ('cross-basic',e)
   elif D>caps(A[i],B[j],e)[B[i]]:return ('cross-block',e)
 return 'keep'

if __name__=='__main__':
 cnt=Counter()
 for l in sys.stdin:
  r=tuple(map(int,l.split()));kind=test(r);cnt[kind]+=1
  if kind=='keep':print(*r)
 print(cnt,'cache',caps.cache_info(),file=sys.stderr)
