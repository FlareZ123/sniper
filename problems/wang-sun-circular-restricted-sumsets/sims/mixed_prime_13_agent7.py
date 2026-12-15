#!/usr/bin/env python3
"""Exact finite arithmetic for Agent 7's mixed-prime p=13 theorem.

No finite group exhaustion is claimed. The analytic proof reduces all
degree <= 11 integer/modular mismatches to the two triangular profiles.
"""
from collections import Counter
from math import comb, isqrt

def coeff(c, s, e):
    return sum((-1)**j * comb(s,j) * comb(c,e-j)
               for j in range(max(0,e-c),min(s,e)+1))

def prime_divisors(n):
    n=abs(n); out=[]
    k=2
    while k*k<=n:
        if n%k==0:
            out.append(k)
            while n%k==0: n//=k
        k+=1
    if n>1: out.append(n)
    return out

def exceptional_profiles():
    out=[]
    for c in range(12):
        for s in range(c,12-c):
            d=c+s
            for m in range(1,(d+2)//2+1):
                n=d+2-m
                k=coeff(c,s,m-1)
                if k:
                    for q in prime_divisors(k):
                        if q>=13: out.append((m,n,c,s,k,q))
    return out

def triangular(q, delta, r):
    return Counter((i+j*r)%q for i in range(1,delta)
                   for j in range(1,delta-i+1))

def main():
    profiles=exceptional_profiles()
    assert profiles==[(3,9,2,8,13,13),(3,10,2,9,19,19)], profiles
    for m,n,c,s,k,q in profiles:
        delta=s-c
        assert m==3 and c+s==n+1 and delta*(delta-1)//2==q+c
        rows=[]
        for r in range(2,q):
            L=triangular(q,delta,r)
            assert sum(L.values())==q+c
            assert len(L)<q,(q,delta,r,L)
            # Check the literal group-ring identity:
            # T = L-a + J_delta(a) = L-b + J_delta(b).
            def shift(M,h):
                return Counter({(x+h)%q:v for x,v in M.items()})
            T1=shift(L,-1)+Counter(i%q for i in range(delta))
            T2=shift(L,-r)+Counter(i*r%q for i in range(delta))
            assert T1==T2,(q,r,T1,T2)
            rows.append(len(L))
        print(f"q={q}, delta={delta}, support sizes={rows}, max={max(rows)} < {q}")
    # An actual modular-only tight cover: unrestricted integer tameness
    # without a degree condition would be false.
    p=11
    A={0,1,4,5}; B={0,1,2,3,6,7,8,9,10}
    C={0,1,2,3}; S={1,2,3,4,5,6,9}
    assert len(A)+len(B)==len(C)+len(S)+2
    assert all((a+b)%p in C or (a-b)%p in S for a in A for b in B)
    assert coeff(len(C),len(S),len(A)-1)==11
    assert {(a+b)%p for a in A for b in B if (a-b)%p not in S}==C
    print("PASS: exact degree-11 profile census, both triangular exclusions, and literal modular-only obstruction")

if __name__=="__main__":
    main()
