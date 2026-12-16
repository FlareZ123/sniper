#!/usr/bin/env python3
"""Exact local primitive-solubility sieve for toric rank-three factor pairs.

A rejected k has no rational rank-three Gram obstruction. A retained k
is only everywhere locally soluble in at least one divisor class; it is
not certified to have a rational point. See local-rank-threefold-agent28.md.
"""
from math import isqrt, gcd
from functools import lru_cache


def valuation(n, p):
    assert n != 0 and p >= 2
    n = abs(n)
    v = 0
    while n % p == 0:
        v += 1
        n //= p
    return v, n


@lru_cache(maxsize=None)
def factor(n):
    assert n > 0
    out = []
    p = 2
    while p*p <= n:
        if n % p == 0:
            v, n = valuation(n, p)
            out.append((p, v))
        p = 3 if p == 2 else p+2
    if n > 1:
        out.append((n, 1))
    return tuple(out)


def divisors(n):
    ds = [1]
    for p, v in factor(n):
        ds = [d*p**j for d in ds for j in range(v+1)]
    return sorted(ds)


def square_mod(x, p):
    x %= p
    return x == 0 or pow(x, (p-1)//2, p) == 1


def good2(t, g):
    k = t*g
    if k % 2 == 0:
        return bool(t % 2 or g % 2)
    if k % 4 == 3 or t % 8 == 7 or g % 8 == 7:
        return True
    if t % 4 == 1:
        return False
    return k % 16 == 9 and (k == 9 or valuation(k-9, 2)[0] % 2 == 1)


def good3(t, g):
    k = t*g
    if t % 3 or g % 3:
        return 2 in (t % 3, g % 3)
    v, tu = valuation(t, 3)
    w, gu = valuation(g, 3)
    if min(v, w) > 1:
        return False
    if max(v, w) > 1:
        return (tu if v == 1 else gu) % 3 == 2
    if tu % 3 != 1 or gu % 3 != 1:
        return False
    return k == 9 or valuation(k//9-1, 3)[1] % 3 == 2


def good_odd_large(t, g, p):
    assert p >= 5
    k = t*g
    if k % p == 0:
        return t % p != 0 or g % p != 0 or p % 3 == 1
    if k % p == 1:
        return square_mod(-t, p)
    if k % p == 9 % p:
        if square_mod(-t, p):
            return True
        return square_mod(3*t, p) and (k == 9 or valuation(k-9, p)[0] % 2 == 0)
    return True


def local_classes(k):
    assert k >= 9
    primes = {p for n in (k, k-1, k-9) if n > 0 for p,_ in factor(n) if p >= 5}
    return [(t, k//t) for t in divisors(k) if t*t <= k and
            good2(t,k//t) and good3(t,k//t) and
            all(good_odd_large(t,k//t,p) for p in primes)]


def exact_positive_witness(k, a, b, d, e, t, g):
    return min(a,b,d,e,t,g)>0 and gcd(a,b)==1 and a*b==d*e and t*g==k and a*a+b*b+t*d*d+g*e*e==(k-1)*a*b


def global_congruence(k):
    # True means the elementary reciprocity obstruction does not rule it out.
    if k % 4 == 0 or k % 8 == 5 or k % 16 == 1:
        return False
    if k % 16 == 9 and k != 9 and valuation(k-9,2)[0] % 2 == 0:
        return False
    return True


if __name__ == '__main__':
    import argparse
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--limit',type=int,default=200)
    p.add_argument('--list',action='store_true')
    args = p.parse_args()
    kept = []
    for k in range(9,args.limit+1):
        classes=local_classes(k)
        if classes:
            assert global_congruence(k), (k,classes)
            assert not (k%2 and any(t%8==7 or g%8==7 for t,g in classes)), (k,classes)
            kept.append(k)
            if args.list:
                print(k,classes)
    print('range',9,args.limit,'retained',len(kept),'rejected',args.limit-8-len(kept))
    if args.limit<=500:
        print('retained k:',kept)
