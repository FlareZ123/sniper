from fractions import Fraction as F
from math import factorial
import sys
h=int(sys.argv[1]);M=10**35;Q=10**60
# Exact rational enclosure of log(2), by atanh(1/3).
L=2*sum(F(1,3**(2*k+1)*(2*k+1)) for k in range(80))
H=L+F(2,3**161*161)*F(9,8)
a=(L*Q).__floor__(); b=(H*Q).__ceil__();assert b==a+1
lo=F(a,Q);hi=F(b,Q)
print(h,M)
for r in range(h+1):
 for j in range(r+1):
  c=[F(0) for _ in range(h+1)]
  if r:c[r-1]+=r
  c[r]-=2*j
  for t in range(1,h-r+1):
   c[r+t-1]-=F(r+t,factorial(t))
   c[r+t]+=F(2*(j+1),factorial(t))
  upper=sum(x*(hi if x>0 else lo)**k for k,x in enumerate(c))
  print(r,j,(upper*M).__ceil__())
print('interval',a,b,Q,file=sys.stderr)
