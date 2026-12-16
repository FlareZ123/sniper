from fractions import Fraction
from math import factorial,isqrt
for p in range(3,897,2):
 if any(p%d==0 for d in range(2,isqrt(p)+1)):continue
 v=[]
 for k in range(p):
  x=Fraction(2*min(k,p-k)*333,106*p)
  y=sum((-1)**j*x**(2*j)/factorial(2*j) for j in range(11))
  z=y*10**6;v.append(-(-z.numerator//z.denominator))
 print(p,*v)
