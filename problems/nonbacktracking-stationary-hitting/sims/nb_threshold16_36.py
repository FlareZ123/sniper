from fractions import Fraction as Q
from math import factorial
D=2**16
s=256
x=Q(21,8)
exp_upper=sum(x**j/factorial(j) for j in range(13)) + x**13/factorial(13)/(1-x/14)
assert exp_upper < 1+5*x
def log_bounds(a):
    z=Q(a-1,a+1)
    t=2*sum(z**(2*j+1)/(2*j+1) for j in range(12))
    return t,t+2*z**25/(25*(1-z*z))
l2,u2=log_bounds(2); l3,u3=log_bounds(3)
assert l2>Q(69,100) and u2<Q(7,10) and u3<Q(11,10)
assert u3+9*u2<Q(15,2)
g=Q(15,s)+(3+Q(16,7)*(1+Q(15,2)))*(Q(2,s)+Q(16,D))+Q(128,D)+6*(1+Q(56,5))/D
h=8*(1+Q(28,5))/s+(18+6*(1+Q(56,5)))/D
assert g<Q(243,1000) and h<Q(243,1000)
assert Q(11,4)*Q(256,255)+12<15
assert Q(2,3)*Q(243,1000)+Q(20,3*D)+Q(8,D)<Q(163,1000)
assert Q(2,3)+Q(163,1000)+Q(100,597)<Q(998,1000)
assert Q(1,2)+Q(1,3)+Q(163,1000)+Q(200,3*D)<Q(998,1000)
assert 1-Q(4,D*D)-Q(3,D)>Q(999,1000)
assert Q(1,1000*D)>Q(1,100*D*D)
assert Q(1,3)*(1-Q(4,D*D))-Q(462*3+4,3*D)>Q(1,4)
print('PASS: exact rational exponential, logarithmic, error, load and margin bounds at D=65536')
print('g upper',g,'h upper',h)
