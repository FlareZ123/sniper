from fractions import Fraction as F
from math import factorial, isqrt

Q=10**9
P=10**15
PL=F(3141592653589793,P)
PH=PL+F(1,P)

def atan_bounds(q,n):
    s=sum((F((-1)**k,(2*k+1)*q**(2*k+1)) for k in range(n)),F(0))
    t=s+F((-1)**n,(2*n+1)*q**(2*n+1))
    return min(s,t),max(s,t)

a,b=atan_bounds(5,20)
c,e=atan_bounds(239,10)
assert PL<16*a-4*e and 16*b-4*c<PH
ERR=F(1,P)+F(4**34,factorial(34))

def floor_sqrt_q(r):
    return isqrt((r.numerator*Q*Q)//r.denominator)

def half_abs(xlo,xhi):
    l=max(F(0),xlo,-xhi)
    h=max(abs(xlo),abs(xhi))
    return floor_sqrt_q(l),floor_sqrt_q(h)+1

def cycle(n):
    low=high=0
    for j in range(n//2+1):
        x=2*j*PL/n
        x2=x*x
        term=F(1)
        s=term
        for k in range(1,17):
            term=-term*x2/((2*k-1)*2*k)
            s+=term
        lo,hi=half_abs(1+4*(s-ERR),1+4*(s+ERR))
        w=1 if j==0 or 2*j==n else 2
        low+=w*lo
        high+=w*hi
    return low,high

def sqrt_q(n):
    v=isqrt(n*Q*Q)
    return v,v+1

s5,S5=sqrt_q(5)
s3,S3=sqrt_q(3)
lo3,hi3=s5+2*Q,S5+2*Q
worst=None
for n in range(6,100):
    lo,hi=cycle(n)
    a,j=divmod(n,3)
    if n==7:
        assert 3*hi<7*lo3
        assert hi<2*lo3+s3
        L7,H7=lo,hi
        continue
    margin=lo-a*hi3-j*S3
    assert margin>0,(n,margin)
    if worst is None or margin<worst[0]:worst=margin,n
assert s5+4*floor_sqrt_q(F(s5,Q))+L7>4*hi3
assert lo3+s3+2*L7>6*hi3
lo512,hi512=cycle(512)
assert 100*lo512>=153*512*Q
assert F(153,100)-F(8,512)-F(8,100)>F(17,12)+F(1,100)
print('checked',93,'cycle comparisons; min scaled margin',worst,
      'C7 bounds',L7,H7,'grid mean lower',lo512/(512*Q))
