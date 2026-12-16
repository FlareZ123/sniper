#!/usr/bin/env python3
"""Finite arithmetic regression for the analytic two-clique proof; no proof premise."""
from math import gcd, comb
from random import Random

def prime_factors(n):
    p=2
    while p*p<=n:
        if n%p==0:
            yield p
            while n%p==0:n//=p
        p+=1
    if n>1:yield n

def evaluate(a,b,u,v,mod):
    # Sum over i, binomial theorem in j; exact integer evaluation modulo mod.
    return sum(comb(a,i)*pow(u,i,mod)*pow(1+u*pow(v,i,mod),b,mod)
               for i in range(a+1))%mod

def jets(A,B,p,d,x):
    a,b=d*A,d*B; m=p*p
    # x is a root of Phi_6(x^d), with the prescribed derivative collision.
    y=pow(x,d,p)
    assert (y*y-y+1)%p==0
    assert (a*pow(x,a,p)+b*pow(x,b,p))%p==0
    assert a*b*(a-b)%p!=0
    u=(x-1)%p;assert u
    f0=(pow(x,a,p)+pow(x,b,p)-1)%p;assert f0==0
    f2=(a*(a-1)*pow(x,a,p)+b*(b-1)*pow(x,b,p))*pow(x,-2,p)%p
    assert f2!=0 and a*b*u*u%p!=0
    # Lift the prime-to-p cyclotomic root exactly modulo p^2.
    g=(pow(x,2*d,m)-pow(x,d,m)+1)%m;assert g%p==0
    gp=(2*d*pow(x,2*d-1,p)-d*pow(x,d-1,p))%p;assert gp
    X=(x-p*(g//p)*pow(gp,-1,p))%m
    assert (pow(X,2*d,m)-pow(X,d,m)+1)%m==0
    f=(pow(X,a,m)+pow(X,b,m)-1)%m
    num=(pow(X,p*a,m)+pow(X,p*b,m)-1-pow(f,p,m))%m
    assert num==0
    r1=(a*pow(x,p*a-1,p)+b*pow(x,p*b-1,p))%p
    r2=(a*(p*a-1)*pow(x,p*a-2,p)+b*(p*b-1)*pow(x,p*b-2,p))%p
    assert r1==r2==0
    # Exact coefficient of v^p divided by p, with the F^p term vanishing at x.
    if p<=31:
        coeff=(a*comb(p*b,p)+b*comb(p*a,p))*pow(u,p+1,p)%p
        assert coeff==2*a*b*pow(u,p+1,p)%p!=0
    else:assert 2*a*b*pow(u,p+1,p)%p!=0
    return a,b

def main():
    cases=0;pairs=0;primes=set();rng=Random(62026)
    for B in range(2,61):
        for A in range(1,B):
            if gcd(A,B)!=1 or (A+B)%6:continue
            pairs+=1;N=A*A-A*B+B*B
            assert N%3==0 and N%9!=0 and N>3
            for p in prime_factors(N//3):
                assert p>=7 and p%6==1;primes.add(p)
                Y=(-B*pow(A-B,-1,p))%p
                z=Y if A%6==1 else pow(Y,-1,p)
                assert (z*z-z+1)%p==0
                for d in range(1,9):
                    if d%p==0:continue
                    for x in range(1,p):
                        if pow(x,d,p)==z:
                            jets(A,B,p,d,x);cases+=1
    # Exact arithmetic random evaluations of the reduction from r>=2 to r=1.
    evals=0
    for A,B,p in [(1,5,7),(5,7,13),(1,11,37),(7,11,31)]:
        assert (A*A-A*B+B*B)%p==0
        for r in (1,2,3):
            if p**r*A>3000:continue
            q=p**r; m=p*p; h=p**(r-1)
            for _ in range(8):
                u=rng.randrange(m);v=rng.randrange(m)
                G=evaluate(q*A,q*B,u,v,m)
                G1=evaluate(p*A,p*B,pow(u,h,m),pow(v,h*h,m),m)
                assert G==G1
                F=evaluate(A,B,u,pow(v,q,m),m)
                F1=evaluate(A,B,pow(u,h,m),pow(v,p*h*h,m),m)
                assert pow(F,q,m)==pow(F1,p,m)
                assert (G-pow(F,q,m))%p==0
                assert ((G-pow(F,q,m))%m)//p==((G1-pow(F1,p,m))%m)//p
                evals+=1
    print(f'PASS: {pairs} normalized pairs, {len(primes)} collision primes, {cases} local jets, {evals} exact mod-p^2 evaluations')
if __name__=='__main__':main()
