#!/usr/bin/env python3
"""Independent exact finite norm-order checks. No external dependencies.

This is a finite diagnostic of the all-t proof, NOT its justification.
The large witnesses use deterministic Miller-Rabin for unsigned 64-bit inputs.
"""
from math import isqrt, prod

SECTORS = ((1,1),(1,-1),(-1,1),(-1,-1))


def primes_up_to(n):
    s = bytearray(b'\x01')*(n+1)
    s[:2] = b'\x00\x00'
    for p in range(2,isqrt(n)+1):
        if s[p]:
            s[p*p::p] = b'\x00'*(((n-p*p)//p)+1)
    return [p for p in range(2,n+1) if s[p]]


def factor(n, primes):
    out = []
    for p in primes:
        if p*p > n:
            break
        if n%p == 0:
            a = 0
            while n%p == 0:
                n //= p
                a += 1
            out.append((p,a))
    if n > 1:
        out.append((n,1))
    return out


def sector(m):
    return (1 if (-m)%3 == 1 else -1, 1 if (-m)%5 in (1,4) else -1)


def prime_power_rows(t, primes):
    """All positive odd rows u^2 + m v^2 = 2^(t+2), m a prime power."""
    N = 1 << (t+2)
    found = {}
    for u in range(1,isqrt(N-1)+1,2):
        R = N-u*u
        fs = factor(R,primes)
        assert prod(p**a for p,a in fs) == R
        odd = [(p,a) for p,a in fs if a%2]
        if len(odd) != 1:
            continue
        D,e = odd[0]
        assert D%8 == 7
        for j in range(1,e+1,2):
            m = D**j
            v = isqrt(R//m)
            assert u*u+m*v*v == N and u%2 and v%2
            assert m not in found, ('nonunique norm row',t,m)
            found[m] = (u,v,D)
    return found


def divisors(n):
    return [d for d in range(1,n+1) if n%d == 0]


def reduced_class_number(D):
    """One reduced positive primitive form per class for prime D=7 mod 8."""
    count=0
    for a in range(1,isqrt(D//3)+1):
        for b in range(-a,a+1):
            if (b*b+D)%(4*a):
                continue
            c=(b*b+D)//(4*a)
            if a>c or ((abs(b)==a or a==c) and b<0):
                continue
            count += 1
    return count


def is_prime64(n):
    # Deterministic bases for n < 2^64; no probable-prime assumption here.
    assert 0 <= n < 1<<64
    if n < 2:
        return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n%p == 0:
            return n==p
    d=n-1; s=0
    while d%2==0:
        d//=2; s+=1
    for a in (2,325,9375,28178,450775,9780504,1795265022):
        if a%n==0:
            continue
        x=pow(a,d,n)
        if x in (1,n-1):
            continue
        for _ in range(s-1):
            x=x*x%n
            if x==n-1:
                break
        else:
            return False
    return True


def large_witness(t):
    N=1<<(t+2)
    cutoff=1<<(max(divisors(t)[:-1])+2)
    seen={}
    for u in range(1,min(100_000,isqrt(N-cutoff)),2):
        D=N-u*u
        e=sector(D)
        if e not in ((1,-1),(-1,1)) or e in seen:
            continue
        if is_prime64(D):
            assert D%8==7 and D>cutoff
            # Norm row at t, impossible at any smaller divisor d of t.
            seen[e]=(D,u)
            if len(seen)==2:
                return seen
    raise AssertionError(('missing bounded-search witness',t))


def main():
    B=25
    primes=primes_up_to(isqrt(1<<(B+2)))
    cumulative={t:prime_power_rows(t,primes) for t in range(1,B+1,2)}
    total=0
    for t,rows in cumulative.items():
        proper=divisors(t)[:-1]
        inherited=set().union(*(cumulative[d] for d in proper))
        assert inherited<=rows.keys()
        exact=set(rows)-inherited
        got=tuple(sum(sector(m)==e for m in exact)%2 for e in SECTORS)
        f=factor(t,primes)
        squarefree=all(a==1 for p,a in f)
        expected=(0,0,0,1) if t==1 else (0,1,1,0) if squarefree else (0,0,0,0)
        assert got==expected,(t,got,expected)
        if t>1 and squarefree and f[-1][0]%8 in (3,5):
            for e in ((1,-1),(-1,1)):
                # Independently determine h_D by membership of D in rows for d|t.
                candidates={rows[m][2] for m in exact if sector(m)==e}
                assert candidates
                assert all(D not in inherited and D in rows for D in candidates)
                D=min(candidates)
                if D<100_000:
                    assert reduced_class_number(D)%t==0
                print('exact squarefree t',t,'sector',e,'prime D',D)
        total+=len(rows)
    for t in (33,39,51,55,57):
        print('independent large prime witnesses at t',t,large_witness(t))
    print('PASS: complete prime-power norm-row enumeration for 13 odd t<=25;',total,'cumulative rows; exact-order sector parity and prime-field extraction; 10 larger prime witnesses.')

if __name__=='__main__':
    main()
