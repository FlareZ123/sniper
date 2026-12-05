#!/usr/bin/env python3
"""Literal exact diagnostics for periodic-marker mandatory lengths."""
from collections import Counter
from math import gcd,isqrt


def hist(word):
    n=len(word);p=[0]
    for c in word:p.append(p[-1]+c)
    return [Counter(p[i+s]-p[i] for i in range(n+1-s)) for s in range(n+1)]


def witness(d,m,j):
    assert d>=2 and m>=2 and 0<=2*j<=m-2
    h=2*d;n=h*m
    A={h*j+1,h*(m-1-j)}
    w=A|{h*k+d+1 for k in range(m)}
    v=A|{h*k+d for k in range(m)}
    return [int(i in w) for i in range(1,n+1)],[int(i in v) for i in range(1,n+1)]


def divisors(r):
    return [d for d in range(2,r+1) if r%d==0]


def mandatory_high(r):
    return {s for s in range(r+1,2*r) if any(s%d==0 and s//d%2 for d in divisors(r))}


def phi(r):return sum(gcd(a,r)==1 for a in range(1,r+1))


def predicted_high_count(r):
    if r%2:return (r-1-phi(r))//2
    u=r
    while u%2==0:u//=2
    return r-phi(r)-(u+1)//2


def isprime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))


def run():
    total=0;slots=0;orders=0
    for n in range(8,162,2):
        r=n//2
        for d in divisors(r):
            m=r//d
            for j in range((m-2)//2+1):
                w,v=witness(d,m,j);s=n-(2*j+1)*d
                a,b=hist(w),hist(v)
                diff=[k for k,(A,B) in enumerate(zip(a,b)) if A!=B]
                assert diff==[s],(n,d,m,j,diff)
                total+=1;slots+=n+1
    for r in range(3,1001):
        high=mandatory_high(r)
        assert len(high)==predicted_high_count(r),(r,high)
        for s in high:
            d=next(d for d in divisors(r) if s%d==0 and s//d%2)
            m=r//d;j=(2*m-1-s//d)//2
            assert 0<=2*j<=m-2 and s==2*r-(2*j+1)*d
        orders+=1
    print(f'PASS {total} full-deck witness pairs, {slots} size comparisons, {orders} exact arithmetic count identities.')
    for r in (12,60,180,360,660,1200,2520,5040,55440):
        if isprime(2*r+1):
            k=r-1+predicted_high_count(r)
            print(f'prime p={2*r+1}: {k}/{2*r} mandatory by small and periodic families ({k/(2*r):.8f})')


if __name__=='__main__':run()
