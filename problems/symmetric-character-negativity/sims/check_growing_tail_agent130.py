#!/usr/bin/env python3
"""Exact finite checks for OPAC-038 near-row/near-column reductions."""
from collections import Counter
from functools import lru_cache
from fractions import Fraction as F
from math import comb

@lru_cache(None)
def partitions(n, cap=None):
    if n == 0:
        return ((),)
    if n < 0:
        return ()
    cap = min(n, n if cap is None else cap)
    return tuple((a,) + p for a in range(cap, 0, -1)
                 for p in partitions(n-a, a))

@lru_cache(None)
def char(lam, mu):
    """Independent Murnaghan--Nakayama via beta numbers."""
    if sum(lam) != sum(mu):
        return 0
    if not mu:
        return int(not lam)
    L = len(lam)
    beta = tuple(lam[i]+L-1-i for i in range(L))
    bset = set(beta)
    j = mu[0]
    result = 0
    for b in beta:
        c = b-j
        if c < 0 or c in bset:
            continue
        height = sum(c < x < b for x in beta)
        nxt = sorted((bset-{b})|{c}, reverse=True)
        eta = tuple(x-(L-1-i) for i,x in enumerate(nxt) if x>L-1-i)
        result += (-1)**height * char(eta, mu[1:])
    return result

@lru_cache(None)
def vertical(nu, i):
    return tuple(eta for eta in partitions(sum(nu)-i)
                 if len(eta)<=len(nu) and all(0<=a-(eta[j] if j<len(eta) else 0)<=1
                                              for j,a in enumerate(nu)))

@lru_cache(None)
def subtypes(mu, k):
    cnt = Counter(a for a in mu if a<=k)
    ans = [((), 1)]
    for a,m in sorted(cnt.items(), reverse=True):
        ans = [(rho+(a,)*j, w*comb(m,j)) for rho,w in ans
               for j in range(min(m,(k-sum(rho))//a)+1)]
    return tuple(ans)

def stable(nu, mu):
    k = sum(nu)
    return sum((-1)**(k-sum(rho))*w*sum(char(eta,rho) for eta in vertical(nu,k-sum(rho)))
               for rho,w in subtypes(mu,k))

def sign(mu):
    return (-1)**(sum(mu)-len(mu))

def tail_poly(k,N,signed=True):
    a=[1]+[0]*N
    for j in range(k+1,N+1):
        eps=(-1)**(j-1) if signed else 1
        for m in range(j,N+1):
            a[m]+=eps*a[m-j]
    return a

def dyadic(k,N,absolute=False):
    a=[1]+[0]*N
    for j in range(1,N+1,2):
        b=j
        while b<=k:
            b*=2
        if b>N:
            continue
        eps=1 if absolute or j>k else -1
        for m in range(N,b-1,-1):
            a[m]+=eps*a[m-b]
    return a

def log_interval(x, terms=80):
    # log(x)=2 sum y^(2j+1)/(2j+1), |y|<1; exact tail bound.
    y=(x-1)/(x+1)
    s=2*sum(y**(2*j+1)/F(2*j+1) for j in range(terms))
    e=2*abs(y)**(2*terms+1)/(F(2*terms+1)*(1-y*y))
    return s-e,s+e

def constants():
    # Pi^2/6 in this interval follows, e.g., from the classical bounds on pi.
    A0,A1=F(164493,100000),F(164494,100000)
    d,t,s=F(1,4),F(47,40),F(77,100)
    def J_hi(u):
        lo,_=log_interval(u*d)
        return d*(1-lo)+u*d*d/4
    m_hi=A1/t**2-d/t+d*d/4
    m_lo=A0/t**2-d/t+d*d/4-t*d**3/12
    L=t*m_lo+A0/t-J_hi(t)
    U=s+A1/(4*s)+J_hi(s)
    assert 0<m_lo<m_hi<1
    assert L>F(199,100) and U<F(198,100)
    print('rational constants: L>1.99, U<1.98; mean upper<1')

def main():
    checks=zero=positive=0
    for n in range(2,15):
        for lam in partitions(n):
            nu=lam[1:]; k=sum(nu)
            if k>n//2:
                continue
            for mu in partitions(n):
                x=char(lam,mu)
                assert x==stable(nu,mu),(lam,mu,x,stable(nu,mu))
                checks+=1
                if k and (all(a>k for a in mu) if nu!=(1,)*k else
                          Counter(a for a in mu if a<=k)==Counter({1:1})):
                    assert x==0,(lam,mu);zero+=1
                m=mu.count(1)
                if k and m>=k:
                    t=F(k,m-k+1)
                    if t<1:
                        B=F(1)
                        for j,c in Counter(a for a in mu if a>=2).items():
                            B*= (1+t**j)**c
                        if B<2*(1-t):
                            assert x>0,(lam,mu);positive+=1
    print('MN/character polynomial:',checks,'zero cylinders:',zero,'positivity:',positive)
    N=140
    for k in range(31):
        a=tail_poly(k,N); b=dyadic(k,N); c=dyadic(k,N,True)
        assert a==b
        assert all(abs(x)<=y for x,y in zip(a,c))
        if k==0:
            assert all(x>=0 for x in a)
    print('signed tail coefficient identities:',31*(N+1))
    constants()

if __name__=='__main__':
    main()
