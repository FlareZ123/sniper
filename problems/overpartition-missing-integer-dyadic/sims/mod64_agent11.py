"""Exact modulo-64 companion for Sarmah--Kalita Q1(k=4).

Requires sympy for exact integer factorization; direct product check is stdlib.
Usage: python mod64_agent11.py --max-n 31
No extrapolation to eventual periodicity is claimed.
"""
from functools import lru_cache
from math import isqrt
from argparse import ArgumentParser
from sympy import divisor_count

@lru_cache(None)
def odd_square_sum(n):
    N = 1 << n
    return sum(int(divisor_count(N-u*u)) for u in range(1,isqrt(N-1)+1,2))

@lru_cache(None)
def odd_a_count(n):
    if n < 2:
        return n
    return odd_square_sum(n) + odd_a_count(n-2)

@lru_cache(None)
def c(n):
    if n < 2:
        return -n
    return c(n-2)-odd_square_sum(n)+2*odd_square_sum(n-2)+2*odd_a_count(n-2)

# n=0 needs an empty S sum (already evaluated correctly); n=1 is 1.
def mod64(n):
    assert n >= 4
    return (2*(n%2==0)+4*(n+1)+8*c(n)+16*(n*(n+1)//2+1+2*(n//2))+32*(n%4!=0))%64

def direct_product(N):
    # Product (1+3q^j)/(1+q^j): for each j, multiply by
    # 1+2q^j/(1+q^j).  New coefficient is old coefficient plus
    # 2 times alternating sum of earlier old coefficients.
    f = [1] + [0]*N
    for j in range(1,N+1):
        for r in range(j):
            alt = 0
            for m in range(r,N+1,j):
                old = f[m]
                f[m] = (old + 2*alt)%64
                alt = (old-alt)%64
    return f[N]

if __name__ == "__main__":
    p = ArgumentParser()
    p.add_argument("--max-n",type=int,default=31)
    args = p.parse_args()
    for n in range(4,min(9,args.max_n)+1):
        N=1<<n
        assert c(n)==sum((-1)**u*int(divisor_count(N-u*u)) for u in range(1,isqrt(N-1)+1))
        assert mod64(n)==direct_product(N)
    for n in range(4,args.max_n+1):
        s=odd_square_sum(n)
        assert s%4==2
        print(n,s%8,c(n)%8,mod64(n),flush=True)
    for n in range(4,args.max_n-15):
        assert (mod64(n+16)-mod64(n)+8*sum(odd_square_sum(n+2*i) for i in range(1,9)))%64==0
        if mod64(n+16)!=mod64(n):
            print("finite violation",n,mod64(n),mod64(n+16))
