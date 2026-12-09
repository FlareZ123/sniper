#!/usr/bin/env python3
"""Exact arithmetic diagnostics for the adaptive concentrated-extra norm sieve."""
from collections import Counter
from math import gcd
from fractions import Fraction

def factors(n):
    f={}
    q=2
    while q*q<=n:
        while n%q==0:
            f[q]=f.get(q,0)+1
            n//=q
        q+=1
    if n>1:
        f[n]=1
    return f

def divisors(n):
    ds=[1]
    for q,a in factors(n).items():
        ds=[d*q**i for d in ds for i in range(a+1)]
    return sorted(ds)

def phi(n):
    v=n
    for q in factors(n):
        v=v//q*(q-1)
    return v

def rho(d,f):
    """Number of fth roots of 1 in (Z/d)^*."""
    ans=1
    for q,a in factors(d).items():
        if q!=2:
            ans*=gcd(f,(q-1)*q**(a-1))
        elif a==1:
            pass
        elif a==2:
            ans*=gcd(f,2)
        else:
            ans*=gcd(f,2)*gcd(f,2**(a-2))
    return ans

def local_moment(q,a,t):
    # For integral t, including negative t, the exact finite telescoping identity.
    return 1+sum((Fraction(q)**(t*i)-Fraction(q)**(t*(i-1)))/q**i
                 for i in range(1,a+1))

def main():
    root_checks=union_checks=distribution_checks=moment_checks=W_checks=0
    for n in range(1,1001):
        ds=divisors(n)
        cnt=Counter(gcd(x,n) for x in range(1,n+1))
        assert cnt=={d:phi(n//d) for d in ds}
        distribution_checks+=len(ds)
        for t in (-1,1,2):
            left=sum(Fraction(d)**t*k for d,k in cnt.items())/n
            right=Fraction(1)
            for q,a in factors(n).items():
                right*=local_moment(q,a,t)
            assert left==right
            moment_checks+=1
        actual=set()
        for f in range(1,13):
            roots={x for x in range(1,n+1) if pow(x,f,n)==1%n}
            assert len(roots)==rho(n,f)
            assert len(roots)<=(2*f)**len(factors(n))
            root_checks+=1
            actual.update(roots)
            upper=min(phi(n),sum(rho(n,i) for i in range(1,f+1)))
            assert len(actual)<=upper
            union_checks+=1
        for F in (3,7,13):
            R=F*(2*F)**len(factors(n))
            for D in (2,3,7,16):
                W=sum(Fraction(n,phi(d))*min(phi(d),sum(rho(d,f) for f in range(1,F)))
                      for d in ds if n<D*d)
                assert W>=1
                assert W<=Fraction(R*D*D*n,phi(n))
                W_checks+=1
    print(f"PASS {distribution_checks} exact gcd multiplicities; {moment_checks} "
          f"multiplicative moments; {root_checks} unit-root counts; {union_checks} "
          f"root-union bounds; {W_checks} adaptive weight inequalities.")

if __name__=="__main__":
    main()
