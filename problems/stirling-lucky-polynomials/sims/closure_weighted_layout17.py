#!/usr/bin/env python3
"""Reproduce the closure-weighted witness, parity split, and scalable layout lower family."""
from shifted_layout17 import *
from math import factorial, comb
from collections import Counter

def weight(z,o,b):
    c1=o-b; c0=z-b
    cat=comb(2*c0,c0)//(c0+1)
    return min(factorial(o)//factorial(c1),factorial(z),factorial(z)*cat//factorial(c0))

def weighted_witness():
    c=(2,2,0,0,2,2,0,0,2,2,2,2)
    w=(5,4,2,2,3,3)
    H=[h for h in quotient(c) if tuple(d for j,d in h)==w]
    B=Counter(sum(v==2 and j not in {i for i,d in h} for j,v in enumerate(c)) for h in H)
    assert B=={3:10}
    assert len(H)*factorial(5)==1200 and sum(k*weight(5,5,b) for b,k in B.items())==600
    print('PASS crude-bound counterexample; closure weight',B,1200,600)

def countword(c,w):
    @lru_cache(None)
    def f(c,i):
        if i==len(w): return int(not any(c))
        return sum(f(norm(z),i+1) for j,d,z in moves(c) if d==w[i])
    return f(norm(c),0)

def lower(a,g,odd_tail):
    D=2*a+2; B=(2,2)+(2,0)*a+(0,0)
    c=B*g+(2,)*(D-1 if odd_tail else D)
    A=a if odd_tail else a+1
    w=(D,D-1)*(A+g)
    E=max(0,profile(c)[len(c)-1]-1)
    m=len(w)-E
    assert m==2*g+(not odd_tail)
    expected=factorial(A+g)//factorial(A)
    actual=countword(c,w)
    assert actual>=expected
    print('PASS lower family',a,g,odd_tail,'m',m,'expected',expected,'actual',actual)

def parity_check():
    count=0
    for n in range(1,7):
        for c in product(range(3),repeat=n):
            a=shifted(c); r=profile(a)
            Q=[profile(a[p::2]) for p in (0,1)]
            for k in range(n+1):
                p=k%2
                assert r[k]==Q[p][k//2]+(Q[1-p][(k-1)//2] if k else 0)
            for j,d,z in moves(c):
                s=j+d%2; ell=d-d%2; p=s%2; ss=s//2
                q=Q[p]; end=ss
                while q[end]: end+=1
                assert end-ss==ell//2
            count+=1
    print('PASS parity split states',count)

if __name__=='__main__':
    weighted_witness()
    for a,g in [(1,1),(3,2),(4,3),(20,1),(30,1)]:
        for odd in (True,False): lower(a,g,odd)
    parity_check()
