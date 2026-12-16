#!/usr/bin/env python3
"""Independent exact finite diagnostics of the divisor decomposition.
The theorem is analytic, not inferred from this finite test.
"""
from math import gcd, prod

def eps(n): return 1-2*(n%2)
def S(k): return sum(eps(j+1+(h*j)//k) for h in range(1,k) for j in range(1,k))
def f(x): return eps(x) if x else 0
def C(b,a): return sum(f(j)*f(a*j%b) for j in range(1,b))
def U(b): return sum(C(b,a) for a in range(1,b,2) if gcd(a,b)==1)
def phi(b): return sum(gcd(a,b)==1 for a in range(1,b+1))
def divisors(k): return [d for d in range(1,k+1) if k%d==0]
def predicted(k):
    ds=divisors(k)
    # 2*S(k) = 2*k-1 - sum_d k/d phi(d) + 2 sum_{b>1} U(b).
    return (2*k-1-sum((k//d)*phi(d) for d in ds)+2*sum(U(b) for b in ds if b>1))//2

def main():
    for k in range(1,202,2):
        ds=divisors(k)
        num=2*k-1-sum((k//d)*phi(d) for d in ds)+2*sum(U(b) for b in ds if b>1)
        assert num%2==0 and 2*S(k)==num, (k,S(k),num)
        for a in range(1,k):
            if gcd(a,k)==1:
                assert C(k,k-a)==-C(k,a)
    print('101 odd-modulus exact identities; all unit sign involutions PASS')
    for k in [3,5,7,9,15,21,35,105]:
        print(k,S(k),U(k))
if __name__=='__main__': main()
