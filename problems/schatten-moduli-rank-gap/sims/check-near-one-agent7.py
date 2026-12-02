"""Exact coefficient certificate for near-one rank gap (Python standard library)."""
from fractions import Fraction as F

def add(a,b):
    return [[x+y for x,y in zip(r,s)] for r,s in zip(a,b)]
def mul(a,b):
    return [[sum(x*y for x,y in zip(r,c)) for c in zip(*b)] for r in a]
def tr(a):
    return sum(a[i][i] for i in range(len(a)))
def diag(xs):
    return [[x if i==j else F(0) for j in range(len(xs))] for i,x in enumerate(xs)]
def neg(a):
    return [[-x for x in r] for r in a]
def skew(a,b,c):
    return [[F(0),a,b],[-a,F(0),c],[-b,-c,F(0)]]
def log_interval(x,n=40):
    y=(x-1)/(x+1)
    lo=2*sum(y**(2*k+1)/F(2*k+1) for k in range(n))
    hi=lo+2*y**(2*n+1)/((2*n+1)*(1-y*y))
    return lo,hi

B=diag([F(1),F(169,16),F(1,49)])
w=[F(7),F(91,4),F(1,7)]
H=[[x*y/99 for y in w] for x in w]
H2=add(B,neg(H))
Ks=[skew(F(-663,1000),F(7,1000),F(36,1000)),
    skew(F(639,1000),F(-1948,1000),F(-625,1000))]
M=add(mul(Ks[0],H),mul(Ks[1],H2))
C=(tr(mul(mul(Ks[0],Ks[0]),H))+tr(mul(mul(Ks[1],Ks[1]),H2)))/2
l2,u2=log_interval(F(13,4))
l3,u3=log_interval(F(7))
bounds=[(F(0),F(0)),(2*l2,2*u2),(-2*u3,-2*l3)]
lo=(C+sum(min(M[i][i]*a,M[i][i]*b) for i,(a,b) in enumerate(bounds)))/tr(B)
hi=(C+sum(max(M[i][i]*a,M[i][i]*b) for i,(a,b) in enumerate(bounds)))/tr(B)
def check(test):
    if not test:
        raise ArithmeticError("certificate failed")
check([M[i][i] for i in range(3)]==[F(-410777,198000),F(837967,396000),F(-5471,132000)])
check(C==F(-399681721973,155232000000))
check(F(2222946646678,10**13)<lo<=hi<F(2222946646680,10**13))
check(F(111,500)<lo<=hi<F(223,1000))
check(F(1,2)*F(125,188)**2==F(15625,70688))
check(F(111,500)-F(15625,70688)>F(352,10**6))
print("PASS: exact near-one rank gap coefficient and interval margin")
