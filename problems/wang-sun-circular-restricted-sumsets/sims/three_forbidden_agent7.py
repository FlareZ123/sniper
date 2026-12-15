#!/usr/bin/env python3
"""Exact scalar certificate for the three-forbidden mixed-prime proof.

This is NOT a finite group search: the mathematical rectification lemma
makes the prime range exhaustive, even for arbitrarily large group ranks,
exponents and initially unbounded input sizes.
"""
from math import comb, isqrt

def is_prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n)+1))

def choose(n, k):
    return comb(n,k) if 0 <= k <= n else 0

def coefficient(c, s, e):
    return sum((-1)**j * choose(s,j)*choose(c,e-j) for j in range(s+1))

def n2(a,b):
    return (a-b)**2 - (a+b-2)

def n4(m,n):
    d=m+n-2
    x=m-n
    return x**4 - (6*d-8)*x*x + 3*d*(d-2)

def test_identities():
    for a in range(3,76):
        for b in range(3,76-a):
            e,f=a-1,b-1
            c=a+b-4
            assert e*f*coefficient(c,2,e)==choose(c,e-1)*n2(a,b), (a,b)
    for m in range(6,76):
        for n in range(6,76-m):
            e,f=m-1,n-1
            c=m+n-6
            assert e*(e-1)*f*(f-1)*coefficient(c,4,e)==choose(c,e-2)*n4(m,n), (m,n)
    assert comb(8,4)==70

def possible_two_cells(m,n,r):
    cells=[(a,b) for a in range(3,m-2) for b in range(3,n-2)
           if n2(a,b)!=0 and n2(a,b)%r==0]
    return next(((a,b),(aa,bb)) for a,b in cells for aa,bb in cells
                if a+aa<=m and b+bb<=n) if any(
                    a+aa<=m and b+bb<=n
                    for a,b in cells for aa,bb in cells) else None

def main():
    test_identities()
    primes=[q for q in range(5,71) if is_prime(q)]
    totals=[0,0,0]
    by_r=[]
    for r in primes:
        counts=[0,0,0]
        for t in primes:
            if t<=r: continue
            for m in range(6,(r+5)//2+1):
                for n in range(m,r+6-m):
                    counts[0]+=1
                    N=n4(m,n)
                    if N%r or N%t: continue
                    counts[1]+=1
                    pair=possible_two_cells(m,n,r)
                    if pair is not None:
                        counts[2]+=1
                        print("UNEXCLUDED",r,t,m,n,pair)
        by_r.append(counts[1])
        totals=[x+y for x,y in zip(totals,counts)]
        print(f"r={r:2d} total={counts[0]:4d} quartic={counts[1]:2d} two-cell={counts[2]}")
    assert by_r==[0,0,0,0,12,11,10,9,8,7,7,5,4,3,2,1,0], by_r
    assert totals==[16053,79,0], totals
    print("PASS exact N2/N4 coefficient identities, 16053 exhaustive tuples, 79 quartic survivors, ZERO two-cell survivors")

if __name__=="__main__":
    main()
