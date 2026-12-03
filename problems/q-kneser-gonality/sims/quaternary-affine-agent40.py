#!/usr/bin/env python3
"""Integer-exponent diagnostic for the affine quaternary proof (not a proof substitute)."""
from collections import Counter


def check(k):
    m = 4**k - 1
    p = [4**i for i in range(k)]
    U = {d: [(p[(i+d)%k]-p[i])%m for i in range(k)] for d in range(1,k)}
    U[0] = [0]
    V = {d: [(2*p[(i+d)%k]-p[i])%m for i in range(k)] for d in range(k)}
    assert len(set(sum(U.values(), []))) == 1+k*(k-1)
    assert len(set(sum(V.values(), []))) == k*k
    def uv(ds,es):
        return Counter((u+v)%m for d in ds for e in es for u in U[d] for v in V[e])
    def vc(es):
        return Counter((u+2*v)%m for d in es for e in es for u in V[d] for v in V[e])
    n = 0
    C = uv(range(k),range(k))
    for d in range(2,k):
        for e in range(1,k):
            if e != d:
                assert C[(U[d][0]+V[e][0])%m] == 1
                n += 1
    C = uv(range(k),[0])
    for d in range(1,k):
        assert C[(U[d][0]+V[0][d])%m] == 1
        n += 1
    C = uv([0,1],range(k))
    for e in range(1,k):
        i = next(i for i in range(k) if i not in (0,1) and (i+e)%k not in (0,1))
        assert C[(U[1][0]+V[e][i])%m] == 1
        n += 1
    for d in range(2,k):
        C = uv([0,1,d],[0,d])
        i = next(i for i in range(k) if i not in (0,d,(-d)%k,d-1))
        assert C[(U[d][0]+V[d][i])%m] == 1
        n += 1
    N = m//3
    I = {d: [((p[(i+d)%k]-p[i])%m)//3 for i in range(k)] for d in range(1,k)}
    I[0] = [0]
    def ic(ds):
        return Counter((u+2*v)%N for d in ds for e in ds for u in I[d] for v in I[e])
    C = ic(range(k))
    for d in range(2,k-1):
        assert C[3*I[d][0]%N] == 1
        n += 1
    C = ic([0,1,k-1])
    for d in (1,k-1):
        assert C[3*I[d][0]%N] == 1
        n += 1
    C = vc(range(k))
    for e in range(1,k-1):
        if (k,e) == (5,2):
            continue
        i = 2 if e in (1,k-2) else 1
        assert C[(V[e][0]+2*V[e][i])%m] == 1
        n += 1
    residual = [0,k-1] + ([2] if k==5 else [])
    C = vc(residual)
    assert C[9] == 1
    return n+1


def field_check():
    P = 0x409  # X^10+X^3+1
    def mul(a,b):
        c = 0
        while b:
            if b&1: c ^= a
            b >>= 1
            a <<= 1
            if a&1024: a ^= P
        return c
    def power(a,n):
        r = 1
        while n:
            if n&1: r = mul(r,a)
            n >>= 1
            a = mul(a,a)
        return r
    def trace(a):
        s = 0
        for _ in range(5):
            s ^= a
            a = power(a,4)
        return s
    assert len({power(2,i) for i in range(1023)}) == 1023
    assert power(2,1023) == 1
    roots = [a for a in range(1,1024) if power(a,33) == 1]
    assert len(roots) == 33
    assert all(trace(mul(b,power(x,31))) != 0
               for b in roots for x in range(1,1024))
    return len(roots)*1023


if __name__ == '__main__':
    total = sum(check(k) for k in range(5,21))
    C = Counter((31*4**i+2*31*4**j)%1023 for i in range(5) for j in range(5))
    assert C == Counter({0:5, **{93*i:2 for i in range(1,11)}})
    print(f'PASS: {total} unique coefficient witnesses for k=5..20; exceptional norm orbit multiplicities exact.')
    print(f'PASS: {field_check()} exceptional determinant tests.')
