"""Finite exact arithmetic regressions, not the analytic proof."""
from fractions import Fraction as Q
from math import gcd

def ln_interval(r, n=160):
    r=Q(r)
    if r<1:
        a,b=ln_interval(1/r,n)
        return -b,-a
    t=(r-1)/(r+1)
    lo=2*sum((t**(2*j+1)/Q(2*j+1) for j in range(n)),Q(0))
    hi=lo+2*t**(2*n+1)/((2*n+1)*(1-t*t))
    return lo,hi

l2,u2=ln_interval(2)
l3,u3=ln_interval(3)
l10,u10=ln_interval(10)
_,u101=ln_interval(Q(101,100))
assert 3*u3+u2<4
C=Q(2323899191,10**10)
m=C-Q(5,6)+l2-(1+2*u10)/200-u101/2
assert m>0
q=2*m
exp_lo=1+q+q*q/2+q**3/6+q**4/24+q**5/120
assert (exp_lo-1)/4>Q(314,10000)
_,u_100_99=ln_interval(Q(100,99))
H_hi=2*u10/100+Q(99,100)*u_100_99
b=Q(1007,10000)
assert H_hi<l2
assert C-Q(5,6)+(1-b)*l2>(Q(1,2)-b)*H_hi
count=0
for a in range(5,502,2):
    for d in range(1,a):
        if a*a%d:
            continue
        b,c=a+d,a+a*a//d
        assert b*c==a*(b+c)
        h=gcd(b,c)
        x,y=b//h,c//h
        assert h%(x+y)==0
        g=h//(x+y)
        assert gcd(gcd(a,b),c)==g
        assert (a,b,c)==(g*x*y,g*x*(x+y),g*y*(x+y))
        assert x%2==y%2==g%2==1
        assert Q(b,a)==1+Q(x,y)
        assert Q(c,a)==1+Q(y,x)
        assert (100*(b-a)>a)==(y<100*x)
        count+=1
print("PASS: beta threshold > 3/4, natural density > 0.0314, log density > 0.1007; primitive triples",count)
