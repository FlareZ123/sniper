#!/usr/bin/env python3
"""Exact parity certificates for Fernando-Kousik Q6.3, e=4.

The proof is in q63-complete-agent96.md. Only small finite support
calculations are required for all q, and all arithmetic here is integer.
"""
from math import comb

L = ((2, 1), (1, 3), (0, 1), (1, 1), (0, 2), (1, 2))
LQ = tuple((2-v, 1+u) for u, v in L)


def mul(s, t):
    out = set()
    for u, v in s:
        for a, b in t:
            p = (u+a, v+b)
            if p in out:
                out.remove(p)
            else:
                out.add(p)
    return out


def support(a, b):
    out = {(0, 0)}
    for x in [L]*a + [LQ]*b:
        out = mul(out, x)
    return out


def coeff(s, j):
    # Lucas: parity of binomial(j+s-1,s); formula is periodic in j.
    return int(((j+s-1) & s) == s)


def closed_hit(q, s, u, v):
    M = q*q+1
    t = (-(u+v*q)*pow(q+2, -1, M)) % M
    T, U = divmod(t, q)
    return coeff(s, T+1)*coeff(s, U)


def direct_hit(q, s, u, v):
    M = q*q+1
    t = (-(u+v*q)*pow(q+2, -1, M)) % M
    return sum(coeff(s, l)*coeff(s, (t-q*l) % M) for l in range(M)) % 2


def stable_hit(s, res, u, v):
    d = u-2*v
    l = next(l for l in range(1, 6) if (d+l*(res+2)) % 5 == 0)
    n0 = (d+2*l)*13 % 16
    if l <= 2:
        de = -1
    elif l <= 4:
        de = -2
    else:
        assert d % 5 == 0
        de = -2 if 1-2*(d//5)-v >= 0 else -3
    return coeff(s, n0+de+1)*coeff(s, -2*n0+l-v)


def run():
    for s, P, residues in [(6, 8, [1, 2]), (8, 16, list(range(1, 9)))]:
        assert [j for j in range(P) if coeff(s, j)] == residues
        assert all(coeff(s,j) == comb(j+s-1,s)%2 for j in range(4*P))
    for k0, a, b, res, size, hits in [(4,3,3,1,80,3), (5,7,1,2,114,23), (6,5,3,4,114,25)]:
        s = a+b
        terms = support(a,b)
        assert len(terms) == size
        assert all(-40 <= u-2*v <= 0 and 6 <= v <= 24 for u,v in terms)
        assert sum(stable_hit(s,res,u,v) for u,v in terms) == hits and hits%2 == 1
        q = 2**k0
        assert a+b*q < q*q-1
        assert sum(closed_hit(q,s,u,v) for u,v in terms)%2 == 1
        assert all(closed_hit(q,s,u,v) == direct_hit(q,s,u,v) for u,v in terms)
        # Diagnostic checks, not the proof of uniformity.
        for k in (k0+4, k0+8, k0+12):
            q = 2**k
            assert q%5 == res and q%16 == 0
            assert all(closed_hit(q,s,u,v) == stable_hit(s,res,u,v) for u,v in terms)
        print(f'k={k0%4} mod 4: a,b={a},{b}; support={size}; stable hits={hits}; exact base q={2**k0} PASS')
    print('PASS: all k>=3 with k not 3 mod 4 (proof uses uniform digit lemma); k=3 mod 4 handled by order five')


if __name__ == '__main__':
    run()
