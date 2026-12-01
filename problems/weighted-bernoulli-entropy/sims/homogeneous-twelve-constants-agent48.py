from fractions import Fraction as F
from math import factorial
# Standard pi < 22/7 implies 1/sqrt(2*pi) > 3988/10000.
assert 2*F(22,7)*F(3988,10000)**2 < 1
# w0=sqrt(2/(pi*e))<.484 using standard pi>3.14159.
assert F(2)/(F(314159,100000)*sum(F(1,factorial(k)) for k in range(13)))<F(484,1000)**2
D=500
scale=10**10
phi=[]
for j in range(4*D):
    z=F((j+1)**2,2*D*D)
    E=sum(z**k/factorial(k) for k in range(41))
    E+=z**41/factorial(41)/(1-z/42)
    low=F(3988,10000)/E
    phi.append(low.numerator*scale//low.denominator)
# s-grid. C(s)=c(s)*s*(1-s^2)-(log(12)-c(s))*B(s).
z=F(2484,1000)
E=sum(z**k/factorial(k) for k in range(31))+z**31/factorial(31)/(1-z/32)
assert E<12
maxval=F(0); maxi=0
for i in range(D):
    a,b=F(i,D),F(i+1,D)
    cb=F(-1,10)+F(11,5)*b*b
    if cb<=0: continue
    mass=sum(max(0,i*i*j*j-D**4)*phi[j] for j in range(4*D))
    Bl=F(2*i*mass,D**6*scale)
    upper=cb*b*(1-a*a)-(F(2484,1000)-cb)*Bl
    if upper>maxval: maxval,maxi=upper,i
    assert upper<=F(225,1000),(i,upper)
assert sum(F(2398,1000)**k/factorial(k) for k in range(21))>11
assert F(484,1000)*(F(2398,1000)-F(10,11)+F(1,10))+F(225,1000)<F(995,1000)
print('PASS',D,4*D,'max upper',float(maxval),'interval',maxi)
