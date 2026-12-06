"""Exact finite certificate for WNT 2024 problem 024:06.
No external libraries. All comparisons are integer comparisons.
"""
from math import isqrt, prod


def first_primes(count):
    bound = 16
    while True:
        sieve = bytearray(b'\x01') * (bound + 1)
        sieve[:2] = b'\x00\x00'
        for p in range(2, isqrt(bound) + 1):
            if sieve[p]:
                sieve[p*p::p] = b'\x00' * ((bound-p*p)//p+1)
        ps = [i for i in range(2, bound + 1) if sieve[i]]
        if len(ps) >= count:
            return ps[:count]
        bound *= 2


def factors(n):
    s = set()
    d = 2
    while d*d <= n:
        if n % d == 0:
            s.add(d)
            while n % d == 0:
                n //= d
        d += 1
    if n > 1:
        s.add(n)
    return s


def main():
    N = 8192
    assert 69**N * prod(h**(2**h) for h in range(1,13)) * 13**2 > 750**N
    ps = first_primes(N)
    P = Q = F = 1
    qi = 0
    exceptional = []
    equality = []
    tested = 0
    for L in range(1,N):
        P *= ps[L-1]
        F *= L
        while ps[qi] <= L:
            Q *= ps[qi]
            qi += 1
        if L % 2 == 0:
            continue
        c = (L-1)//2
        if P*F > Q*(c+1)**(2*L):
            continue
        exceptional.append(L)
        for k in range(c*c+1,(c+1)**2+1):
            primes = set().union(*(factors(n) for n in range(k-c,k+c+1)))
            assert len(primes) <= L, (L,k,primes)
            if len(primes) == L:
                equality.append((c,k,tuple(sorted(primes))))
            tested += 1
    print('Exceptional lengths:', exceptional)
    print('Directly checked centers:',tested)
    print('Equality cases:', equality)
    print('PASS: all odd lengths <8193, exact analytic-tail certificate')

if __name__ == '__main__':
    main()
