#!/usr/bin/env python3
"""All-order four-character tensor and uniform eight-field mixed lower bound.
The companion-trace period certificate uses exactly 2r consecutive matches,
then Cayley-Hamilton. Independent prime-power norm-row checks through order 25.
"""
from itertools import combinations, product
from math import isqrt, lcm, prod
import numpy as np
from hecke_four_character133 import (
    PRIMES, EXPECTED, G7, manin_matrix, relative_traces,
)


def parity(trace, n, ps):
    c = 2 ** len(ps)
    mod = 4 * c
    z = (int(trace) - (c - 1) * (1 + pow(2, n, mod))) % mod
    assert z % 2 == 0
    ss = c // 2 if len({p % 8 for p in ps}) == 1 else 0
    u = (pow(2, n, 2 * c) + 1 - c - ss - z // 2) % (2 * c)
    assert u % c == 0
    return u // c


def expected_cumulative(N, n):
    a = int(n % 4 == 3)
    b = int(n % 8 in (3, 5))
    f = int(n % 5 in (2, 4))
    g = int(n % 5 in (0, 1))
    j = G7[n % 7]
    e = int(n == 1)
    return {
        3: 1 ^ e, 5: 1 ^ e, 11: 1, 13: 1 ^ e,
        15: 0, 33: 0, 39: a, 55: 1 ^ a ^ e,
        65: 1 ^ a ^ e, 143: f,
        165: 1 ^ b ^ e, 195: 0, 429: f,
        715: g ^ e, 2145: j ^ a ^ b ^ 1 ^ g ^ e,
    }[N]


def certify(ps, r, p):
    A = manin_matrix(ps)
    assert len(A) == r
    mod = 2 ** (len(ps) + 2)
    T = relative_traces(A, max(286, 6 + 2*r - 1 + p), mod)
    assert np.array_equal(T[6:6+2*r], T[6+p:6+p+2*r])
    return T


def tensor(s, a, b, f, g, j):
    return [s^a^b^g^j, a^g^j, s^a^b^g^j, a^g^j,
            s^a^b^f^g^j, a^f^g^j, s^b^f^g^j, s^f^g^j,
            a^b^j, j, s^b^j, a^j, a^b^j, j, a^b^j, j]


def moments(s,a,b,f,g,j):
    return [0, s, s, 0, 0, 0, a^s, b^s,
            s, a, a^s, 0, f, f, g^s, j^a^b^g^s]


def bits_xor(values):
    out = 0
    for v in values:
        out ^= v
    return out


def factor(n):
    f = {}
    while n % 2 == 0 and n > 1:
        f[2] = f.get(2,0)+1
        n //= 2
    p = 3
    while p*p <= n:
        while n % p == 0:
            f[p] = f.get(p,0)+1
            n //= p
        p += 2
    if n > 1:
        f[n] = 1
    return f


def divs(t):
    ps = tuple(factor(t))
    return [t//prod(x) for k in range(len(ps)+1) for x in combinations(ps,k)]


def exact_tensor(t):
    fs = factor(t)
    ds = divs(t)
    s = int(all(e == 1 for e in fs.values()))
    a = int(len(fs)==1 and next(iter(fs))%4 == 3)
    b = int(len(fs)==1 and next(iter(fs))%8 in (3,5))
    f = bits_xor(int(d%5 in (2,4)) for d in ds)
    g = bits_xor(int(d%5 in (0,1)) for d in ds)
    j = bits_xor(G7[d%7] for d in ds)
    return tensor(s,a,b,f,g,j)


def norm_check():
    U = {}
    for t in range(1,26,2):
        c = [0]*16
        Q = 2**(t+2)
        for u in range(1,isqrt(Q)+1,2):
            m = Q-u*u
            if m <= 0:
                continue
            fs = factor(m)
            odd = [(p,e) for p,e in fs.items() if e%2]
            if len(odd) != 1:
                continue
            p,e = odd[0]
            i = 0
            for ell in PRIMES:
                assert p%ell
                i = 2*i + int(pow(-p%ell,(ell-1)//2,ell)==ell-1)
            c[i] ^= ((e+1)//2)%2
        U[t] = c
        if t > 1:
            assert [bits_xor(U[d][i] for d in divs(t)) for i in range(16)] == exact_tensor(t)


# For n>=15 odd and divisible by 15, cumulative parity depends only on n mod 8.
# Pair rows are the exact certificate for the nonsingular cross block; the
# unspecified (11,37) entry is genuinely unnecessary.
GRAM = {
    (3,): (1,1,(1,1,1,1)), (5,): (1,1,(1,1,1,1)),
    (11,): (3,1,(1,1,1,1)), (19,): (3,1,(1,1,1,1)),
    (37,): (5,1,(1,1,1,1)), (53,): (9,4,(0,1,0,1)),
    (3,5): (5,2,(0,0,0,0)), (3,11): (9,2,(0,0,0,0)),
    (5,11): (13,4,(1,0,1,0)),
    (3,37): (25,8,(1,0,1,1)), (3,19): (13,2,(0,0,0,0)),
    (3,53): (37,20,(1,0,1,0)), (5,37): (37,2,(0,0,0,0)),
    (5,19): (21,8,(0,1,1,1)), (5,53): (53,6,(0,0,0,0)),
    (11,19): (41,2,(0,0,0,0)), (11,53): (109,24,(0,1,0,0)),
}


def gram_check(cached):
    for ps,(r,p,tab) in GRAM.items():
        T = cached[ps] if ps in cached else certify(ps,r,p)
        L = lcm(p,120)
        for n in range(15,15+L,30):
            u = parity(T[6+(n-6)%p],n,ps)
            assert u == tab[(n%8-1)//2], (ps,n,u,tab)
        assert bits_xor(tab) == int(ps in [(3,37),(5,19),(11,53)])


def main():
    cached = {}
    for k in range(1,5):
        for ps in combinations(PRIMES,k):
            N = prod(ps)
            r,p,_ = EXPECTED[N]
            T = certify(ps,r,p)
            cached[ps] = T
            for n in range(1,287,2):
                assert parity(T[n],n,ps) == expected_cumulative(N,n), (N,n)
        print('certified full moment tables through character degree', k, flush=True)
    for vals in product((0,1),repeat=6):
        y = moments(*vals)
        for minus in range(16):
            plus = sum((1-((minus>>(3-i))&1))<<i for i in range(4))
            assert tensor(*vals)[minus] == bits_xor(y[m] for m in range(16) if m&plus==plus)
    # Four-fold augmentation kills every mod-5 unit function.
    for h in product((0,1),repeat=4):
        for ks in product(range(4),repeat=4):
            v = h
            for k in ks:
                v = tuple(v[i]^v[(i+k)%4] for i in range(4))
            assert not any(v)
    gram_check(cached)
    norm_check()
    print('PASS: complete 15 moment tables including n=1,3,5; all 64 tensors;')
    print('4096 mod-5 augmentation cases; 17 uniform Gram projections;')
    print('12 exact nontrivial norm-row tensors through order 25.')


if __name__ == '__main__':
    main()
