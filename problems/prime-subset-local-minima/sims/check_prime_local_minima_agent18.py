#!/usr/bin/env python3
"""Exact counts and finite diagnostics for prime local-minimum asymptotics."""
from fractions import Fraction
from math import isqrt
import argparse


def primes_through(x):
    p = bytearray(b'\x01')*(x+1)
    p[:2] = b'\x00\x00'
    for i in range(2, isqrt(x)+1):
        if p[i]:
            p[i*i:x+1:i] = b'\x00'*((x-i*i)//i+1)
    return [i for i in range(3,x+1,2) if p[i]]


def coeff(weights):
    r = [1] + [0]*sum(weights)
    h = 0
    for a in weights:
        h += a
        for m in range(h,a-1,-1):
            r[m] += r[m-a]
    return r


def get(r,m):
    return r[m] if 0 <= m < len(r) else 0


def counts(weights,n):
    r = coeff(weights)
    hit = r[n]
    lm = hit
    q = U = 0
    for t in range(1, max(weights)//2+1):
        while q < len(weights) and weights[q] <= 2*t:
            a = weights[q]
            # r = (1+z^a) r_new; forward subtraction is exact division.
            for m in range(a,len(r)):
                r[m] -= r[m-a]
            del r[-a:]
            U += a
            q += 1
        lm += get(r,n+t) + get(r,n-t-U)
    return lm,hit


def brute(weights,n):
    lm = hit = 0
    for mask in range(1 << len(weights)):
        s = sum(a for i,a in enumerate(weights) if mask >> i & 1)
        energy = abs(s-n)
        hit += energy == 0
        lm += all(abs(s+(-a if mask >> i & 1 else a)-n)>energy
                  for i,a in enumerate(weights))
    return lm,hit


def constants(ps):
    gamma = sum(Fraction(p, 2**j) for j,p in enumerate(ps,1))
    C = Fraction(0)
    q = U = V4 = 0
    for t in range(1,ps[-1]//2+1):
        while q < len(ps) and ps[q] <= 2*t:
            U += ps[q]
            V4 += ps[q]**2
            q += 1
        C += Fraction((2*t+U)**2 - V4, 4*2**q)
    return gamma,C


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--ks', nargs='*', type=int, default=[10,16,30,50,100,167,200])
    args = ap.parse_args()
    ps = primes_through(10000)
    assert max(args.ks,default=0)<=len(ps)
    verified = 0
    for k in range(1,9):
        b = ps[:k]
        for n in range(sum(b)+1):
            assert counts(b,n) == brute(b,n),(b,n)
            verified += 1
    for b in [ps[:16], [1,2,7,9,16], [2,3,5,7,11,13]]:
        n=sum(b)//2
        assert counts(b,n) == brute(b,n)
        verified += 1
    print('exhaustive comparison cases:',verified)
    gamma,C = constants(ps[:300])
    print('truncated Gamma:',float(gamma),'truncated C:',float(C))
    print('k X lm/deg sigma^2*(Gamma-lm/deg)')
    for k in args.ks:
        b = ps[:k]
        lm,hit = counts(b,sum(b)//2)
        if not hit:
            print(k,b[-1],'unattainable central target')
            continue
        ratio = Fraction(lm,hit)
        sig2 = Fraction(sum(p*p for p in b),4)
        print(k,b[-1],float(ratio),float(sig2*(gamma-ratio)))


if __name__ == '__main__':
    main()
