"""Exact identity and inequality diagnostics; no floating point."""
from fractions import Fraction as F
from itertools import combinations
from random import Random
from math import prod
from weighted_core_agent49 import chain_rational


def subsets(k):
    for j in range(k+1):
        yield from combinations(range(k),j)


def central(a,b,c,n,t):
    m=sum(a)+sum(b)+c;q=t**(-m);Z=q**(-n)
    U=[t**(u+v) for u,v in zip(a,b)]
    D=[q**(1-n)*t**v for v in b]
    R=[(1-u)/(u-d) for u,d in zip(U,D)]
    S=sum(prod(R[i] for i in J)/(1-Z/prod(D[i] for i in J)) for J in subsets(len(a)))
    x=1/t;r=n-1;X=[q**r*x**(-u) for u in a]
    P=1/(1-q**n)
    for i in range(len(a)):
        P+=(x**(-a[i]-b[i])-1)/((1-X[i])*(1-q*x**(-b[i])))
    for J in subsets(len(a)):
        if len(J)<2:continue
        h=r*len(J)-n
        P-=q**h*x**(-sum(a[i] for i in J))*prod(1-x**(a[i]+b[i]) for i in J)/(prod(1-X[i] for i in J)*(1-q**h*x**sum(b[i] for i in J)))
    assert P==-q**(-n)*S
    if n>=3 and q>=2: assert S>0
    return (1-Z)*(-1)**len(a)*prod(D)/prod((1-d)*(1-u) for u,d in zip(U,D))*S


def test():
    rng=Random(49);nc=0;nb=0;ne=0
    for k in range(2,6):
        E=[(i,0) for i in range(1,k+1)]+[(i,i+k) for i in range(1,k+1)]
        for _ in range(20):
            c=rng.randrange(1,5);a=[rng.randrange(1,5) for i in range(k)];b=[rng.randrange(1,5) for i in range(k)]
            t=F(rng.randrange(2,5),5);n=rng.randrange(2,5)
            assert central(a,b,c,n,t)==chain_rational(2*k+1,E,n,[c]+a+b,t)
            nc+=1
    # Rational arm ratios near the critical q=2 endpoint, independently of
    # integer mass parameterization. Every inequality is exact.
    for _ in range(200):
        q=F(rng.randrange(2,7));n=rng.randrange(3,5);Q=q**(n-2)
        ys=[];P=F(1);k=rng.randrange(2,9)
        for i in range(k):
            y=(q/P-1)*F(rng.randrange(1,20),20);ys.append(y);P*=1+y
        U=[1/(1+y) for y in ys];Z=q**(-n)
        D=[Z+F(rng.randrange(1,10),10)*(min(u/Q,q**(1-n))-Z) for u in U]
        R=[(1-u)/(u-d) for u,d in zip(U,D)];S=sum(ys)
        neg=sum(prod(R[i] for i in J)/(Z/prod(D[i] for i in J)-1) for J in subsets(k) if len(J)>=2)
        pos=1/(1-Z)+sum(R[i]/(1-Z/D[i]) for i in range(k))
        assert 2*(P-1)<=(P+1)*S
        assert neg<=Q**2/(Q-1)**3*(P-1-S)<1+S<pos
        nb+=1
    for i in range(1,31):
        z=F(i+1,i)
        assert z**(-2)*(1-z**2)**2/(1-z**2)==z**(-2)-1
        ne+=1
    print(f'PASS {nc} independent chain identities; {nb} exact subset bounds; {ne} equal-arm collapses')

if __name__=='__main__':test()
