#!/usr/bin/env python3
"""Deterministic exact diagnostics for projective-rank-spectra-agent44.md."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd
from random import Random


def points(p, c):
    return [(0,)*i + (1,) + tail for i in range(c)
            for tail in product(range(p), repeat=c-i-1)]


def annihilator(lam, p):
    c = len(lam)
    i = next(i for i, x in enumerate(lam) if x)
    return [tuple((int(k == j)-int(k == i)*lam[j]*pow(lam[i], -1, p)) % p
                  for k in range(c)) for j in range(c) if j != i]


def dot(a, b, p):
    return sum(x*y for x, y in zip(a,b)) % p


def rank(A, p):
    A = [list(row) for row in A]
    r = 0
    for j in range(len(A[0]) if A else 0):
        i = next((i for i in range(r,len(A)) if A[i][j] % p), None)
        if i is None:
            continue
        A[r], A[i] = A[i], A[r]
        v = pow(A[r][j] % p, -1, p)
        A[r] = [v*x % p for x in A[r]]
        for i in range(r+1,len(A)):
            k = A[i][j] % p
            A[i] = [(x-k*y) % p for x,y in zip(A[i],A[r])]
        r += 1
    return r


def scalar_matrix(lam, basis, p):
    row = [dot(lam,v,p) for v in basis]
    return [[0]+row] + [[-x]+[0]*len(row) for x in row]


def block_counts(desired, m):
    w = [(-d) % m for d in desired]
    return w, (-sum(w)) % m + m


def order(a, M):
    if M == 1:
        return 1
    assert gcd(a,M) == 1
    x, j = a % M, 1
    while x != 1:
        x = x*a % M
        j += 1
    return j


def gaussian(q,r,j):
    if j > r:
        return 0
    num = den = 1
    for i in range(j):
        num *= q**(r-i)-1
        den *= q**(j-i)-1
    assert num % den == 0
    return num//den


def D(q,j):
    v = 1
    for i in range(j):
        v *= q**j-q**i
    return v


def check_blocks():
    rng = Random(44)
    checked = 0
    for p,c in [(3,2),(3,3),(5,2),(5,3),(7,2)]:
        P = points(p,c)
        U = [tuple(int(i==j) for i in range(c)) for j in range(c)]
        A = [annihilator(l,p) for l in P]
        # Actual alternating matrix ranks, independent of desired residues.
        B = [[rank(scalar_matrix(l,v,p),p)//2 for v in A] for l in P]
        Z = [rank(scalar_matrix(l,U,p),p)//2 for l in P]
        for m in range(1,11):
            desired = [rng.randrange(m) for l in P]
            w,b = block_counts(desired,m)
            actual = [b*z+sum(x*y for x,y in zip(w,row)) for z,row in zip(Z,B)]
            assert all(x>0 for x in actual)
            assert [x%m for x in actual] == desired
            checked += len(P)
    return checked


def check_literal_words():
    p,c = 3,2
    U = [(1,0),(0,1)]
    # Full-rank W output and one point-drop block. Literal vector-pair counts.
    bases = [U,[(0,1)]]
    sizes = [1+len(B) for B in bases]
    d = sum(sizes)
    vecs = list(product(range(p), repeat=d))
    zero = (0,)*c
    dist = Counter()
    for v,w in product(vecs,repeat=2):
        z = [0]*c
        t = 0
        for B,s in zip(bases,sizes):
            for j,b in enumerate(B,1):
                k = v[t]*w[t+j]-w[t]*v[t+j]
                for i in range(c):
                    z[i] += k*b[i]
            t += s
        dist[tuple(x%p for x in z)] += 1
    K = [sum(rank(scalar_matrix(l,B,p),p)//2 for B in bases)
         for l in points(p,c)]
    conv = Counter({zero:1})
    for r in range(1,6):
        nxt = Counter()
        for (x,a),(y,b) in product(conv.items(),dist.items()):
            nxt[tuple((i+j)%p for i,j in zip(x,y))] += a*b
        conv = nxt
        actual = Fraction(conv[zero],p**(2*d*r))
        expected = (1+(p-1)*sum(Fraction(1,p**(2*k*r)) for k in K))/p**c
        assert actual == expected
    return len(vecs)**2,5


def check_profiles():
    checked = 0
    for p,M in [(3,2),(3,4),(3,5),(3,7),(3,8),(3,10),(3,13),(3,14),
                (3,16),(3,25),(5,3),(5,7),(5,11),(5,12),(7,9)]:
        q = p*p
        m = order(q,M)
        if M**(m-1) <= 200000:
            actual = {tuple((1+(p-1)*sum(b*(pow(q,j*r,M)-1)
                       for j,b in enumerate(bs,1))) % M for r in range(m))
                       for bs in product(range(M),repeat=m-1)}
            count = 1
            for j in range(1,m):
                count *= M//gcd(M,(p-1)*D(q,j))
            assert len(actual) == count
            checked += len(actual)
        for r in range(m+1):
            for j in range(1,m):
                v = 1
                for i in range(j):
                    v *= q**r-q**i
                assert v == D(q,j)*gaussian(q,r,j)
    return checked


def check_realizers():
    rng = Random(4401)
    tested = 0
    for p,M in [(3,4),(3,5),(3,7),(3,13),(3,14),(3,16),(5,3),(5,11),(7,9)]:
        m = order(p*p,M)
        period = order(p,M*(p-1))
        c = max(period,2*period if period==1 else period)
        N = (p**c-1)//(p-1)
        while N < (m-1)*(M-1):
            c += period
            N = (p**c-1)//(p-1)
        assert N % M == 0 and p**c % M == 1
        # No need to list the potentially huge projective point set:
        # assign classes in consecutive blocks of the specified census.
        for _ in range(12):
            bs = [rng.randrange(M) for j in range(1,m)]
            ns = [N-sum(bs)] + bs
            assert ns[0] >= 0
            # Use positive q=p^2 in the profile: desired half rank is -j.
            weights = [j%m for j in range(m)]
            B = sum(n*w for n,w in zip(ns,weights))
            b = (-B)%m+m
            half = [b+B-w for w in weights]
            assert all((k+j)%m==0 for j,k in enumerate(half))
            t0 = c + b*(c+1) + B*c
            t = rng.randrange(order(p,M))
            padding = (t-t0)%order(p,M)
            assert pow(p,t0+padding,M)==pow(p,t,M)
            for r in range(m+1):
                got = (1+(p-1)*sum(n*pow(p,-2*k*r,M) for n,k in zip(ns,half)))%M
                wanted = (1+(p-1)*sum(v*(pow(p,2*j*r,M)-1)
                                         for j,v in enumerate(bs,1)))%M
                assert got==wanted
                tested += 1
    return tested

if __name__ == '__main__':
    print('prescribed projective rank checks:',check_blocks())
    print('literal vector-pair and surface-word checks:',check_literal_words())
    print('distinct polynomial profiles exhaustively checked:',check_profiles())
    print('realizer and independent order padding checks:',check_realizers())
