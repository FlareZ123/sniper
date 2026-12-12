#!/usr/bin/env python3
"""Exact arithmetic diagnostics for the sharp asymptotic cap proof.
The real-rootedness, spectral bounds, and uniform asymptotics are analytic.
No approximate numerical sign tests are used.
"""
from math import comb
from functools import lru_cache


def choose(n,k):
    return comb(n,k) if 0<=k<=n else 0


def coeff(n,k,i,D):
    s=n-k
    return sum((-1)**l*choose(s,l)*choose(k,i-l)*D**(i-l)
               for l in range(max(0,i-k),min(i,s)+1))


def recurrence(n,k,D):
    s=n-k
    p=[1,D*k-s]
    for i in range(1,n):
        q=(D*k-s-(D-1)*i)*p[i]-D*(n-i+1)*p[i-1]
        v,rem=divmod(q,i+1)
        assert rem==0
        p.append(v)
    return p


def main():
    checked=good=rev=0
    for n in range(1,36):
        for k in range(n+1):
            s=n-k
            for D in (1,2,3,5,10,20,50,100,500,1000,10000):
                p=recurrence(n,k,D)
                for i in range(n+1):
                    assert p[i]==coeff(n,k,i,D)
                    checked+=1
                    if 1<=i<=k:
                        g=k-i+1
                        if D*g>=8*s and D*g*g>=128*i*(s+g+1):
                            assert p[i]>0
                            good+=1
                    if s%2==0:
                        r=n-i
                        # Reciprocal transform: D^(i-s) times a coefficient.
                        t=sum(choose(s,l)*(-D-1)**l*choose(n-l,r-l)
                              for l in range(min(s,r)+1))
                        assert p[i]*D**max(0,s-i)==t*D**max(0,i-s)
                        # Absolute-value bound after clearing n^s.
                        assert abs(t)*n**s<=comb(n,r)*(n+(D-1)*r)**s
                        rev+=1
    print(f'PASS exact recurrence {checked} coefficients, positivity criterion {good} cases, reciprocal/bound {rev} cases')

if __name__=='__main__': main()
