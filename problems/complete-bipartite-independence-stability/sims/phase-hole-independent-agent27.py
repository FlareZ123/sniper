"""Independent exact inequalities for the three phase-hole gaps.
Uses the complex argument of exp(eta*x+i*delta)-1 for the middle gap,
not the triangle's q cosine identity. No floating-point arithmetic.
"""
from fractions import Fraction as F
from math import factorial

def atan_iv(t, n=22):
    p = sum(((-1)**j*t**(2*j+1)/F(2*j+1) for j in range(n)), F(0))
    q = p+(-1)**n*t**(2*n+1)/F(2*n+1)
    return min(p,q), max(p,q)
a,b=atan_iv(F(1,5)); c,d=atan_iv(F(1,239))
pl,pu=16*a-4*d,16*b-4*c
assert F('3.1415926535')<pl<pu<F('3.1415926536')
pl,pu=F('3.1415926535'),F('3.1415926536')

def exp_iv(t, n=35):
    assert 0<=t<n+2
    a=sum((t**j/F(factorial(j)) for j in range(n+1)),F(0))
    b=a+t**(n+1)/F(factorial(n+1))/(1-t/F(n+2))
    return a,b

def gap_iv(eta,x):
    a,b=exp_iv(x); c,d=exp_iv(eta*x)
    return a*(c-1),b*(d-1)

def sin_lo(t): return t-t**3/6

def logcos_hi(t):
    assert 0<=t*t/2<1
    return (t*t/2)/(1-t*t/2)

m=576828
k=756; eta=F(k,m)
assert m==763*k
assert gap_iv(eta,F(5))[1]<1
assert m*logcos_hi(pu/k)<5

k=757; eta=F(k,m)
T=lambda alpha:m*alpha**2/F(2*k*k)
assert T(2*pl/3)>F('2.207')
for x,d,y in [('2.207','.1103','4.624'),('4.624','.00982','4.936'),('4.936','.00719','4.944')]:
    x,d,y=F(x),F(d),F(y)
    assert exp_iv(x)[0]*sin_lo(d)>1, (x,d,y)
    assert T(pl-d)>y, (x,d,y)
assert gap_iv(eta,F('5.1'))[0]>1
assert T(3*pl-F('.00719'))>F('5.1')
x=F('4.944'); A=F(140); g=F('.913'); d=F('.003')
assert exp_iv(x)[0]>A and gap_iv(eta,x)[0]>g
assert (1-g*g)/(4*A*A)<sin_lo(d/2)**2
r=exp_iv(eta*F('5.1'))[1]
real_lo=eta*x-r*d*d/2
assert real_lo>0 and r*d/real_lo<F('.5')
assert 761<F(m,k)<762
assert d/eta+F('.5') < pl*(F(m,k)-761)

k=758; eta=F(k,m)
assert 760<F(m,k)<761
assert gap_iv(eta,F(5))[1]<F('.98')<1-F('.1')**2/2
assert 0<pu*(761-F(m,k))<F('.1')
assert m*logcos_hi(761*pu/m)<5
print('PASS: independent rational inequalities for gaps 756,757,758; middle excluded via complex argument')
