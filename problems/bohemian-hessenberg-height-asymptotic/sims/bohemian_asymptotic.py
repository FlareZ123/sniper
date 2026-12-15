"""Independent exact radical-series and coefficient recurrence checks.
Numerical asymptotic samples illustrate the theorem; they do not prove a limit.
Only Python standard library is needed.
"""
from fractions import Fraction as F
from math import factorial, sqrt, pi

ZERO=(F(0),F(0)); ONE=(F(1),F(0))
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def scale(a,c): return (a[0]*c,a[1]*c)
def mul(a,b): return (a[0]*b[0]+5*a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def inv(a): return scale((a[0],-a[1]),1/(a[0]**2-5*a[1]**2))
def q(a): return (F(a),F(0))
def sadd(a,b): return [add(x,y) for x,y in zip(a,b)]
def sscale(a,c): return [scale(x,c) for x in a]
def smul(a,b):
    out=[ZERO]*5
    for i,x in enumerate(a):
        for j,y in enumerate(b[:5-i]):out[i+j]=add(out[i+j],mul(x,y))
    return out

def spow(a,n):
    out=[ONE]+[ZERO]*4
    for _ in range(n):out=smul(out,a)
    return out

def normalized(a):
    return [mul(x,inv(a[0])) for x in a]

def log_deriv(a):
    y=normalized(a);y[0]=ZERO
    out=[ZERO]*5
    for j in range(1,5):out=sadd(out,sscale(spow(y,j),F((-1)**(j+1),j)))
    return [scale(out[k],factorial(k)) for k in range(1,5)]

# Expand sqrt(e^(2s)+4) directly by the binomial theorem, rather than
# implicit eigenvalue-series recursion as in the Lean check.
exp=[q(F(1,factorial(j))) for j in range(5)]
u=[ZERO]+[q(F(2**j,5*factorial(j))) for j in range(1,5)]
rad=[ZERO]*5;binom=F(1)
for j in range(5):
    if j:binom*=F(3-2*j,2*j)
    rad=sadd(rad,sscale(spow(u,j),binom))
rad=[mul((F(0),F(1)),x) for x in rad]
trace=exp.copy();trace[0]=q(3)
lam=sscale(sadd(trace,rad),F(1,2))
num=lam.copy();num[0]=add(num[0],q(-1))
mu,var,k3,k4=log_deriv(lam)
b1,b2,*_=sadd(log_deriv(num),sscale(log_deriv(rad),-1))
assert [mu,var,k3,k4]==[(F(1,2),F(-1,10)),(F(0),F(3,25)),(F(0),F(11,125)),(F(0),F(-3,125))]
assert [b1,b2]==[(F(-1,5),F(1,5)),(F(-8,25),F(4,25))]
shift=add(b1,scale(mul(k3,inv(var)),F(-1,2)))
K=add(add(scale(mul(k4,inv(mul(var,var))),F(1,8)),scale(mul(b2,inv(var)),F(-1,2))),scale(mul(mul(k3,k3),inv(mul(mul(var,var),var))),F(-1,12)))
assert shift==(F(-17,30),F(1,5))
assert K==(F(-2,3),F(487,3240))

# Independent positive-coefficient recurrence by transfer matrix.
U=[1];V=[0];f,g=1,1 # F_(2n+1), F_(2n+2) at n=0
M=0.5-sqrt(5)/10;v=3*sqrt(5)/25;d0=-17/30+sqrt(5)/5;k0=-2/3+487*sqrt(5)/3240;C=1/sqrt(2*pi*v)
for n in range(1,1001):
    V=[a+b for a,b in zip(U,V)]+[0]
    U=[a+b for a,b in zip([0]+U,V)]
    f,g=f+g,f+2*g
    assert sum(U)==f
    if n in (10,30,100,300,1000):
        height=max(U);dist=abs(n*M+d0-round(n*M+d0))
        observed=(height/f)*sqrt(n)/C
        predicted=1+(k0-dist*dist/(2*v))/n
        print(n, 'height-normalized/C=', observed, 'n^2 residual=', n*n*(observed-predicted))
print('PASS: exact algebraic cumulants, 1000 Fibonacci totals and finite numerical illustration')
