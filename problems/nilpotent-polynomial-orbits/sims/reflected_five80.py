#!/usr/bin/env python3
"""Exact replay of the reflected p=5 template theorem; standard library only."""
from math import lcm


def factor(n):
    n = abs(n)
    p = 2
    out = []
    while p*p <= n:
        e = 0
        while n % p == 0:
            n //= p
            e += 1
        if e:
            out.append((p, e))
        p = 3 if p == 2 else p+2
    if n > 1:
        out.append((n, 1))
    return out


def order5(p, a):
    assert p != 5 and p > 2 and a >= 1
    m = p**a
    o = (p-1)*p**(a-1)
    for q, _ in factor(o):
        while o % q == 0 and pow(5, o//q, m) == 1:
            o //= q
    assert pow(5, o, m) == 1
    assert all(pow(5, o//q, m) != 1 for q, _ in factor(o))
    return o


def template(k):
    assert k > 0 and k % 100 == 41
    B = 2*k+1
    Q = 1-2*B+(k-1)*B*(B-1)
    M = 25*B*(B-1)*(B+1)
    assert Q % 25 == 0 and Q % 8 == 3 and M % 16 == 8
    pos = [(p**a, order5(p,a)) for p,a in factor(k)+factor((k+1)//2)]
    neg = [(p**a, order5(p,a)) for p,a in factor(B)]
    if any(o % 2 != 1 for _,o in pos) or any(o % 4 != 2 for _,o in neg):
        return None
    L = lcm(*(o for _,o in pos), *(o//2 for _,o in neg))
    assert L % 2 == 1
    w = L if L >= 2 else 3*L
    assert (-pow(5,w,M)-Q) % M == 0
    assert pow(5,2*L,M//25) == 1
    return L, B, Q, M, pos, neg


def main():
    for k in range(41,14341,100):
        assert template(k) is None, k
    print('143 smaller positive residue-41 templates excluded')
    for k, expected in ((14341,9518175),(1490941,124245)):
        data = template(k)
        assert data is not None
        L,B,Q,M,pos,neg = data
        assert L == expected
        print('k,B,L,Q,M, positive and negative order tables:',k,B,L,Q,M,pos,neg)
    print('PASS: two exact infinite families; minimum feasible k = 14341')


if __name__ == '__main__':
    main()
