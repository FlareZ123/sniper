#!/usr/bin/env python3
"""Exact independent checks for the all-even triangle identity and odd-ray norm chart."""
import argparse
from math import gcd, isqrt


def divisors(n):
    assert n > 0
    for a in range(1, isqrt(n) + 1):
        if n % a == 0:
            yield a
            if a * a != n:
                yield n // a


def ordered(N):
    return {(v, a, (N-v*v)//a) for v in range(1, isqrt(N-1)+1, 2)
            for a in divisors(N-v*v)}


def s_cf(m):
    # Independent A27 formula S_(2m+1) = half total odd-denominator run length.
    N = 2 << (2*m)
    x = isqrt(N)
    p, q, c, s = 0, 1, x, 0
    while True:
        p = c*q-p
        assert (N-p*p) % q == 0
        q = (N-p*p)//q
        c = (x+p)//q
        if q % 2:
            s += c
        if q == 1:
            break
    assert s % 2 == 0
    return s//2


def forward(t, A0, B0):
    c, w = (A0+B0)//4, (B0-A0)//2
    assert c % 2 == 0 and w % 2 == 1
    ts = t if (t+w) % 4 == 0 else -t
    A, B = (ts+w)//2, (ts-w)//2
    assert A % 2 == 0 and B % 2 == 1
    sig = 1 if B > 0 else -1
    return sig*c//2, abs(B), sig*A//2


def backward(u, a, b):
    sig = 1 if u > 0 else -1
    c, A, B = 2*abs(u), 2*sig*b, sig*a
    w = A-B
    assert 0 < w < 2*c
    return abs(A+B), 2*c-w, 2*c+w


def check_general(N):
    M = N//2
    T = ordered(N)
    L = {z for z in ordered(4*N) if z[1] < z[2]}
    # Both finite endpoint sets constructed independently of the forward map.
    H = {(u,a,(M-2*u*u)//a) for u in range(-isqrt(M//2),isqrt(M//2)+1)
         if M-2*u*u > 0 for a in divisors(M-2*u*u)
         if a%2 and a*a+4*u*u < N}
    E = {((v-a)//2,a,(M-2*((v-a)//2)**2)//a)
         for vv,a,_ in T for v in (-vv,vv)}
    for u,a,b in H | E:
        assert 2*u*u+a*b == M
        assert ((u,a,b) in H) == (a < 2*b)
        assert ((u,a,b) in E) == (a+4*u < 2*b)
    X = H ^ E
    assert {forward(*z) for z in L} == X
    assert {backward(*z) for z in X} == L
    C = sum(a < v for v,a,b in T)
    D = sum(a%2 and a*a<N for a in divisors(M))
    assert len(ordered(4*N)) == 4*len(T)-2*D-4*C
    assert len(H & E) == D + sum(u>0 for u,a,b in H) + C
    return len(L)


def chart_count(m, literal=False):
    R = 1 << m
    M, N = R*R, 2*R*R
    z = isqrt(N-1)
    # a odd, a+2u < sqrt(N), so x^2 < 2a < 2 sqrt(N).
    count = 0
    roots = set()
    for x in range(1, isqrt(2*z)+1, 2):
        for y in range(-(x//2), x//2+1):
            if gcd(x,y) != 1:
                continue
            a = x*x-2*y*y
            if a >= z:
                continue
            U = (z-a)//2
            r = (R*y*pow(x,-1,a)) % a if a>1 else 0
            n = (U-r)//a + (r>0)
            assert n >= 0
            count += n
            if literal:
                for u in range(r if r else a, U+1, a):
                    assert (M-2*u*u)%a == 0 and (a,u) not in roots
                    roots.add((a,u))
            # The small inverse x gives the un-reduced residue (R*y+a*j)/x.
            if y != 0:
                j = R*pow(2*y,-1,x)%x
                assert (R*y+a*j)%x == 0
                assert ((R*y+a*j)//x)%a == r
    if literal:
        expected = {(a,u) for u in range(1,z//2+1)
                    for a in divisors(M-2*u*u) if a%2 and a+2*u<=z}
        assert roots == expected
        assert count == len(expected)
    return count


def main():
    p=argparse.ArgumentParser()
    p.add_argument('--max-N', type=int, default=512)
    p.add_argument('--max-m', type=int, default=16)
    a=p.parse_args()
    pairs=sum(check_general(N) for N in range(2,a.max_N+1,2))
    print(f'PASS {a.max_N//2} even-N identities and {pairs} literal bijection pairs')
    vals=[]
    for m in range(1,a.max_m+1):
        C=chart_count(m,literal=m<=8)
        assert s_cf(m+1)==4*s_cf(m)-2-4*C
        vals.append(C%2)
    print(f'PASS {a.max_m} odd-ray norm-chart/continued-fraction exact comparisons; '
          f'{min(8,a.max_m)} full root-set checks')
    for m in range(1,len(vals)-6):
        assert sum(s_cf(j+1) for j in range(m,m+8))%8==4*(sum(vals[m-1:m+7])%2)
    print('PASS all complete eight-term parity-window comparisons')

if __name__=='__main__':
    main()
