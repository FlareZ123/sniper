from fractions import Fraction as F
from math import factorial, isqrt
S=1024
def arctan_bounds(x,n):
 v=sum(((-1)**k*x**(2*k+1)/F(2*k+1) for k in range(n)), F(0)); w=v+(-1)**n*x**(2*n+1)/F(2*n+1)
 return min(v,w),max(v,w)
a,b=arctan_bounds(F(1,5),24);c,d=arctan_bounds(F(1,239),12)
lo,hi=16*a-4*d,16*b-4*c
assert F(3)<lo<hi<F(22,7)
PI=(lo+hi)/2
cs=[];ss=[]
for t in range(19):
 k=t if t<=9 else t-19
 x=2*PI*k/19
 # Taylor degree 32, with Lagrange remainder and 1-Lipschitz in angle.
 err=abs(x)**33/F(factorial(33)) + (hi-lo)*abs(k)/19
 co=sum(((-1)**j*x**(2*j)/F(factorial(2*j)) for j in range(17)),F(0))
 si=sum(((-1)**j*x**(2*j+1)/F(factorial(2*j+1)) for j in range(16)),F(0))
 # sin Taylor through degree32, zero even terms
 C=round(S*co);T=round(S*si)
 assert abs(F(C)-S*co)+S*err<1
 assert abs(F(T)-S*si)+S*err<1
 cs.append(C);ss.append(T)
print('cos',cs);print('sin',ss)
print('bound', (isqrt(154*S*S)+1+108)**2)
