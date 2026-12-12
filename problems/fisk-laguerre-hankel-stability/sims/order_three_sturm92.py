"""Exact arithmetic certificate for the order-three Laguerre stability proof."""
from math import comb, factorial
from fractions import Fraction as Q
SCALE=10**6

def fnum(a,b):
    A,B=a**4,b**4
    return A*(3*B-A)*B,(A+B)**3

def flo(a,b):
    n,d=fnum(a,b)
    assert n>=0
    return SCALE*n//d

def ghi(a,b):
    n,d=fnum(a,b)
    return (SCALE*max(0,-n)+d-1)//d

def grids():
    count=0;worst=Q(100)
    for i in range(10,100):
        for k in range(45,65):
            v=0
            for j in range(31):
                b=(i+1)*(400+5*j*(k+1))
                if 10*b<=13*40000:
                    v+=min(flo(i*(100+j*k),10000),flo(b,40000))
            assert v*i*k > 670000000+56000*i*k,(i,k,v)
            worst=min(worst,Q(v,SCALE)-Q(670,i*k)-Q(56,1000));count+=1
    print('grid boxes',count,'minimum rational margin',worst,float(worst))

def integrals():
    lower=sum(min(flo(i,1000),flo(i+1,1000)) for i in range(300,1050))
    upper=sum(56000 if i==332 else max(ghi(i,200),ghi(i+1,200)) for i in range(260,1600))
    assert lower>179000000
    assert Q(upper,200*SCALE)+Q(1,1536)<Q(67,1000)
    assert Q(166,100)**4<Q(7605,1000)<Q(7606,1000)<Q(333,200)**4
    print('integral lower',lower,'upper',upper,'bounds',float(Q(lower,1000*SCALE)),float(Q(upper,200*SCALE)+Q(1,1536)))

def add(a,b):return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))]
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def sc(a,v):return [v*x for x in a]
def sub(a,b):return add(a,sc(b,-1))
def D(a):return [i*a[i] for i in range(1,len(a))] or [0]
def finite():
    for n in range(1,50):
        r=[comb(n,k)*factorial(n+2)//factorial(k+2) for k in range(n+1)]
        R=mul(r,[(-1)**i*x for i,x in enumerate(r)])
        p=[(-1)**i*R[2*i] for i in range(n+1)]
        assert all(x>0 for x in p)
        V=add(mul(p,D(p)),[0]+sub(mul(p,D(D(p))),mul(D(p),D(p))))
        W=add(mul(p,V),sc([0]+sub(mul(p,D(V)),sc(mul(D(p),V),2)),2))
        assert W[0]>0 and all(x<=0 for x in W[1:]) and any(x<0 for x in W[1:]),(n,W)
    print('small degrees 1..49: one coefficient sign change')

def scalar():
    l=Q(3605,1000);h=Q(3606,1000)
    assert l*l<13<h*h
    a,b=4-h,4-l;c,d=4+l,4+h
    assert b*(3-a)/(1+a)**3<Q(19,50)
    assert d*(d-3)/(1+c)**3<Q(7,125)
    assert Q(13,10)**4<3
    assert Q(289,500)**2*3>1
    assert 1-Q(21,20)**2*Q(289,500)-Q(5,288)>Q(1,3)
    assert 1-Q(13,10)**2*Q(4800,206**2)-Q(5,32)>Q(16,25)
    assert Q(7,4)**2>3
    assert Q(179,1000)/Q(7,4)-Q(67,1000) > Q(13,200)*(Q(19,50)+Q(7,125))
    assert Q(314,100)**2>Q(9,20)**2*48 and Q(22,7)**2<Q(13,20)**2*24
    print('scalar bounds passed')

if __name__=='__main__':scalar();grids();integrals();finite()
