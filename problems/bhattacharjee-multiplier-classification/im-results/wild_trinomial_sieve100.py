#!/usr/bin/env python3
"""Exact degree obstruction for Bhattacharjee Conjecture 9.1.

The local theorem gives the complete Q_p factor-degree multiset of the
reduced polynomial when p^b <= 2^a, with m=a*g, k=b*g, gcd(a,b)=1.
No finite computation proves the local theorem: it is proved in the
companion manuscript. This script uses the theorem to certify exclusions.
"""
import argparse
import json
from math import gcd, isqrt
from pathlib import Path


def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))


def divisors(n):
    low = [d for d in range(1, isqrt(n) + 1) if n % d == 0]
    return low + [n // d for d in reversed(low) if d * d != n]


def phi(n):
    v = n
    m = n
    for p in range(2, isqrt(n) + 1):
        if m % p == 0:
            v -= v // p
            while m % p == 0:
                m //= p
    if m > 1:
        v -= v // m
    return v


def order_mod(p, d):
    assert gcd(p, d) == 1
    order = phi(d)
    # Prime-factor stripping with exact modular powers.
    for ell in divisors(order):
        if ell > 1 and prime(ell):
            while order % ell == 0 and pow(p, order // ell, d) == 1:
                order //= ell
    assert pow(p, order, d) == 1
    return order


def local_cluster_degrees(m, g, p):
    assert m % g == 0 and prime(p) and p % 4 == 3
    a, q, h = m // g, 1, g
    while h % p == 0:
        q *= p
        h //= p
    degrees = []
    for d in divisors(4*h):
        if (2*h) % d == 0:
            continue
        f = order_mod(p, d)
        assert d % 4 == 0 and f % 2 == 0 and phi(d) % f == 0
        degrees.extend([a*q*f] * (phi(d)//f))
    assert sum(degrees) == 2*m
    return sorted(degrees), q, h


def bmod(a, b):
    assert b > 0
    db = b.bit_length()
    while a.bit_length() >= db:
        a ^= b << (a.bit_length() - db)
    return a


def bgcd(a, b):
    while b:
        a, b = b, bmod(a, b)
    return a


def bsquare(a, mod):
    z = 0
    while a:
        bit = a & -a
        i = bit.bit_length() - 1
        z |= 1 << (2*i)
        a ^= bit
    return bmod(z, mod)


def bdivexact(a, b):
    z = 0
    db = b.bit_length()
    while a.bit_length() >= db:
        k = a.bit_length() - db
        z ^= 1 << k
        a ^= b << k
    assert a == 0
    return z


def mod2_degrees(m):
    # The reciprocal of the source trinomial, X^(2m+1)+X+1.
    # Its derivative is X^(2m)+1 and gcd is 1, so it is squarefree.
    n = 2*m + 1
    f = (1 << n) | 3
    assert bgcd(f, (1 << (n-1)) | 1) == 1
    degrees = []
    x, y, d = 2, 2, 1
    while f.bit_length()-1 >= 2*d:
        y = bsquare(y, f)
        h = bgcd(y ^ x, f)
        if h > 1:
            dh = h.bit_length()-1
            assert dh % d == 0
            degrees.extend([d]*(dh//d))
            f = bdivexact(f, h)
            if f == 1:
                break
            y = bmod(y, f)
        d += 1
    if f > 1:
        degrees.append(f.bit_length()-1)
    assert sum(degrees) == n
    return degrees


def subset_bits(ds):
    bits = 1
    for d in ds:
        bits |= bits << d
    return bits


def candidate_bits(m, g, parity):
    a = m//g
    bits = 0
    for j in range(1, g):
        half = a*j
        if parity and m % 2 == 0 and half % 2:
            continue
        bits |= 1 << (2*half)
    return bits


def positions(bits):
    ans = []
    while bits:
        bit = bits & -bits
        ans.append(bit.bit_length()-1)
        bits ^= bit
    return ans


def census(max_m, max_p):
    primes = [p for p in range(3, max_p+1, 4) if prime(p)]
    counts = dict(triples=0, source_and_previous=0, baseline_parity=0,
                  new_total=0, new_p_power=0, new_mixed_wild=0, new_tame=0,
                  remaining=0)
    examples = {"p_power": [], "mixed_wild": [], "tame": []}
    old_mod2_pairs = old_beyond_source = total_pairs = 0
    for m in range(2, max_m+1):
        gs = [g for g in divisors(m) if g>1]
        if not gs:
            continue
        mod2 = mod2_degrees(m)
        bits2 = subset_bits(mod2)
        for g in gs:
            a = m//g
            old_bits = candidate_bits(m,g,False)
            new_base = bits2 & candidate_bits(m,g,True)
            source_c = g == 2 and m % 4 == 2
            total_pairs += 1
            if not (bits2 & old_bits):
                old_mod2_pairs += 1
                old_beyond_source += not source_c
            for p in primes:
                if p > (1 << a):
                    break  # dominance alone covers every reduced b >= 1
                counts['triples'] += 1
                if source_c or not (bits2 & old_bits) or (p == 3 and a == 2):
                    # The last is A78's uniform p=3,m=2k result; b=1 is
                    # the only non-dominant b when a=2,p=3.
                    counts['source_and_previous'] += 1
                    continue
                if not new_base:
                    counts['baseline_parity'] += 1
                    continue
                ds, q, h = local_cluster_degrees(m,g,p)
                bits_p = subset_bits(ds) & ((1 << (2*m))-1) & ~1
                if new_base & bits_p:
                    counts['remaining'] += 1
                    continue
                counts['new_total'] += 1
                key = 'p_power' if h == 1 else 'mixed_wild' if q > 1 else 'tame'
                counts['new_'+key] += 1
                if len(examples[key]) < 12:
                    examples[key].append(dict(m=m,g=g,p=p,a=a,q=q,h=h,
                        local=ds,mod2=mod2,baseline_possible=positions(new_base),
                        local_possible=positions(bits_p)))
    assert counts['new_total']==sum(counts['new_'+key] for key in examples)
    assert counts['triples']==sum(counts[k] for k in ('source_and_previous','baseline_parity','new_total','remaining'))
    return dict(max_m=max_m,max_p=max_p,primes=primes,counts=counts,
                old_mod2=dict(pairs=total_pairs,excluded=old_mod2_pairs,beyond_source=old_beyond_source),
                examples=examples)


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--max-m',type=int,default=384)
    p.add_argument('--max-p',type=int,default=199)
    p.add_argument('--out',type=Path)
    args = p.parse_args()
    result = census(args.max_m,args.max_p)
    text = json.dumps(result,indent=2,sort_keys=True)+'\n'
    if args.out:
        args.out.write_text(text)
    print(json.dumps({k:v for k,v in result.items() if k != 'examples'},indent=2))
