#!/usr/bin/env python3
# Exact rational endpoint comparisons in the Critic gap-bound proof.
from fractions import Fraction as F

def unit_log(x):
    assert 1 <= x <= 2
    z=(x-1)/(x+1)
    s=2*sum((z**(2*j+1)/F(2*j+1) for j in range(40)),F(0))
    return s,s+2*z**81/(81*(1-z*z))

l2,u2=unit_log(F(2))
def log_interval(x):
    x=F(x)
    if x<1:
        l,u=log_interval(1/x)
        return -u,-l
    k=0
    while x>=2:
        x/=2;k+=1
    l,u=unit_log(x)
    return l+k*l2,u+k*u2

def gt(x,y): assert log_interval(x)[0]>F(y)
def lt(x,y): assert log_interval(x)[1]<F(y)
t=F('11.5');T=F('11.52');U=F('12.8')
gt(2,F(2,3));lt(2,'.7');gt(3,1)
gt(100000,t);lt(100000,T);lt(360000,U)
lt(3*(t+F('.7')),F('.32')*t)
assert 1/(t+F('.7'))<F('.32')
assert 1+3*(t+F('.7'))/t<F('4.2')
lt('4.2','1.44')
assert F('1.82')<F('.159')*t and 12<F('1.159')*t
assert F('23.4')*F('1.32')*F('1.159')**2+F('.7')/t**4<42
assert 42*T**3<F('.65')*100000
assert F('.35')**2*100000>2+F(1,100000)
gt('.35','-1.05')
assert 1/(t-F('1.05'))+2/t<F('.27')
lt('.27','-1.30')
assert t-F('.92')>10
assert F('25.2')+F('.7')/t**4<26
assert 26*T**3<F('.4')*100000
assert t*t*(F(23,3)*t-85)>1
assert 51*U**2<8356 and 26*U**3<54526
assert F(18*2**60,41*8*3**41)<1
print('PASS: all exact rational/log endpoint comparisons for the gap bound and log tail')
# Safe unsquared branch with the even-exponent base signed to 1 mod 8.
assert 51*T**2<F('.068')*100000
lt('1.068','.066');gt('.6','-.511');gt(t-F('.511'),'2.39')
lt('2.08','.74');gt(8,'2.0794');lt(8,'2.08')
assert F(213,2)/F('2.0794')**4<F('5.7')
assert F('.066')+F('.7')-F('2.39')+F('1.38')<0
lt(180000,'12.11');lt(125000,'11.74')
def G(x): return 2+F('5.7')*(x+F('.066'))**2*max(x,F('12.48'))**2
assert G(F('12.11'))+26*F('12.11')**3<180000
assert G(F('11.74'))<125000
assert 2/(t+F('.066'))+2/t<1 and 3/t<1
print('PASS: favorable unsquared m=8 branch bounds')
