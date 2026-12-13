# Independent rational replay of the previously published Gaussian-error estimates.
from fractions import Fraction as F
from math import isqrt, factorial
def su(x):
    m=10**10
    return F(isqrt((x.numerator*m*m)//x.denominator)+1,m)
def sl(x):
    m=10**10
    return F(isqrt((x.numerator*m*m)//x.denominator),m)
def p32(x): return x*su(x)
def expm(x):
    x=F((1000*x.numerator)//x.denominator,1000)
    t=s=F(1)
    for k in range(1,61):
        t=t*x/k;s+=t
    return 1/s
piL=F(314159,100000); piU=F(22,7)
def G(m,x):
    if x==0:return F(1)
    f=F(1); w=1/sl(x)
    for j in range(1,m+1):
        f*=F(2*j-1,2)
        w+=x**(j-1)*su(x)/f
    return min(F(1),expm(x)*w/sl(piL))
T=F(40)
def L(a,q):
    return F(100,99)**5/T*p32(2/a)*(F(15,4)*F(26,45)/a**2*G(3,F(99,100)*a*T*q)+G(4,F(99,100)*a*T*q)/a**3)
small=L(F(37,40),0)+L(F(3,4),F(1,4))+p32(F(24,5))*G(1,5*T/24)+p32(F(8))*G(1,T/4)+p32(F(8,5))*G(1,5*T/8)+p32(2*piU*T)*expm(T/2)
print('small Gaussian bound',float(small));assert small<F(2,5)
s2l=sl(F(2));s2u=su(F(2));n=F(533)
def ss(t,s):return 1+4*s*t+16*t*t+24*s*t**3+36*t**4
def nn(t,s):return 4*t*t+8*s*t**3+16*t**4
def bb(t,s):return 4*s*t/9+16*t*t/3+16*s*t**3/3+16*t**4
def ll(t,s):return s*t+8*t*t+14*s*t**3+24*t**4
def bound(x,y):
    sl2=ss(x,s2l);su2=ss(y,s2u)
    a=3*bb(x,s2l)/(piU**2*su2);b=(2*s2l*x+12*s2l*x**3)/su2
    H=su(nn(y,s2u)/sl2); L=ll(x,s2l)/su2;a0=F(37,50)*L
    B0=(y/2+4*y*y/3)/sl(sl2)+H**2/2; K2=16*y*y/(27*sl2)
    return F(21,20)*p32(H/a0)/(n*a0)*(F(15,4)*B0/a0+F(105,16)*K2/a0**2)+p32(H/a)*G(1,n*a/4)+p32(H/L)*G(1,n*L/4)+p32(2*H/a)*expm(n*b/4)
import sys
cells=int(sys.argv[1]) if len(sys.argv)>1 else 2048
lo=F(1,5);hi=F(38,7);width=(hi-lo)/cells
best=F(0);pos=0
for i in range(cells):
    x=lo+i*width;y=x+width
    z=bound(x,y)
    if z>best:best=z;pos=i
assert best<F(34,100),(float(best),pos)
print('central Gaussian bound',float(best),'cells',cells,'worst',pos)
