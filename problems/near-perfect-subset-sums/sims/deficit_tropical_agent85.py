#!/usr/bin/env python3
from math import comb,factorial
from fractions import Fraction as F
n=0
for c in range(1,32,2):
 b=(c-1)//2;W=(-1)**b*comb(c-1,b)
 for j in (1,3,7):
  for d in range(1,min(c,8)+1):
   t=(d-1)//2
   mu=sum((-1)**l*comb(c,l)*F(c-2*l,2)**(2*t) for l in range(b+1))/W
   for a in range(-d,j+d+1):
    const=[F(j,2)+h-a for h in range(1,d)]
    coeff=[F(1)]
    for x in const:
     p=[F(0)]*(len(coeff)+1)
     for i,v in enumerate(coeff):p[i]+=x*v;p[i+1]+=v
     coeff=p
    moment=[sum((-1)**l*comb(c,l)*F(c-2*l,2)**i for l in range(b+1))/W for i in range(d)]
    coeff=[v*moment[i]/factorial(d-1) for i,v in enumerate(coeff)]
    assert all(v==0 for v in coeff[2*t+1:])
    expected=mu/factorial(2*t)*(1 if d%2 else F(j+d,2)-a)
    assert coeff[2*t]==expected and expected!=0
    n+=1
print('signed leading coefficients:',n)
