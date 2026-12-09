#!/usr/bin/env python3
"""Exact small-j exclusions accompanying general-residue-agent14.md.

Uses only integer arithmetic; it does not enumerate subsets or invoke a CAS.
"""
from math import comb, isqrt


def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def factors(n):
    ans = []
    for d in range(2, isqrt(n) + 1):
        if n % d == 0:
            ans.append(d)
            while n % d == 0:
                n //= d
        if d*d > n:
            break
    if n > 1:
        ans.append(n)
    return ans


def nonresonant(p, r, j):
    weights = [(-1)**b * comb(j, b) for b in range(j+1)]
    powers = [pow(r-b, j, p) for b in range(j+1)]
    for k in range(j+1, p-1):
        if sum(w*v for w,v in zip(weights,powers)) % p == 0:
            return False
        powers = [(r-b)*v % p for b,v in enumerate(powers)]
    return True


def log_table(p):
    n = p-1
    divisors = factors(n)
    t = next(t for t in range(2,p) if all(pow(t,n//d,p) != 1 for d in divisors))
    logs = {}
    x = 1
    for k in range(n):
        logs[x] = k
        x = x*t % p
    assert len(logs) == n and x == 1
    return logs


def trim(a):
    while a and not a[-1]:
        a.pop()
    return a


def remainder(a,b,q):
    a = a[:]
    inv = pow(b[-1], -1, q)
    nz = [(i,v) for i,v in enumerate(b) if v]
    while len(a) >= len(b):
        k = len(a)-len(b)
        c = a[-1]*inv % q
        if c:
            for i,v in nz:
                a[k+i] = (a[k+i]-c*v) % q
        trim(a)
    return a


def gcd_degree(a,b,q):
    a,b = trim(a),trim(b)
    while b:
        a,b = b,remainder(a,b,q)
    return len(a)-1


def repeated_exclusion(p,r,j,q,logs):
    m = p+j
    if q == p or not prime(q) or comb(m,r) % q or q*comb(p-1,r) <= comb(m,r):
        return False
    n = p-1
    f = [0]*n
    for b in range(j+1):
        k = logs[r-b]
        f[k] = (f[k]+(-1)**b*comb(j,b)) % q
    return gcd_degree(f, [q-1]+[0]*(n-1)+[1], q) == 1


def distinct_exclusion(p,r,j):
    # Theorem 2 is automatic for distinct j=2 or j=3 extras.
    return (j in (2,3) and (1<<j) <= r and 2*r != p+j
            and p > comb(1<<(j+1),2)+j*(1<<(j+1)))


def scan():
    records = []
    for p in range(1253,1371):
        if not prime(p):
            continue
        j=2; m=p+j
        logs=log_table(p)
        for r in range(630,min((p+j)//2+1,665)):
            if max(factors(m))>r or not (2*r<=m and 2*j*m<p*(p-j)):
                continue
            if not nonresonant(p,r,j) or not distinct_exclusion(p,r,j):
                continue
            for q in range(r+1,m+1):
                if q==p or not prime(q) or not (m-r+1 <= q <= m):
                    continue
                if repeated_exclusion(p,r,j,q,logs):
                    records.append((m,r,p,q)); break
    return records


if __name__ == '__main__':
    rows=scan()
    for row in rows:
        print(*row)
    print('PASS',len(rows),'full exclusions in the r-smooth window')
