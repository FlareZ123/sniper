#!/usr/bin/env python3
from math import comb
from fractions import Fraction as F
n=0
for j in range(1,16,2):
 for k in range(3,14,2):
  J=F(j+k,2)
  for a in range(-2*k,j+2*k+1):
   H=[F(j,2)+h-a for h in range(1,k)]
   e2=sum(H[u]*H[v] for u in range(len(H)) for v in range(u+1,len(H)))
   const=sum((F(h)-F(k,2))*(F(l)-F(k,2)) for h in range(1,k) for l in range(h+1,k))
   assert e2==comb(k-1,2)*(J-a)**2+const
   n+=1
print('next coefficients:',n)
