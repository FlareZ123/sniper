from fractions import Fraction as F
from math import comb, factorial, prod, ceil
from functools import lru_cache
A=F(617,250); b=F(393,250); B=A/3; K=B*B; gamma=A*A/12
N=23; Q=7; S=30; D=16

def ff(n,k):return prod(range(n-k+1,n+1))
@lru_cache(None)
def supF(q,s):
 r=q+s
 if s==0:return F(1)
 lo=max(N,2*q+s)
 hi=max(lo,4*q+2*s,(4*q*q+s-1)//s)
 return max(F(ff(n-r,q),ff(n,r)) for n in range(lo,hi+1))

@lru_cache(None)
def Z(q,s):
 if not q:return F(int(s==0))
 return sum(Z(q-1,s-j)*F(1,j+2) for j in range(s+1))/q

@lru_cache(None)
def C(q,d):
 p=[F(1)]+[F(0)]*q
 for k in range(1,q+1):
  a=[comb(d*k,j)*b**j for j in range(min(q//k,d*k)+1)]
  p=[sum(p[i-k*j]*a[j] for j in range(min(i//k,len(a)-1)+1)) for i in range(q+1)]
 return p[q]+sum(F(i+1,2)*p[q-i] for i in range(1,q+1))

# explicit tails; x_j = A/j * zeta^(j-2), zeta=11 A/(2 N)
zeta=F(11,2)*A/N

def Xub(t):
 z=zeta*t
 assert z<1
 # 30 terms plus geometric upper tail replacing j by 32
 return sum(A*F(1,k+2)*z**k for k in range(30)) + A*F(1,32)*z**30/(1-z)

assert Xub(F(1)) < F(11,5)
assert Xub(F(7,5)) < 4
# e<11/4; sum_{q>=8} X^q/q! <= X^8/8!/(1-X/9)
x=F(11,5)
tailq=x**8/factorial(8)/(1-x/9)
tails=F(11,4)**4/F(7,5)**(S+1)
tail=tailq+tails
print('tails',float(tailq),float(tails),float(tail), flush=True)

@lru_cache(None)
def profile(q,s):return A**(q+s)*supF(q,s)*Z(q,s)

def bound(d,tail_defects=False):
 I=K*gamma**d
 pure=F(0)
 for q in range(1,Q+1):
  avg=A**q/(2**q*factorial(q))*K*gamma**max(0,d-2*q)
  high=F(factorial(q),2**q*ff(N,2*q))*A**(2*q)*C(q,d)**2*gamma**max(0,d-6*q)*K
  pure+=avg if tail_defects else min(avg,high)
 non=sum(profile(q,s)*(F(1) if q==1 and s>=N-2 else K*gamma**max(0,d-2*(q+s))) for q in range(1,Q+1) for s in range(1,S+1))
 return I,pure,non,tail

assert A<b*b and gamma<1 and K<1
for d in range(1,D+1):
 xs=bound(d, d==D)
 total=sum(xs)
 print(d,*(round(float(x),9) for x in xs),round(float(total),9),flush=True)
 assert total < F(81,100)**2, (d,total)
print('PASS: all n>=23, every defect count d>=1')
