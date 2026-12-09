# Exact rational constants for finite-to-infinite differential Loewner comparison.
from fractions import Fraction as F
from math import factorial
p,R,r=F(100,101),F(87,100),F(1,1000)
z=F(874,1000)
N,M,J=1300,800,1000
S=2**80
def ceil(x): return -(-x.numerator//x.denominator)
def up(x): return F(ceil(x*S),S)
def exp_upper(x, n=20):
    assert 0<=x<n+2
    return sum((x**k/F(factorial(k)) for k in range(n+1)),F(0)) + x**(n+1)/factorial(n+1)/(1-x/F(n+2))
a=p*(1+z*r)
assert a<1
v=p; U=F(0)
for j in range(1,J+1):
    U+=up(v/(1-R*v)); v*=p
U+=v/((1-p)*(1-R*v))
v=p; W=F(0)
for j in range(J):
    W+=up(v/(1-a*v)); v*=p*p
W+=v/((1-p*p)*(1-a*v))
assert U<240 and W<240
u=R*r/(1-z*r)
Fexp=R*z*r/(1-z*r)*240+(u/(1-p))/(1-u)
Dexp=p*z*r*240
assert exp_upper(Fexp)<F(4,3)
assert exp_upper(Dexp)<F(5,4)
C=F(25,6)
def beta(n,s):
    t=2*p**(s+n)/r
    assert t<1
    ans=C*(1+z*r)**(s+n-1)*t/(1-t)
    if s==0: ans*= (1+z*r)/(1-z*r)
    return ans
am=p**(2*(M+1))/(1-p*p)
eta=F(1,10)
assert am<1
assert N*am/(1-am)<(eta/(1+eta))**2
# Cauchy's derivative estimate at radius .0004: 1+1/(alpha eps)=7/2.
alpha,eps=1000,F(4,10000)
assert F(8736,10000)+eps==z
factor=1+1/(alpha*eps)
b,t=F(1,4),F(1,100000)
for s in (0,1,2):
    assert factor*beta(N,s)<b
    assert factor*beta(2*N,s)<t
    h=F(1,4)-2*b*eta-(1+t)*eta**2
    d=1-t
    gap=F(1,20)
    assert h>gap and d>gap and (h-gap)*(d-gap)>b*b
    print('s',s,'beta_N',float(factor*beta(N,s)),'beta_2N',float(factor*beta(2*N,s)))
print('PASS: both B and B-Bprime/1000 have infinite relative gap >= lambda G/20 under finite gap lambda G/4')
