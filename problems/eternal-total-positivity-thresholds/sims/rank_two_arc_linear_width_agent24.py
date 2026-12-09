"""Exact arithmetic diagnostics for rank-two-arc-linear-width-agent24.md.
Analytic proof in the manuscript is all-order; finite checks are not a proof by sampling.
Run with standard Python 3.
"""
from fractions import Fraction
from math import comb, factorial

def g(m, odd, x):
    a=x if odd else x*x
    for j in range(1,m):
        a*=x*x-j*j
    return a

def delta(d,q,f):
    return sum((-1)**(d-j)*comb(d,j)*f(j-q) for j in range(d+1))

checks=0
for k in range(2,501):
    B2=Fraction(k*k+k,2)-Fraction(7,8)
    for d in range(k):
        if d*d<=B2:
            continue
        s=k-1-d
        assert 2*(s+1)<=d+1
        u=(s+1)*(d-s);v=s*(d-s+1)
        assert 2*(u+v)<=B2
        assert Fraction(d*d,4)<B2
        checks+=1
for m in range(2,61):
    for odd in [False,True]:
        f=lambda x:g(m,odd,x)
        a=f(m)
        assert a==(factorial(2*m-1) if odd else factorial(2*m)//2)
        assert all(delta(m,q,f)==0 for q in range(1,m))
        assert abs(delta(m,0,f))==abs(delta(m,m,f))==a
        h=m-1 if odd else m+1
        assert abs(delta(m+1,0,f))==abs(delta(m+1,m+1,f))==h*a
        assert abs(delta(m+1,1,f))==abs(delta(m+1,m,f))==a
        assert all(delta(m+1,q,f)==0 for q in range(2,m))
        coeff=2*((m+1)-h*h)*a*a
        assert (coeff<0) if not odd or m>=4 else (coeff>=0)
        checks+=1
print("PASS",checks,"exact finite arithmetic checks")
