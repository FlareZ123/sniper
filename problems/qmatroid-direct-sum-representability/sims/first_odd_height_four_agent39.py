#!/usr/bin/env python3
"""Exact binary polynomial checks. Bits are coefficients, no field libraries."""
from itertools import product


def deg(a):
    return a.bit_length() - 1


def mul(a, b):
    c = 0
    while b:
        if b & 1:
            c ^= a
        a <<= 1
        b >>= 1
    return c


def rem(a, b):
    assert b
    while a and deg(a) >= deg(b):
        a ^= b << (deg(a) - deg(b))
    return a


def gcd(a, b):
    while b:
        a, b = b, rem(a, b)
    return a


def span(bs):
    out = [0]
    for b in bs:
        out += [a ^ b for a in out]
    assert len(set(out)) == 2 ** len(bs)
    return out[1:]


def good_gcd(n, bs):
    v = span(bs)
    return all(max(deg(a), deg(b)) - deg(gcd(a, b)) >= n
               for i, a in enumerate(v) for b in v[:i])


def good_product(n, bs):
    # Independent direct-product test, no gcd or reduced-ratio routine.
    seen = set()
    for b in span(bs):
        for a in range(1, 1 << n):
            c = mul(a, b)
            if c in seen:
                return False
            seen.add(c)
    return True


def graph(f, h):
    return [1, f, (f << 1) ^ 4, (f << 2) ^ h]


BASE = [(5, [1, 32, 86, 146]), (6, graph(98, 20)),
        (7, graph(158, 26)), (8, graph(418, 20))]
BASE += [(n, graph(f, 6)) for n, f in enumerate(
    [706, 1546, 2618, 4698, 8482, 16842, 33138, 65538,
     131122, 262458, 524794, 1048698, 2097578], 9)]



# Moduli for n=5,...,60, in that order.
MODULI=[3865,11403,42281,231809,1024709,2662311,15868637,46970471,135599023,872976297,2659509559,15178345381,46673877299,265555747257,637836148503,2455179248939,17341483987881,70004114063493,188371599355609,1049203344820949,3345809843472185,10337160921432151,71921902368414293,186920808878186027,975238414318731013,2630149512130006257,17379618292509734317,50748087851429275597,216819194145596793873,1034391729701969907185,4671647203302693706373,14956518039861220303497,70985846634181790869733,196627233779829656620963,623456188257395671276553,4333424568465304271305361,15511205119917647202661521,61174939603001360021455277,307695397474196471476972541,948599647912535985712009469,4370829530701344870828721685,13836982322652287896226385407,73305626252185452040280272561,252088912039332307017907258185,966349326487468264503827514905,4647115656489112578297206249925,10797157497843559913392388554459,79873977220176609927055385984081,257286607165369677695199288869049,734283542212641585355187722836531,4809849967636351442511445572174209,10428760834730867351856478332004401,51806786205984349529925687033555287,247590860605468041185742168442473573,847326104409310159763304445706734875,4459688832636825048144961129644872905]

def irreducible(p):
    m=deg(p)
    x=2
    f=x
    for i in range(1,m//2+1):
        f=rem(mul(f,f),p)
        if gcd(f^x,p)!=1:
            return False
    return True

def rank(v):
    piv={}
    for x in v:
        while x:
            d=deg(x)
            if d in piv:
                x^=piv[d]
            else:
                piv[d]=x
                break
    return len(piv)

def check(n,bs,p):
    assert deg(p)==2*n+1 and irreducible(p)
    B=span(bs)
    assert len(B)==15 and all(0<b<1<<deg(p) for b in B)
    AB={b:[rem(b<<i,p) for i in range(n)] for b in B}
    # Direct finite-field rank, not ordinary-polynomial parity masks.
    for j,b in enumerate(B):
        for c in B[:j]:
            assert rank(AB[b]+AB[c])==2*n
    if n<=12:
        prods=[rem(mul(a,b),p) for a in range(1,1<<n) for b in B]
        assert 0 not in prods and len(set(prods))==len(prods)

if __name__=='__main__':
    assert len(MODULI)==56
    bases=dict(BASE)
    for n,p in enumerate(MODULI,5):
        bs=bases[n] if n in bases else graph(706^(7017352<<(n-22)),6)
        check(n,bs,p)
    print('PASS 56 irreducible moduli; 5880 pair-rank checks; 8 direct-product checks')
