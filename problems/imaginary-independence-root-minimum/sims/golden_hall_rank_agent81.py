#!/usr/bin/env python3
from golden_hall_balanced_agent81 import topmax

def dp(n,tot,vals):
 d={0:0}
 for _ in range(n):
  z={}
  for a,v in d.items():
   for b,f in enumerate(vals):
    if a+b<=tot and f>0:z[a+b]=max(z.get(a+b,-1),v+f)
  d=z
 return d.get(tot,None)

def near_top_cap(q,r,M):
 c=r-q;best=0
 for S in range(max(0,M-q*q),min(q*c,M-q)+1):
  P=M-q-S
  a=dp(q,2*P+S,[topmax(q-1,r-1,M-1-d) for d in range(2*(q-1)+c+1)])
  b=dp(c,S,[topmax(q,r-1,M-e) for e in range(q+1)]) if c else 0
  if a is not None and b is not None:best=max(best,a+b)
 return best

if __name__=='__main__':
 for M,B in [(55,368),(64,212),(70,168),(78,104),(82,88)]:
  assert near_top_cap(9,13,M)==B
  print(M,B,'PASS')
