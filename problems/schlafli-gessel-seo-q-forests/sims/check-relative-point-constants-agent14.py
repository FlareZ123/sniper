from fractions import Fraction as F
from math import factorial
p,R,r=F(100,101),F(87,100),F(1,1000)
z=F(874,1000)
N,M,J=1100,700,1000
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
assert am<1
assert N*am/(1-am)<F(57,257)**2
eta=F(57,200)
for s in (0,1,2):
    assert beta(N,s)<F(2,5)
    assert beta(2*N,s)<F(1,50000)
    b,t=F(2,5),F(1,50000)
    threshold=2*b*eta+(1+t)*eta**2+b*b/(1-t)
    assert threshold<F(1,2)
    print('s',s,'beta_N',float(beta(N,s)),'beta_2N',float(beta(2*N,s)),'bound',float(threshold))
print('sum bounds',float(U),float(W),'exp bounds',float(exp_upper(Fexp)),float(exp_upper(Dexp)))
print('PASS: all constants certified by rational comparisons')
