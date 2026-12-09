#!/usr/bin/env python3
"""Deterministic small-field replay of the subfield block-diagonal construction."""
from math import gcd


def check(q, m, poly):
    Q = q**m
    assert q >= 4 and q & (q - 1) == 0 and m >= 3 and m % 2

    def mul(a, b):
        c = 0
        while b:
            if b & 1:
                c ^= a
            b >>= 1
            a <<= 1
            if a & Q:
                a ^= poly
        return c

    def power(a, n):
        c = 1
        while n:
            if n & 1:
                c = mul(c, a)
            n >>= 1
            a = mul(a, a)
        return c

    assert all(power(a, Q-1) == 1 for a in range(1, Q))
    inv = [0] + [power(a, Q-2) for a in range(1, Q)]
    sigma = [power(a, q) for a in range(Q)]
    base = [a for a in range(Q) if sigma[a] == a]
    assert len(base) == q

    def trace(a, step, n):
        s = 0
        for _ in range(n):
            s ^= a
            a = power(a, step)
        return s

    c = next(a for a in range(2, Q)
             if power(a, (Q-1)//(q-1)) != 1 and trace(inv[a^1], q, m))
    z0 = next(z for z in base if trace(mul(z, inv[c^1]), 2, Q.bit_length()-1) == 1)
    delta = mul(z0, inv[c^1])
    assert all(mul(z,z)^z^delta for z in range(Q))
    # Elements of K=L[theta] have coordinates (x,y), theta^2=theta+delta.
    def kmul(a,b):
        x,y=a; u,v=b; yv=mul(y,v)
        return mul(x,u)^mul(yv,delta), mul(x,v)^mul(y,u)^yv

    def T(a):
        x,y=a
        return sigma[x],mul(c,sigma[y])

    def ell(a):
        return trace(a[0],q,m)

    def slope(a):
        x,y=a
        assert x or y
        return mul(y,inv[x]) if x else Q

    images = {slope(kmul((z,1),T((z,1)))) for z in range(Q)} | {0}
    assert slope(kmul((0,1),T((0,1)))) == slope(kmul((z0,1),T((z0,1))))
    assert 0 in images and Q in images
    missing = sorted(set(range(Q+1))-images)
    assert len(missing)>=2
    a=(1,missing[0]); b=(0,missing[0]^missing[1]); ap=(1,missing[1])
    assert ell((1,0)) == 1
    # Check every t in K: T bijective, preserves ell, has fixed field F_q;
    # t*T(t) nonzero and outside the two selected L-lines.
    if Q <= 512:
        pts = [(x,y) for x in range(Q) for y in range(Q)]
        assert len({T(p) for p in pts}) == Q*Q
        assert [p for p in pts if p==T(p)] == [(v,0) for v in base]
        for p in pts:
            assert ell(T(p))==ell(p)
            if p!=(0,0):
                assert slope(kmul(p,T(p))) not in missing[:2]
                # w^Q is conjugation (x+y,y); norm lies in L^*.
                norm=kmul(p,(p[0]^p[1],p[1]))
                assert norm[0] and norm[1]==0
                assert ell(kmul(b,norm))==0
                assert slope(kmul(a,norm))==missing[0]
                assert slope(kmul(ap,norm))==missing[1]
    print(f'q={q}, m={m}, c={c}, z0={z0}, delta={delta}, missing={len(missing)}, selected={missing[:2]}: PASS')


if __name__ == '__main__':
    check(4,3,0b1000011)      # x^6+x+1
    check(8,3,0b1000010001)   # x^9+x^4+1
    check(4,5,0b10000001001)  # x^10+x^3+1
