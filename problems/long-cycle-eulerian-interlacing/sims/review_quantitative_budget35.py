#!/usr/bin/env python3
"""Independent exact finite audit of the A109 growing-budget bounds.
All arithmetic is rational/integer; this is corroboration, not an analytic proof.
"""
from fractions import Fraction as F
from math import comb, factorial
from functools import lru_cache
from collections import Counter

@lru_cache(None)
def mu(n):
    if n == 1: return 1
    p, x, d = 0, n, 2
    while d*d <= x:
        if x % d == 0:
            x //= d; p += 1
            if x % d == 0: return 0
            while x % d == 0: x //= d
        d += 1
    if x > 1: p += 1
    return -1 if p % 2 else 1

def divisors(n):
    return [d for d in range(1,n+1) if n%d==0]

def primitive(j,q):
    return sum(mu(d)*q**(j//d) for d in divisors(j))//j

def factor(j,r,s):
    return F(1) + sum(mu(d)*s**(j-j//d) for d in divisors(j) if d>1) + j*r*s**j

def parts(n,lo=1):
    if n==0:
        yield ()
    for j in range(lo,n+1):
        for tail in parts(n-j,j):
            yield (j,)+tail

def budget(lam):
    c=Counter(lam); B=F(0)
    for j,m in c.items():
        a=sum(abs(mu(d))*F(1,2**(j-j//d)) for d in divisors(j) if d>1)
        B += m*a + j*comb(m,2)*F(1,2**j)
    return B

def U(lam,s):
    c=Counter(lam); v=F(1)
    for j,m in c.items():
        for r in range(m): v *= factor(j,r,s)
    return v

def scalar_checks():
    def major(D):
        return sum((F(l)*(1+F(l*l-1,D))**-6 for l in (1,3,5)),F(0)) + D**6*(F(1,7**11)+F(1,20*7**10))
    assert major(11)<F(9,8)
    assert major(6)-1<F(1,50)
    def exp_lo(x,N=24): return sum((x**k/factorial(k) for k in range(N+1)),F(0))
    assert exp_lo(F(324,121))>F(100,7)
    assert exp_lo(F(81,25))>25
    r=F(7,100)
    assert 2*F(1,25)/(1-r*r)<F(1,10)
    margin=F(9,10)-F(22,100)-F(22,10)*r*(3-2*r)/(1-r)**2-F(1,10)
    assert margin>F(7,100)
    assert F(15,7**14)<F(1,10)
    assert F(39999-2400,2*60**2)>5
    th=F(1,32)
    assert 2*th/(1-th)<1
    assert 2*th*(2-th)/(1-th)**2<1
    assert F(2*100**2,2**49)<F(1,8)
    # Sharpen 40,000 to 28,224: sqrt(28,224)=168 and 8R/168=1/10.
    assert F(8)*F(21,10)/168 == F(1,10)
    assert F(12)*F(21,10)/168 == F(3,20)
    assert 1/(1-F(3,20)) < 2
    assert F(9,8)*F(1,10)/(1-F(1,10)) == F(1,8)
    assert F(2*28224**2,2**14111)<F(1,8)
    assert F(4*28224+10,28224)<5
    assert F(6*21,10)**2 < 28224
    assert F(12*21,10)**2 < 28224
    assert F(8*21,10)**2 < 28224
    assert F(81*9,4*81+10)>F(24,11)
    assert F(102,100)**2<2
    print("PASS scalar margins; exterior residual =", margin)
    print("PASS sharpened explicit threshold: n >= 28224(B+1)^2")

def finite_factor_checks():
    for j in range(1,101):
        for q in range(2,13):
            M=primitive(j,q)
            G=F(j*M,q**j)
            assert G>=F(1,2),(j,q,G)
            if j%2:
                assert primitive(j,-q)==-M
            else:
                assert primitive(j,-q)>=M
    print("PASS primitive factor lower bound and reciprocal signs: j<=100, q<=12")

def finite_budget_checks(N=12):
    checked=positives=0
    for n in range(1,N+1):
        for lam in parts(n):
            B=budget(lam)
            qstar=2
            while any(j%2 and primitive(j,qstar)<m for j,m in Counter(lam).items()):
                qstar+=1
            assert qstar<=max(2,(4*B).__ceil__()),(lam,B,qstar)
            for q in range(2,13):
                for sig in (-1,1):
                    val=U(lam,F(sig,q))
                    if val>0:
                        positives+=1
                        # exp(-x) >= 1-x, so this is a weaker exact consequence of (2.2).
                        assert val>=1-F(16)*B/q,(lam,q,sig,B,val,1-F(16)*B/q)
            checked+=1
    print(f"PASS exact U >= 1-16B/q consequence for {checked} partitions; {positives} positive evaluations")

if __name__=="__main__":
    scalar_checks()
    finite_factor_checks()
    finite_budget_checks()
