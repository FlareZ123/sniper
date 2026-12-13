import math
from fractions import Fraction
import mpmath as mp
mp.mp.dps=50
NMAX=300
S=[[0]*(NMAX+2) for _ in range(NMAX+2)];S[0][0]=1
for n in range(1,NMAX+2):
 for j in range(1,n+1):S[n][j]=j*S[n-1][j]+S[n-1][j-1]
fac=[math.factorial(j) for j in range(NMAX+2)]
def row(n,l):
 return [sum((j+1)**l*fac[j]*fac[j+1]*S[k+1][j+1]*S[n-k+1][j+1] for j in range(min(k,n-k)+1)) for k in range(n+1)]
def ev(a,r):
 p,q=r.numerator,r.denominator
 n=len(a)-1
 return mp.mpf(sum(c*(-p)**k*q**(n-k) for k,c in enumerate(a)))/q**n
for l in [0,1]:
 for n in [20,50,100,200,300]:
  a=row(n,l)
  for frac in [Fraction(1,100),Fraction(1,10),Fraction(1,2),Fraction(9,10),Fraction(99,100)]:
   r=mp.mpf(frac.numerator)/frac.denominator
   alpha=-mp.log(r)-(1-r)/r*mp.log(1-r)
   rho=abs(alpha+1j*mp.pi);theta=mp.arg(alpha+1j*mp.pi)
   amp=-2*mp.sqrt(2*mp.pi)*mp.mpf(n)**(l+mp.mpf('.5'))/(r*(1-r)**(l+mp.mpf('.5'))*rho**(n+l+mp.mpf('2.5')))
   actual=ev(a,frac)/(fac[n+1]*amp)
   model=mp.cos((n+l+mp.mpf('2.5'))*theta)
   print(l,n,frac,'actual',mp.nstr(actual,7),'model',mp.nstr(model,7),'err',mp.nstr(actual-model,5))
