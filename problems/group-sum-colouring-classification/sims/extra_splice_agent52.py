#!/usr/bin/env python3
"""Additional exact caps, using the previously published block-splice checker."""
from block_splice_agent52 import *
EXTRA_PRIMES = {(3, 5): [2, 5, 7, 13, 197, 1021], (4, 7): [3, 5, 7, 13, 193, 947, 68240860111, 1333131998173], (4, 9): [3, 5, 7, 17, 19, 29, 79, 151, 239, 701, 2267, 10193, 17393, 21871, 153997, 36992597, 94693993, 125272597, 458657509]}
EXTRA_CERTS = {68240860111: [3, [2, 3, 3, 5, 758231779]], 758231779: [2, [2, 3, 41, 661, 4663]], 1333131998173: [2, [2, 2, 3, 13, 1489, 5739233]], 5739233: [3, [2, 2, 2, 2, 2, 179351]], 36992597: [2, [2, 2, 61, 151609]], 94693993: [29, [2, 2, 2, 3, 1907, 2069]], 125272597: [2, [2, 2, 3, 10439383]], 10439383: [3, [2, 3, 1739897]], 1739897: [3, [2, 2, 2, 79, 2753]], 458657509: [2, [2, 2, 3, 113, 409, 827]]}
CERTS.update(EXTRA_CERTS)
if __name__=='__main__':
 total=[0,0,0,0]
 for (s,D),P in EXTRA_PRIMES.items():
  d=D-s;A=(1,coeff_complete(s,D),coeff_complete(s,D,((0,0),)))
  assert gcd(A[1],A[2])==1 and all(prove_prime(p) for p in P)
  smooth(d,P);smooth(A[2],P)
  rs=[1] if (s,D)==(3,5) else range(d)
  for r in rs:smooth(data(s,D,*A,r)[0][0],P)
  counts=[0,0,0,0]
  for p in P:
   if p==2:continue
   aa=block(s,D,p);b0=aa[0]*d;assert aa[2]%p
   rs=range(1,b0,2) if (s,D)==(3,5) else range(b0)
   ms=[data(s,D,*aa,r)[0][0] for r in rs];assert all(M>0 for M in ms)
   bound=max(vp(M,p) for M in ms);k=1
   while k<=bound or p**k<b0:
    j=p**k;counts[0]+=1
    if j<b0:
     x=max(s,(s*j+d-1)//d);assert cwin(s,x,j)%(j*j);counts[1]+=1
    else:
     r=j%b0;ok=[(j*L-M)%(p**(2*k+vp(b0,p)))!=0 for M,L,*_ in data(s,D,*aa,r)]
     assert any(ok),(s,D,p,k);counts[2]+=1;counts[3]+=not ok[0]
    k+=1
  total=[a+b for a,b in zip(total,counts)]
  print('s,D',s,D,'checks/small/splice/alternate',counts,flush=True)
 assert total==[29,4,25,0]
 print('PASS additional exact caps',total)
