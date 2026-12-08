#!/usr/bin/env python3
"""Independent exact rank count and literal small matrix tuple enumeration.
No external dependencies. Run with Python 3. This is diagnostic, not the proof.
"""
from itertools import product


def predicted(r, n, p, v):
    h, s = divmod(n, r + 2)
    i = r*h + s
    low = i*(i-1)//2 + r*h*h
    sign = (-1)**i
    delta = r+3-2*s
    if delta > 0:
        return low, sign if s == 0 else -sign, v*low
    if delta < 0:
        e = low+delta
        return e, sign, v*e
    e = low+h+1
    c = sign if r == 1 else 2*sign
    extra = 0 if r == 1 or p != 2 else s-2 if v == 1 and h == 0 else 1
    return e, c, v*e+extra


def gauss_rows(n, q, mod=None):
    row = [1]
    for m in range(1, n+1):
        row = [1] + [(row[k-1] + q**k*row[k]) % mod if mod else row[k-1] + q**k*row[k]
                     for k in range(1, m)] + [1]
    return row


def count(r, n, q, mod=None):
    # Sum over the actual dimension of the combined image.
    total = 0
    for u, gaussian in enumerate(gauss_rows(n, q, mod)):
        t = n-u
        if u > r*t:
            continue
        power = pow(q, r*t, mod) if mod else q**(r*t)
        term = gaussian
        for k in range(u):
            term *= power - (pow(q, k, mod) if mod else q**k)
            if mod:
                term %= mod
        total += term
        if mod:
            total %= mod
    return total


def check(r, n, p, v, exact=False):
    q = p**v
    e, c, vp = predicted(r, n, p, v)
    mod = p**max(v*(e+1), vp+1)
    b = count(r, n, q, None if exact else mod)
    assert b % q**(e+1) == c*q**e % q**(e+1), (r,n,q,e,c,b)
    assert b % p**vp == 0 and b % p**(vp+1) != 0, (r,n,q,vp,b)


def matmul(a, b, n, p):
    return tuple(sum(a[i*n+k]*b[k*n+j] for k in range(n)) % p
                 for i in range(n) for j in range(n))


def literal_counts(n, p, max_r):
    zero = (0,)*(n*n)
    sq = [a for a in product(range(p), repeat=n*n) if matmul(a,a,n,p)==zero]
    compat = [sum(1<<j for j,b in enumerate(sq)
                  if matmul(a,b,n,p)==zero and matmul(b,a,n,p)==zero) for a in sq]
    # Separate memoized walk with current compatible choices, not a clique census.
    from functools import lru_cache
    @lru_cache(None)
    def rec(mask, r):
        if r == 0:
            return 1
        if r == 1:
            return mask.bit_count()
        ans, choices = 0, mask
        while choices:
            bit = choices & -choices
            j = bit.bit_length()-1
            choices ^= bit
            ans += rec(mask & compat[j], r-1)
        return ans
    available = (1<<len(sq))-1
    for r in range(1,max_r+1):
        assert rec(available,r) == count(r,n,p), (r,n,p)
    return max_r


def main():
    cases = 0
    for p,v in [(2,1),(2,2),(2,3),(3,1),(3,2),(5,1),(7,1),(11,1)]:
        for r in range(1,13):
            for n in range(0,37):
                check(r,n,p,v,exact=n<=12)
                cases += 1
    # Long odd-r h=0 two-adic exception and several larger reflected cells.
    for r in range(3,62,2):
        for p,v in [(2,1),(2,2),(3,1)]:
            check(r,(r+3)//2,p,v)
            cases += 1
    direct = sum(literal_counts(n,p,5) for p,n in [(2,0),(2,1),(2,2),(2,3),(3,1),(3,2)])
    print(f'PASS {cases} rank-sum valuation/residue cases; {direct} literal matrix tuple counts')

if __name__ == '__main__':
    main()
