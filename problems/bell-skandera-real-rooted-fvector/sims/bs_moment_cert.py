"""Exact elimination of the remaining d=19,20 codimension-two tuples.
Every coefficient is rational; interval lower bound uses atanh log series.
"""
from fractions import Fraction as F
from functools import lru_cache
import balanced7 as base
# Coefficients (c0,c1,c2,c3,c4) in units 1/10000 for
# c0+c1*x+c2/x+c3/x**2+c4*log(x)-log(abs(x-1)) >= 0.
# c0 includes a positive cushion 0.1 over approximate optimizer.
C={
 (19,45,1):(-50104,-2825,43329,-841,51287),
 (19,45,2):(-100137,-6742,96271,-3447,102800),
 (19,46,1):(-49422,-2774,42638,-812,50608),
 (19,46,2):(-96412,-6442,92237,-3240,98886),
 (20,47,1):(-51188,-2790,44227,-827,52174),
 (20,47,2):(-101739,-6593,97530,-3370,104064),
 (20,48,1):(-50927,-2773,43951,-806,51925),
 (20,48,2):(-99187,-6397,94757,-3215,101411),
 (20,49,1):(-50007,-2706,43031,-774,51004),
 (20,49,2):(-94597,-6041,89842,-2993,96587),
}

def log_unit(x):
 assert 1<=x<=2
 z=(x-1)/(x+1);z2=z*z;p=z;s=F(0)
 for j in range(12):s+=2*p/(2*j+1);p*=z2
 return s,s+2*p/(25*(1-z2))
LOG2=log_unit(F(2))
@lru_cache(maxsize=50000)
def log_bounds(x):
 assert x>0
 k=0
 while x<1:x*=2;k-=1
 while x>=2:x/=2;k+=1
 l,u=log_unit(x);a,b=LOG2
 return (l+k*(a if k>=0 else b),u+k*(b if k>=0 else a))

def cert(d,b,S,N):
 c0,c1,c2,c3,c4=map(lambda x:F(x,10000),C[d,b,N]);c0+=F(1,5);assert c1<0<c2 and c3<0<c4
 todo=[(F(N,b),F(S))];cnt=0;worst=F(100)
 while todo:
  L,U=todo.pop();M=max(abs(L-1),abs(U-1));assert M>0
  lower=c0+c1*U+c2/U+c3/L**2+c4*log_bounds(L)[0]-log_bounds(M)[1]
  if lower>=0:cnt+=1;worst=min(worst,lower);continue
  assert U-L>F(1,2**30),(d,b,N,L,U,float(lower))
  mid=(L+U)/2;todo.extend(((L,mid),(mid,U)))
 return cnt,float(worst)

PAIRS=((19,431,45,34),(19,440,46,34),(20,476,47,36),(20,485,48,36),(20,486,48,36),(20,495,49,36))
if __name__=='__main__':
 for d,a,b,S in PAIRS:
  assert not base.trace_bound_ok(d,d-2,F(a),F(b+1),S) or not base.minroot_ok(d,d-2,F(a),F(b+1))
  # Newton: N <= b**2 (d-1)/(2*d*a)
  for N in range(1,b*b*(d-1)//(2*d*a)+1):
   c0,c1,c2,c3,c4=map(lambda x:F(x,10000),C[d,b,N]);c0+=F(1,5)
   count,worst=cert(d,b,S,N)
   upper=c0*d+c1*S+c2*F(b,N)+c3*F(b*b-2*a*N,N*N)+c4*log_bounds(F(N))[1]
   assert upper<0,(d,a,b,N,float(upper))
   print('PASS',d,a,b,S,N,count,worst,float(upper),flush=True)
