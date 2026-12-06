#!/usr/bin/env python3
"""Exact beta-adjoint checks for fixed-points/transpositions with bounded long tail.
Requires only Python standard library and the adjacent A26 subset checker.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import permutations
from math import comb, factorial, prod
from check_bounded_cycle_agent26 import parts, cycle_type, fall, gcomb, subset_polynomial, transform


def mul(p,q):
    z = defaultdict(F)
    for i,a in p.items():
        for j,b in q.items():
            z[i+j]+=a*b
    return {i:a for i,a in z.items() if a}

@lru_cache(None)
def beta_poly(mu):
    p = {0:F(1)}
    for d in mu:
        q = {j:F(comb(d,j),2**(d-1)) for j in range((d+1)%2,d,2)}
        assert sum(q.values()) == 1
        p = mul(p,q)
    return p


def integrate(p,q):
    return sum(2*a*b/F(i+j+1) for i,a in p.items() for j,b in q.items() if (i+j)%2==0)


def adj(n,p):
    r=defaultdict(F)
    for j,c in p.items():
        if j: r[j-1]+=F(j,2)*c
        r[j]+=F(n,2)*c
        r[j+1]-=F(n+2+j,2)*c
    return {j:c for j,c in r.items() if c}


def rising_adj(n,q):
    # Binomial(A+q,q) applied to 1, using exact commuting factors.
    p={0:F(1)}
    for i in range(1,q+1):
        r=adj(n,p)
        for j,c in p.items(): r[j]=r.get(j,0)+i*c
        p={j:c/i for j,c in r.items() if c}
    return p


def diffs(v):
    ans=[]
    while v:
        ans.append(v[0])
        v=[b-a for a,b in zip(v,v[1:])]
    return ans

@lru_cache(None)
def marked(n,alpha):
    k=sum(alpha)
    c=subset_polynomial(alpha)
    def S(t):
        return sum(a*gcomb(t-2,b-2)*gcomb(n-t,k-b) for b,a in c.items() if b>=2)
    ds=diffs([S(t) for t in range(2,k+1)])
    def X(j):
        return (1+c.get(1,0))*comb(n-1,k-1)+sum(a*gcomb(j-1,q+1) for q,a in enumerate(ds))
    G=sum((-1)**b*a*gcomb(n-1,k-b) for b,a in c.items())
    v=[(-1)**q*a for q,a in enumerate(diffs([X(-1-r) for r in range(k)]))]
    z=defaultdict(F)
    for q,a in enumerate(v):
        for j,b in rising_adj(n,q).items(): z[j]+=F(a,n+q+1)*b
    return G,{j:a for j,a in z.items() if a},v


def beta_law(mu,alpha):
    n,k=sum(mu),sum(alpha)
    G,p,_=marked(n,alpha)
    return F(prod(factorial(x-1) for x in alpha),fall(n,k))*(G+F(n*(n+1),2)*integrate(beta_poly(mu),p))


def direct_hook(mu,alpha):
    n,k=sum(mu),sum(alpha)
    G,_,v=marked(n,alpha)
    # Evaluate A46's direct marked coefficient without using the Newton formula.
    c=subset_polynomial(alpha)
    m=subset_polynomial(mu)
    H=0
    z=F(0)
    for j in range(n):
        H+=m.get(j,0)
        X=sum(a*(-1)**r*gcomb(1-b,r)*gcomb(n-b-r,k-b)
              for b,a in c.items() if b<=j for r in range(j-b+1))
        z+=F(H*(-1)**j*X,comb(n-1,j))
    return F(prod(factorial(x-1) for x in alpha),fall(n,k))*z


def direct_sep_count(out,alpha):
    # Fixed labeled marked blocks, injectively placed on distinct cycles.
    def rec(i,left):
        if i==len(alpha): return 1
        return sum(fall(d,alpha[i])*rec(i+1,left[:j]+left[j+1:]) for j,d in enumerate(left))
    return rec(0,out)


def literal_small():
    tests=0
    for n in range(1,8):
        hist=defaultdict(lambda:defaultdict(int))
        for p in permutations(range(n)):
            mu=cycle_type(p)
            out=cycle_type(tuple((p[i]+1)%n for i in range(n)))
            hist[mu][out]+=1
        for mu,h in hist.items():
            for k in range(1,n+1):
                for alpha in parts(k):
                    want=F(sum(c*direct_sep_count(out,alpha) for out,c in h.items()),sum(h.values())*fall(n,k))
                    assert beta_law(mu,alpha)==want,(mu,alpha,beta_law(mu,alpha),want)
                    tests+=1
    return tests


def all_hook():
    count=0
    for n in range(1,14):
        for mu in parts(n):
            for k in range(1,min(n,6)+1):
                for alpha in parts(k):
                    assert beta_law(mu,alpha)==direct_hook(mu,alpha),(mu,alpha)
                    count+=1
    return count


def parity_and_pair():
    count=0
    for n in range(3,19):
        for mu in parts(n):
            p=beta_poly(mu)
            f2=beta_law(mu,(2,)); f3=beta_law(mu,(3,))
            G3=comb(n-1,3)+1
            A=F(n-1,n+1)*(f2-F(n-3,2*(n-1)))
            B=F((n-1)*(n-2),n+1)*(f3-F(2*G3,fall(n,3)))
            gap=B-(n-4)*A
            assert gap==F(n+2,8)*integrate(p,{0:1,2:-1})
            assert (gap==0)==(sum(d%2==0 for d in mu)%2==1)
            assert gap>=0
            count+=1
    return count


def involutions():
    count=0
    for n in range(3,101):
        for b in range(n//2+1):
            c=b+b%2
            mu=(1,)*(n-2*b)+(2,)*b
            f2=F(n-3,2*(n-1))+F(n+1,2*(n-1)*(c+1))
            I=(F(3*n-6,4*(b+1))-F(n+2,4*(b+3))) if b%2==0 else F(n-4,2*(b+2))
            f3=F(2*(comb(n-1,3)+1),fall(n,3))+F(n+1,(n-1)*(n-2))*I
            assert beta_law(mu,(2,))==f2
            assert beta_law(mu,(3,))==f3
            if b and b%2==0:
                mu1=(1,)*(n-2*b+2)+(2,)*(b-1)
                assert f2==beta_law(mu1,(2,))
                gap=F((n+1)*(n+2),2*(n-1)*(n-2)*(c+1)*(c+3))
                assert f3-beta_law(mu1,(3,))==gap
            count+=1
    return count


def long_tails():
    count=0
    for a in range(13):
        for rho in parts(a,3):
            Q=beta_poly(rho)
            e=sum(d%2==0 for d in rho)
            assert set(Q)==set(range(e,a-len(rho)+1,2))
            assert all(q>0 for q in Q.values())
            for b in range(9):
                n=a+2*b+9
                mu=(1,)*9+(2,)*b+rho
                assert beta_poly(mu)=={j+b:q for j,q in Q.items()}
                for k in range(2,7):
                    for alpha in parts(k):
                        assert beta_law(mu,alpha)==direct_hook(mu,alpha),(rho,b,alpha)
                        count+=1
    return count


if __name__=='__main__':
    print('literal arbitrary strong-separation comparisons:',literal_small(),flush=True)
    print('arbitrary-class hook comparisons:',all_hook(),flush=True)
    print('general parity diagnostic:',parity_and_pair(),flush=True)
    print('involution two/three-mark formulas and swaps:',involutions(),flush=True)
    print('bounded-long-tail arbitrary marked formulas:',long_tails(),flush=True)
    print('PASS')
