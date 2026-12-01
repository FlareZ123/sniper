"""Exact degree-two triangle-free threshold certificate."""
from fractions import Fraction as F
from math import factorial
P=10**15;PL=F(3141592653589793,P);PH=PL+F(1,P)

def atan_bounds(q,n):
    s=sum((F((-1)**k,(2*k+1)*q**(2*k+1)) for k in range(n)),F(0));t=s+F((-1)**n,(2*n+1)*q**(2*n+1));return min(s,t),max(s,t)
a,b=atan_bounds(5,20); c,e=atan_bounds(239,10)
assert PL<16*a-4*e and 16*b-4*c<PH and PH<F(22,7)
ERR=F(1,P)+F(4**34,factorial(34))

def abs_bounds(n,j):
    x=2*j*PL/n;term=F(1);s=term
    for k in range(1,17):term=-term*x*x/((2*k-1)*2*k);s+=term
    lo,hi=1+4*(s-ERR),1+4*(s+ERR)
    return max(F(0),lo,-hi),max(abs(lo),abs(hi))

def iroot(n,k):
    lo=0;hi=1<<((n.bit_length()+k-1)//k)
    while hi-lo>1:
        m=(lo+hi)//2
        if m**k<=n:lo=m
        else:hi=m
    return lo

def pow_bounds(x,p,q):
    S=10**12
    t=x**p*S**q
    a=iroot(t.numerator//t.denominator,q)
    return F(a,S),F(a+1,S)

def cycle(n,p=1,q=1):
    l=u=F(0)
    for j in range(n//2+1):
        a,b=abs_bounds(n,j);w=1 if j==0 or 2*j==n else 2
        if p!=q:a=pow_bounds(a,p,q)[0];b=pow_bounds(b,p,q)[1]
        l+=w*a;u+=w*b
    return l/n,u/n
worst=None
for n in range(5,132):
    lo,hi=cycle(n)
    if n==7:assert hi<F(5,2)
    else:
        assert lo>F(5,2)+F(1,1000)
        v=lo-F(5,2)
        if worst is None or v<worst[0]:worst=v,n
assert F(3872,1000)**2<15
assert F(7,11)*(F(3872,1000)+F(1,4))-F(16,132)>F(5,2)+F(1,1000)
assert cycle(7,11,10)[0]>(pow_bounds(F(5),11,10)[1]+pow_bounds(F(3),11,10)[1]+2)/4
print('finite C_l comparisons',126,'non-C7, min margin',float(worst[0]),'at',worst[1],'; exact infinite tail and C7 sign brackets pass')
