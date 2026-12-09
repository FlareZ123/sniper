"""Exact certificate: finite odd regular circuits lose at a_c, m=3,...,199."""
from fractions import Fraction as F
from math import isqrt, comb, factorial, sqrt
from time import perf_counter
S=10**14
T=10**9
def sqrt_bounds(x):
    x=F(x); q=isqrt(x.numerator*S*S//x.denominator)
    return F(q,S), F(q+1,S)
def exp_upper(x):
    assert 0<=x<=1
    lo=sum(x**j/F(factorial(j)) for j in range(19))
    return lo+x**19/F(factorial(19))/(1-x/20)
lo17,hi17=sqrt_bounds(17)
alo,ahi=(lo17-1)/4,(hi17-1)/4
blo,bhi=1-ahi,1-alo
brootlo=sqrt_bounds(blo)[0]
a=(sqrt(17)-1)/4
b=1-a
worst=(F(0),0)
start=perf_counter()
for m in range(3,200,2):
    c=F(m*m-1,m)
    # Float arithmetic only proposes a point. Every bound below is exact.
    coef=[comb(m,j)*a**j*b**(m-j)*sqrt(1-j/m) for j in range(m)]
    def d_float(t):
        P=sum(coef[j]*t**j for j in range(m))
        D=sum(j*coef[j]*t**(j-1) for j in range(1,m))
        return D/P-a*float(c)*t
    l,h=.5,1.
    for _ in range(45):
        mid=(l+h)/2
        if d_float(mid)>0:l=mid
        else:h=mid
    t=F(round((l+h)*T/2),T)
    assert F(1,2)<=t<=1
    plo=phi=dlo=dhi=F(0)
    for j in range(m):
        sl,sh=sqrt_bounds(1-F(j,m))
        zlo=comb(m,j)*alo**j*blo**(m-j)*sl*t**j
        zhi=comb(m,j)*ahi**j*bhi**(m-j)*sh*t**j
        plo+=zlo;phi+=zhi
        if j:
            dlo+=j*zlo/t;dhi+=j*zhi/t
    dlow=dlo/phi-ahi*c*t
    dhigh=dhi/plo-alo*c*t
    db=max(abs(dlow),abs(dhigh))
    x=ahi*(m-c*t*t)/2+db*db/(2*alo*c)
    def up(x): return F(-(-x.numerator*S//x.denominator),S)
    x=up(x)
    upper=up(phi/brootlo)*exp_upper(x)
    assert upper<1, (m,float(upper),float(t),float(db))
    if upper>worst[0]:worst=(upper,m)
print('PASS: 99 odd circuits m=3..199; largest certified upper at m=',worst[1], 'upper approx=',float(worst[0]),'seconds=',perf_counter()-start)
