#!/usr/bin/env python3
"""Exact rational enclosure proving two and only two K' zeros on [1,2].
No floating-point calculations or imported special-function libraries.
"""
from fractions import Fraction as Q

def log_bounds(x, terms=18):
    k=0; y=x
    while y>=2: y/=2; k+=1
    while y<1: y*=2; k-=1
    def series(t):
        p=sum((2*t**(2*j+1)/Q(2*j+1) for j in range(terms)),Q(0))
        return p,p+2*t**(2*terms+1)/(Q(2*terms+1)*(1-t*t))
    a,b=series(Q(1,3)); c,d=series((y-1)/(y+1))
    return (k*a+c,k*b+d) if k>=0 else (k*b+c,k*a+d)

def squared_range(l,u,center):
    lo=Q(0) if l<=center<=u else min((l-center)**2,(u-center)**2)
    hi=max((l-center)**2,(u-center)**2)
    return lo,hi

def product_div_interval(glo,ghi,x0,x1,power):
    return min(glo/x0**power,glo/x1**power),max(ghi/x0**power,ghi/x1**power)

def bounds(x0,x1,derivative=False):
    l,_=log_bounds(x0); _,u=log_bounds(x1)
    if derivative:
        a,b=squared_range(l,u,Q(3,2)); glo=2*(a-Q(5,4)); ghi=2*(b-Q(5,4)); power=3
    else:
        a,b=squared_range(l,u,Q(1)); glo=1-b; ghi=1-a; power=2
    return product_div_interval(glo,ghi,x0,x1,power)

def kp_point(q):
    lo=hi=Q(0)
    for i in range(16):
        a,b=bounds(q+i,q+i);lo+=a;hi+=b
    a=q+16; l,u=log_bounds(a)
    lo+=-u*u/a+bounds(a,a)[0]
    hi+=-l*l/a
    return lo,hi

def kpp_interval(q0,q1,upper):
    n=32
    s=sum((bounds(q0+i,q1+i,True)[int(upper)] for i in range(n)),Q(0))
    if upper:
        a=q0+n;b=q1+n;_,u=log_bounds(b)
        s+=u*(u-2)/a**2+bounds(a,b,True)[1]
    return s # lower tail >=0 for a>=33

def kp_interval_lower(q0,q1):
    n=32
    s=sum((bounds(q0+i,q1+i)[0] for i in range(n)),Q(0))
    a=q0+n;b=q1+n;_,u=log_bounds(b)
    return s-u*u/a+bounds(a,b)[0]

assert -Q(1,8)<kp_point(Q(1))[0]<kp_point(Q(1))[1]<-Q(1,10)
assert Q(1,16)<kp_point(Q(5,4))[0]
assert Q(1,30)<kp_point(Q(3,2))[0]
assert kp_point(Q(7,4))[1]<-Q(1,40)
assert kpp_interval(Q(1),Q(5,4),False)>Q(1,40)
assert kpp_interval(Q(3,2),Q(2),True)<-Q(1,8)
assert min(kp_interval_lower(Q(5,4)+Q(j,16),Q(5,4)+Q(j+1,16)) for j in range(4))>Q(1,100)
def kp_interval_upper(q0,q1):
    n=32
    s=sum((bounds(q0+i,q1+i)[1] for i in range(n)),Q(0))
    a=q0+n;b=q1+n;l,_=log_bounds(a)
    return s-l*l/b

assert kp_interval_upper(Q(1,4),Q(1,2)) < -Q(7)
assert max(kp_interval_upper(Q(1,2)+Q(j,8),Q(1,2)+Q(j+1,8)) for j in range(4)) < -Q(1,20)
print("PASS: two critical points globally after analytic q<1/4 and q>=2 bounds")
