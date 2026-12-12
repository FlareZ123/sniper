#!/usr/bin/env python3
"""Near-critical parity-fiber boundary theorem (e<=2). Exact row test."""
from collections import Counter
import sys
p=int(sys.argv[1]);maxe=2 if p>=53 else 1

def test(r):
 b,c,s,d,b0,b1,c0,c1,s0,s1=r;B=(b0,b1);C=(c0,c1);A=(b0+c0,b1+c1);S=(s0,s1);U=(p-s0,p-s1)
 for i in range(2):
  if C[i]==p and U[0] and d>U[0]-1+min(C[1-i],U[1]):return 'fullC'
 for i in range(2):
  if not(B[i] and C[i]):continue
  for j in range(2):
   z=i^j;e=S[z]-A[i]-B[j]+1
   if e<0 or e>maxe or min(A[i],B[j],U[z])<e+3:continue
   if d>e+1+min(C[1-j]-int(i==1-j),U[1-z]):return ('same' if i==j else 'cross',e)
 return 'keep'

if __name__=='__main__':
 cnt=Counter()
 for l in sys.stdin:
  r=tuple(map(int,l.split()));kind=test(r);cnt[kind]+=1
  if kind=='keep':print(*r)
 print(cnt,file=sys.stderr)
