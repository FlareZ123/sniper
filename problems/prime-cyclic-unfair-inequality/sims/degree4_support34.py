#!/usr/bin/env python3
"""Exhaustive zero-run grammar for degree-four triple support, exact arithmetic."""
import math,itertools,sys
from collections import Counter

def prime(n):return n>=2 and all(n%d for d in range(2,math.isqrt(n)+1))
def comps(n,k):
 if k==1:
  if n>=1:yield (n,)
 elif k>1:
  for i in range(1,n-k+2):
   for s in comps(n-i,k-1):yield (i,)+s

def supports(q):
 for h in range(1,q//13+1):
  if (q-4*h)%9:continue
  L=(q-4*h)//9
  for k in range(h,L+1):
   for ls in comps(L,k):
    for ends in itertools.combinations(range(1,k),h-1):
     C={0};pos=0
     for j,l in enumerate(ls,1):
      pos+=9*l;C.add(pos%q)
      if j in ends or j==k:
       pos+=3;C.add(pos%q);pos+=1;C.add(pos%q)
     assert pos==q
     yield h,C

def gapgcd(q,C,d):
 s=sorted(x*pow(d,-1,q)%q for x in C)
 gaps=[(s[(i+1)%len(s)]-s[i])%q for i in range(len(s))]
 return math.gcd(*(x for x in gaps if x>1))
def test(q):
 n=0;bad=Counter();surv=Counter();example=None
 for h,C in supports(q):
  n+=1
  counts=Counter(sum((j-a)%q not in C for a in [0,1,4]) for j in range(q))
  assert counts[1]==0 and counts[0]==h,(q,h,C,counts)
  assert gapgcd(q,C,1)==3 and gapgcd(q,C,3)==3,(q,h,C)
  g=gapgcd(q,C,4)
  if g<=3:bad[g]+=1
  else:
   surv[(h,g)]+=1
   if example is None:example=sorted(C)
 return n,bad,surv,example
if __name__=='__main__':
 for q in range(11,int(sys.argv[1]) if len(sys.argv)>1 else 150):
  if not prime(q):continue
  n,b,s,e=test(q)
  print(q,n,dict(b),dict(s),e,flush=True)
