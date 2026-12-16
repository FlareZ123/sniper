#!/usr/bin/env python3
"""Exact checks for the threefold prime-power gate (Agent 2, #4107).
No dependency beyond Python stdlib. Not an exhaustive collision search.
"""
from collections import Counter
from fractions import Fraction
from math import comb, factorial, prod
from itertools import product
import random


def bc(x, m):
    return comb(x, m) if x >= m >= 0 else 0


def a_d(x, d):
    return bc(x, d) + 2 * bc(x, d + 1)


def g(x, d):
    return a_d(x, d) + 2 * a_d(d - 1 - x, d)


def conv_uniform(rho):
    c = [1]
    for l in rho:
        out = [0] * (len(c) + l - 1)
        for i, a in enumerate(c):
            for k in range(l):
                out[i+k] += a
        c = out
    return c


def gate(e, rho, j):
    H = sum(l-1 for l in rho)
    assert (e+H+3-2*j) % 3 == 0
    a = (e+H+3-2*j)//3
    d = 2*j+2
    v = 0
    for u, weight in enumerate(conv_uniform(rho)):
        x = u-a
        term = g(x,d) + g(x+1,d) + g(x+e+3,d) - 2*g(x+2,d) - g(x+e,d)
        assert term >= 0
        if j>=0: assert term > 0
        v += weight*term
    B = e+H+2*j+4
    if j == -1: assert 0 < v <= 18*prod(rho)
    else: assert 0 < v <= (3*e+1)*prod(rho)*2*(bc(B,d-2)+2*bc(B,d-1))
    return v


def subsets(rho):
    c = Counter({0:1})
    for l in rho:
        d = c.copy()
        for s, w in c.items():
            d[s+l] += (-1)**(l+1)*w
        c=d
    return c


def modfrac(x, p):
    return x.numerator * pow(x.denominator,-1,p) % p


def literal_beta_difference(p, v, e, rho, j, m=1):
    q = p**v
    C, c = sum(rho),len(rho)
    H = C-c
    a = (e+H+3-2*j)//3
    L = m*q-a
    assert L>e+4
    M = 3*m*q+c+1+2*j
    # beta numerator over common (M+2)!, accumulated exactly
    facts = [1]
    for i in range(1,M+3): facts.append(facts[-1]*i)
    A = (L,L+1,L+e+3)
    B = (L+2,L+2,L+e)
    assert sum(A)+C == M == sum(B)+C
    # odd total parity necessary for the folded formula
    assert sum(l%2==0 for l in (*A,*rho))%2 == 1
    assert sum(l%2==0 for l in (*B,*rho))%2 == 1
    total=0
    for lengths, side in [(A,1),(B,-1)]:
        for h in lengths:
            for s,w in subsets(rho).items():
                k=h+s
                total+=side*(-1)**(h+1)*w*2*(M-2*k)*facts[k]*facts[M-k]
    return modfrac(Fraction(q*total,facts[M+2]),p)


def isprime(p):
    return p>=2 and all(p%d for d in range(2,int(p**0.5)+1))


def nextprime(n):
    p=max(5,n+1)
    while not isprime(p): p+=1
    return p


def local_factorial_unit(n,p):
    """Returns exponent of p in n!, and unit mod p via digit formula."""
    v=0; u=1
    while n:
        q,r=divmod(n,p)
        u=u*pow(-1,q,p)*factorial(r)%p
        v+=q
        n=q
    return v,u


def local_beta(p,v,t,k,m=1):
    q=p**v; M=3*m*q+t; h=m*q+k
    va,ua=local_factorial_unit(h,p)
    vb,ub=local_factorial_unit(M-h,p)
    vc,uc=local_factorial_unit(M+2,p)
    v2=v+va+vb-vc
    assert v2>=0
    if v2: return 0
    return 2*(M-2*h)*ua*ub*pow(uc,-1,p)%p


def expected_beta(p,t,k,m=1):
    if 0<=k<=t: return 0
    # Extended binomial, including negative k.
    def gb(x,m):
        return prod(x-i for i in range(m))//factorial(m)
    A=gb(k,t+1)+2*gb(k,t+2)
    return (pow(-1,k-t,p)*A*(1 if k>t else -2)*cofactor_unit(m,p))%p


def cofactor_unit(m,p):
    return 2*factorial(m)*factorial(2*m-1)*pow(factorial(3*m),-1,p)%p

def main():
    rng=random.Random(741205)
    scalar=0
    for p in (7,11,17,29,53):
        for v in (1,2,3,7):
            for m in range(1,min(6,(p-1)//3)+1,2):
                for t in range(-1,p-2):
                    for k in range(max(-p+1,t-p+1),min(p,p+t+1)):
                        assert local_beta(p,v,t,k,m)==expected_beta(p,t,k,m),(p,v,t,k,m)
                        scalar+=1
    # Uniform convolution and convexity on arbitrary test integer windows.
    convex=0
    for j in range(-1,11):
        d=2*j+2
        for x in range(-60,61):
            sec=g(x+1,d)-2*g(x,d)+g(x-1,d)
            assert sec>=0
            assert (sec>0)==((x in (-1,0)) if j == -1 else (x<=0 or x>=d-1))
            for e in range(max(2,2*j), max(2,2*j)+20,2):
                gap=g(x,d)+g(x+1,d)+g(x+e+3,d)-2*g(x+2,d)-g(x+e,d)
                assert gap>=0
                if j>=0: assert gap>0
                convex+=1
    tests=0; nonzero=0; zero=0
    while tests<300:
        e=2*rng.randint(1,9)
        j=rng.randint(-1,e//2)
        rho=tuple(sorted(rng.randint(2,9) for _ in range(rng.randint(0,5))))
        C,c=sum(rho),len(rho); H=C-c
        if (e+H+3-2*j)%3: continue
        a=(e+H+3-2*j)//3
        m=rng.choice((1,1,1,3,5,7))
        p=nextprime(max(e+C+2*abs(j)+4,a+e+4,3*m)+rng.randint(0,17))
        # Full big integer beta tests at prime powers; p^2 in selected cases.
        v=2 if tests%23==0 and p<45 and m==1 else 1
        K=gate(e,rho,j)
        actual=literal_beta_difference(p,v,e,rho,j,m)
        assert actual==(-K*cofactor_unit(m,p))%p,(p,v,e,rho,j,K,actual)
        if actual: nonzero+=1
        else: zero+=1
        tests+=1
    print(f'PASS: {scalar} local factorial residues, {convex} convex comparisons, {tests} literal beta tests ({nonzero} nonzero, {zero} zero residues)')

if __name__=='__main__': main()
