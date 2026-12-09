#!/usr/bin/env python3
"""Exact arithmetic certificate for Agent 41's oriented acyclic clique-cover theorem."""
from fractions import Fraction
from math import comb, factorial, ceil
from itertools import product

def weighted_dags(t):
    W = [1]
    for m in range(1, t + 1):
        W.append(sum((-1)**(j+1)*comb(m,j)*5**comb(j,2)
                     *7**(j*(m-j))*W[m-j] for j in range(1,m+1)))
        assert 0 < W[-1] <= 9**comb(m,2)
    return W

def brute_dags(m):
    # Independent direct small-order check of the weighted source recurrence.
    pairs = [(u,v) for u in range(m) for v in range(u+1,m)]
    ans = 0
    for states in product(range(3), repeat=len(pairs)):
        edges = [(u,v) if a==1 else (v,u)
                 for (u,v),a in zip(pairs,states) if a]
        S=set(range(m))
        while S:
            incoming={v for u,v in edges if u in S and v in S}
            roots=S-incoming
            if not roots: break
            S-=roots
        if not S:
            ans += 5**states.count(0)*2**(len(pairs)-states.count(0))
    return ans

def main():
    c=Fraction(comb(1024,20),2**190)
    d=Fraction(1024**50*3**1225,4**1225)
    assert c+d < Fraction(1,100)
    assert ceil(Fraction(1024,19))==54
    print("Elementary n=1024 probability upper bound:",float(c+d))
    n,t,k,p,x=376,42,41,Fraction(4,9),11000
    W=weighted_dags(t)
    for m in range(6):
        assert W[m]==brute_dags(m),(m,W[m])
    print("Six direct weighted DAG checks, orders 0..5")
    A=Fraction(comb(n,t)*W[t],9**comb(t,2))
    term=Fraction(x)
    F=term
    for s in range(1,21):
        term*=x*p**s/Fraction(s+1)
        if s<20:
            F+=term
    assert x*p**21/22 < Fraction(1,2)
    U=ceil(F+2*term)
    assert U==3620668043254732809
    B=Fraction(factorial(n)*U**k,factorial(k)*x**n)
    r=n*(1-p)**(n//2)
    assert A<Fraction(2,5) and B<Fraction(1,25)
    assert r<1 and r/(1-r)<Fraction(1,100)
    assert A+B+r/(1-r)<1
    print("n=376 probability bounds:",float(A),float(B),float(r/(1-r)))
    print("PASS: connected G, theta >= 42, minimum maximum acyclic set <= 41.")

if __name__=="__main__":
    main()
