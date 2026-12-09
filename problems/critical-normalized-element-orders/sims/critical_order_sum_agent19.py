"""Exact arithmetic diagnostics for Agent19 critical normalized order sums."""
from fractions import Fraction as F
from math import gcd, isqrt

def psi(n):
    return sum(n // gcd(i, n) for i in range(n))

def active_table():
    c = F(31, 144)
    expected = {
        4: [(3,F(11,48),F(31,33))],
        8: [(3,F(5,16),F(31,45)),(5,F(103,400),F(775,927)),
            (7,F(185,784),F(1519,1665)),(11,F(421,1936),F(3751,3789))]
    }
    for w in (4,8):
        rows = []
        for n in range(3,9*w//4+1,2):
            f = F(3*psi(n)+w*n,16*n*n)
            if f >= c:
                rows.append((n,f,c/f))
        assert rows == expected[w], rows
        for n,f,t in rows:
            assert t.denominator % 3 == 0
            assert n == 3 or t > F(7,9)
        print(w,rows)
    assert F(211,3600)-F(63,1075)==F(1,154800)

def prime_support():
    limit = 12_000_000
    sieve = bytearray(b'\1')*(limit+1)
    sieve[:2] = b'\0\0'
    for p in range(2,isqrt(limit)+1):
        if sieve[p]:
            sieve[p*p:limit+1:p] = b'\0'*((limit-p*p)//p+1)
    primes = [p for p in range(3,limit+1,2) if sieve[p]]
    scale = 10**30
    cases = [(7,11,{11},3,5),(27,43,{43},3,5),(13,27,{3},5,13),
             (31,99,{3,11},20,73),(31,63,{3,7},5,13),
             (211,2475,{3,5,11},751513,11406277)]
    for num,den,forced,want,last in cases:
        L=U=scale
        for p in sorted(forced):
            assert sieve[p]
            L=L*p//(p+1)
            U=(U*p+p)//(p+1)
        k=len(forced)
        for p in primes:
            if p in forced:
                continue
            prevL=L
            L=L*p//(p+1)
            U=(U*p+p)//(p+1)
            k+=1
            if U*den < num*scale:
                assert prevL*den >= num*scale
                assert (k,p)==(want,last)
                print(f"{num}/{den}: k>={k}, last={p}, preceding L={prevL}, crossing U={U}")
                break
        else:
            raise AssertionError("no crossing")
if __name__=="__main__":
    active_table()
    prime_support()
    print("PASS")
