#!/usr/bin/env python3
"""Exact small regression for parity-mask moment and factorized-XOR curvature."""
from fractions import Fraction as F
from math import factorial, prod
from random import Random


def fall(r, t):
    assert r >= t >= 0
    return prod(range(r-t+1, r+1))


def conv(a, b, n):
    out = [F(0)] * (n+1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b[:n-i+1]):
                if y:
                    out[i+j] += x*y
    return out


def parity_dp(weights, n):
    q = len(weights)
    a = [0]*(1<<q)
    a[0] = 1
    rows = [a]
    for _ in range(n):
        a = [sum(w*a[s^(1<<j)] for j,w in enumerate(weights)) for s in range(1<<q)]
        rows.append(a)
    return rows


def xor_dp(weights, labels, dim, n):
    a = [0]*(1<<dim)
    a[0] = 1
    rows = [a]
    for _ in range(n):
        a = [sum(w*a[s^b] for w,b in zip(weights,labels)) for s in range(1<<dim)]
        rows.append(a)
    return rows


def check(weights, labels, dim, n):
    q = len(weights)
    pa = parity_dp(weights,n)
    xd = xor_dp(weights,labels,dim,n)
    moment_checks = xor_checks = curvature_checks = ratio_checks = 0
    for e in range(1<<q):
        t = e.bit_count()
        if t > n:
            continue
        # Moment of Z = sum_i w_i X_i, with X_i uniform[-1,1]
        # for marked coordinates, Rademacher for unmarked ones.
        cap = n-t
        series = [F(1)] + [F(0)]*cap
        for i,w in enumerate(weights):
            c = [F(0)]*(cap+1)
            for j in range(0,cap+1,2):
                c[j] = F(w**j, factorial(j)*(j+1 if (e>>i)&1 else 1))
            series = conv(series,c,cap)
        pe = prod(w for i,w in enumerate(weights) if (e>>i)&1)
        for r in range(t,n+1,2):
            moment = factorial(r-t)*series[r-t]
            assert pa[r][e] == fall(r,t)*pe*moment
            moment_checks += 1
        for k in range(0,cap-1,2):
            mk = factorial(k)*series[k]
            mk2 = factorial(k+2)*series[k+2]
            scale = sum(weights)**2
            assert 64*max(q,k+1)*mk2 >= (k+1)*scale*mk
            if k:
                assert k*mk2 >= (k-2*q)*scale*mk
            ratio_checks += 1
        for r in range(t+1,n+1,2):
            assert pa[r][e] == 0
    sx = [0]*(1<<q)
    for mask in range(1,1<<q):
        b = mask & -mask
        sx[mask] = sx[mask^b] ^ labels[b.bit_length()-1]
    for r in range(n+1):
        totals = [0]*(1<<dim)
        for e,v in enumerate(pa[r]):
            totals[sx[e]] += v
        assert totals == xd[r]
        xor_checks += 1<<dim
    for r in range(q+4,n-3):
        lo,mid,hi = fall(r-4,q),fall(r,q),fall(r+4,q)
        for x in range(1<<dim):
            a,b,c = xd[r-4][x],xd[r][x],xd[r+4][x]
            assert b*b*lo*hi <= a*c*mid*mid
            curvature_checks += 1
    return (moment_checks,xor_checks,curvature_checks,ratio_checks), xd


def main():
    rng = Random(561219)
    counts = [0,0,0,0]
    for _ in range(100):
        dim = rng.randrange(1,5)
        q = rng.randrange(1,min(6,1<<dim)+1)
        labels = rng.sample(range(1<<dim),q)
        weights = [rng.randrange(1,9) for _ in labels]
        c,_ = check(weights,labels,dim,22)
        counts = [a+b for a,b in zip(counts,c)]
    pair_checks = 0
    for _ in range(30):
        labels1 = rng.sample(range(4),rng.randrange(1,5))
        labels2 = rng.sample(range(4),rng.randrange(1,5))
        w1 = [rng.randrange(1,7) for _ in labels1]
        w2 = [rng.randrange(1,7) for _ in labels2]
        a = xor_dp(w1,labels1,2,20)
        b = xor_dp(w2,labels2,2,20)
        joint = xor_dp([x*y for x in w1 for y in w2],
                       [x^(y<<2) for x in labels1 for y in labels2],4,20)
        for r in range(21):
            for x in range(4):
                for y in range(4):
                    assert joint[r][x^(y<<2)] == a[r][x]*b[r][y]
                    pair_checks += 1
        for r in range(max(len(w1),len(w2))+4,17):
            lo = fall(r-4,len(w1))*fall(r-4,len(w2))
            mid = fall(r,len(w1))*fall(r,len(w2))
            hi = fall(r+4,len(w1))*fall(r+4,len(w2))
            for j in range(16):
                assert joint[r][j]**2*lo*hi <= joint[r-4][j]*joint[r+4][j]*mid**2
                pair_checks += 1
    overlap_checks = 0
    for _ in range(40):
        dim = 3
        d = 1<<dim
        ls = [rng.sample(range(d),rng.randrange(1,6)) for _ in range(3)]
        ws = [[rng.randrange(1,6) for _ in labels] for labels in ls]
        factors = [xor_dp(w,l,dim,18) for w,l in zip(ws,ls)]
        # Independent overlapping convolution factors, in the same vector space.
        jointw = [1] + [0]*(d-1)
        for w,l in zip(ws,ls):
            jointw = [sum(wi*jointw[x^li] for wi,li in zip(w,l)) for x in range(d)]
        joint = xor_dp(jointw,list(range(d)),dim,18)
        for r in range(19):
            v = [1]+[0]*(d-1)
            for f in factors:
                v = [sum(f[r][y]*v[x^y] for y in range(d)) for x in range(d)]
            assert v == joint[r]
            overlap_checks += d
    print('PASS moment/xor/curvature/ratios',*counts,'product',pair_checks,'overlap',overlap_checks)


if __name__ == '__main__':
    main()
