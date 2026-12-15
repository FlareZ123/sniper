#!/usr/bin/env python3
"""Exact diagnostics for the two-chart square-ray run theorem, not an asymptotic proof."""
from collections import Counter
from math import gcd, isqrt
import argparse

def v2(a):
    return (a & -a).bit_length() - 1

def literal_euclid(k):
    X = 1 << k
    length = 0
    layers = Counter()
    for z in range(1, X, 2):
        a, b = z, 2 * X - z
        while a != b:
            if a > b:
                a, b = b, a
            length += 1
            if a % 2 == 0:
                layers[v2(a) - 1] += 1
            b = (b - 1) % a + 1
        assert a == b == 1
    return length, layers

def ap_count(lo, hi, r, m):
    if hi < lo:
        return 0
    return (hi - r) // m - (lo - 1 - r) // m

def charts(k, j):
    if k <= 2*j + 1:
        return 0, 0
    M, H = 1 << (k-j), 1 << (j+1)
    R = isqrt(M // H)
    T = isqrt(M * H - 1)
    small = large = 0
    for a in range(1, R+1, 2):
        for c in range(H*a+1, 2*H*a, 2):
            if gcd(a, c) == 1:
                r = ((M-a) * pow(c, -1, 2*a)) % (2*a)
                small += ap_count(1, (M-a)//c, r, 2*a)
    for b in range(1, T//H+1, 2):
        for z in range(1, T-H*b+1, 2):
            if gcd(b, z) == 1:
                r = ((M-b) * pow(z, -1, 2*b)) % (2*b)
                lo = max(R, M//(z+2*H*b)) + 1
                hi = (M-1)//(z+H*b)
                large += ap_count(lo, hi, r, 2*b)
    return small, large

def orbit_count(k, j):
    if k <= 2*j + 1:
        return 0
    M, H = 1 << (k-j), 1 << (j+1)
    count = 0
    for u in range(1, isqrt((M-1)//H)+1, 2):
        for v in range(u+2, (M-1)//(H*u)+1, 2):
            if gcd(u, v) != 1:
                continue
            r = ((M-u)*pow(v, -1, 2*u)) % (2*u)
            hi = min(H*u-1, (M-H*u*v-1)//v)
            count += ap_count(1, hi, r, 2*u)
    return 2*count + H//2

def literal_F(M):
    odd = mixed = 0
    for a in range(2, M):
        for b in range(1, a):
            if gcd(a, b) != 1:
                continue
            for y in range(1, (M-1)//(a+b)+1):
                if (M-b*y) % a:
                    continue
                z = (M-b*y)//a
                if z <= y or gcd(z, y) != 1:
                    continue
                if a % 2 and b % 2 and z % 2 and y % 2:
                    odd += 1
                else:
                    mixed += 1
    return odd, mixed

def main():
    p = argparse.ArgumentParser()
    p.add_argument('--max-k', type=int, default=16)
    p.add_argument('--literal-F-k', type=int, default=8)
    args = p.parse_args()
    prev = prev_mixed = comparisons = 0
    for k in range(1, args.max_k+1):
        L, layers = literal_euclid(k)
        E = sum(layers.values())
        assert L == (1 << (k-1)) + 2*(E+prev), (k,L,E,prev)
        for j in range((k//2)+1):
            s, t = charts(k,j)
            assert s+t == layers[j], (k,j,s,t,layers[j])
            assert orbit_count(k,j) == layers[j], (k,j,'orbit')
            assert layers[j] % 2 == int(j == 0 and k >= 2)
            comparisons += 1
        if k <= args.literal_F_k:
            odd, mixed = literal_F(1 << (k+1))
            assert mixed == 2*E, (k,mixed,E)
            assert odd == prev_mixed, (k,odd,prev_mixed)
            assert L == (1 << (k-1)) + odd + mixed
            prev_mixed = mixed
        print(f'k={k} L={L} E={E} E_mod4={E%4} layers={dict(sorted(layers.items()))}', flush=True)
        prev = E
    print(f'PASS {comparisons} exact two-chart and orbit layer comparisons, {args.max_k} exact length identities, {min(args.max_k,args.literal_F_k)} literal F comparisons')

if __name__ == '__main__':
    main()
