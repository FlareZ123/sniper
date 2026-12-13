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
  a=row(n,l);p=2*l+2
  for u in [Fraction(0),Fraction(1,2),Fraction(1),Fraction(3),Fraction(10)]:
   r=1-u/n
   x=mp.mpf(u.numerator)/u.denominator
   act=ev(a,r)*mp.pi**(n+p)/(4*mp.mpf(n)**(p-1)*fac[n+1])
   model=mp.re((-1j)**n*mp.exp(1j*x*mp.log(n/mp.pi)/mp.pi-x/2)/mp.gamma(l+1+1j*x/mp.pi))
   print(l,n,u,'actual',mp.nstr(act,7),'model',mp.nstr(model,7),'err',mp.nstr(act-model,5))
