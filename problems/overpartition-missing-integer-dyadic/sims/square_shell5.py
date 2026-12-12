#!/usr/bin/env python3
"""Exact square-ray E_L via coprime odd products / CRT shells.
Run: python3 square_shell5.py --max-k 18 --literal-k 9
No floating point or probabilistic tests.
"""
from argparse import ArgumentParser
from math import gcd, isqrt


def euclid(k):
    X = 1 << k
    E = 0
    for z in range(1, X, 2):
        a, b = z, 2*X-z
        while a != b:
            if a < b:
                E += a % 2 == 0
                b -= ((b-1)//a)*a
            else:
                E += b % 2 == 0
                a -= ((a-1)//b)*b
    return E


def odd_lift(a, m):
    r = a % m
    return r if r % 2 else r+m


def factors(m, spf):
    """List full prime-power factors, pairwise coprime."""
    out = []
    while m > 1:
        p = spf[m]
        v = 1
        while m % p == 0:
            m //= p
            v *= p
        out.append(v)
    return out


def sieve(n):
    spf = list(range(n+1))
    for p in range(3, isqrt(n)+1, 2):
        if spf[p] == p:
            for i in range(p*p, n+1, 2*p):
                if spf[i] == i:
                    spf[i] = p
    return spf


def roots(m, Q, fs):
    """Odd representatives in [1,2m) of r(r-Q)=0 mod m."""
    # CRT idempotents: choose 0 or Q modulo each full prime power.
    a = [0]
    for v in fs:
        c = m//v
        basis = c*pow(c, -1, v)
        a += [(z+Q*basis) % m for z in a]
    return [odd_lift(z, m) for z in a]


def shell(k, spf, literal=False):
    E = 0
    parity = 1 if k >= 4 else None
    for t in range(1, k//2+1):
        H = 1 << (k+1-2*t)
        Q = 1 << (k+1-t)
        T = 1 << (t-1)
        for m in range(1, H, 2):
            fs = factors(m, spf)
            mult = 1 << len(fs)
            if 2*m < H:
                E += mult*T
                if k >= 4 and t == 1 and len(fs) == 1:
                    parity ^= 1
            else:
                q, q0 = divmod(Q, 2*m)
                rr = roots(m, Q, fs)
                R = sum(r < q0 for r in rr)
                low = sum(2*r < q0 for r in rr)
                assert R == 2*low
                E += mult*(q-T)+R
                if k >= 4 and m > 1:
                    parity ^= low % 2
                    if len(fs) == 1:
                        parity ^= (q-T) % 2
                if literal:
                    assert sorted(rr) == [r for r in range(1, 2*m, 2)
                                          if r*(Q-r) % m == 0]
            if literal:
                # Independently count residue classes of positive odd
                # solutions for every ordered coprime split of m.
                total = 0
                for x in range(1, m+1, 2):
                    if m % x or gcd(x, m//x) != 1:
                        continue
                    y = m//x
                    P = sum((Q-y*B) > 0 and (Q-y*B) % x == 0
                            and ((Q-y*B)//x) % 2 == 1
                            for B in range(1, (Q-1)//y+1, 2))
                    total += sum(j+T < P for j in range(T))
                predicted = mult*T if 2*m < H else mult*(q-T)+R
                assert total == predicted, (k,t,m,total,predicted)
    if k >= 4:
        assert ((E-1)//2) % 2 == parity, (k,E,parity)
    return E


def main():
    p = ArgumentParser()
    p.add_argument('--max-k', type=int, default=18)
    p.add_argument('--literal-k', type=int, default=9)
    a = p.parse_args()
    assert 1 <= a.max_k <= 24
    spf = sieve(1 << max(a.max_k-1, 0))
    for k in range(1, a.max_k+1):
        E = shell(k, spf, k <= a.literal_k)
        ref = euclid(k)
        assert E == ref, (k,E,ref)
        print(k, E, '-' if k == 1 else ((E-1)//2)%2)
    print('PASS: exact shell and Euclid counts; literal per-product checks through', min(a.max_k,a.literal_k))


if __name__ == '__main__':
    main()
