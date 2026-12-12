#!/usr/bin/env python3
"""Exact small-order completion for A14's paired C2 x odd theorem.
Only integer arithmetic and the Python standard library. Run with Python 3.
"""
from itertools import combinations, product
from math import isqrt


def F(m):
    return 1 + (m+1)**2//4


def Q(c, N):
    l, s = divmod(c, N)
    return 1+(N-s)*(F(l)-1)+s*(F(l+1)-1)


def verify():
    lifts = []
    checks = 0
    # M=2 has no eligible terms; collision implies at least two terms.
    for M in range(6, 100, 4):
        for m in range(2, 2*isqrt(M)+3):
            if F(m) <= M//2+1 or F(m-1) >= M:
                continue
            for N in range(2, M, 4):
                if M % N:
                    continue
                q0 = M//N
                for a in range(min(m, N-2)+1):
                    if F(a) >= N or q0*F(a) >= F(m):
                        continue
                    checks += 1
                    z = Q(max(0, m-a-2), N)
                    B = max(F(a), N//2)
                    if z >= q0 or B*q0+(N-B)*z >= F(m):
                        continue
                    lifts.append((M,m,N,a))
    assert len(lifts) == 32
    assert all(N == 2 and a == 0 for M,m,N,a in lifts)
    assert min(m for M,m,N,a in lifts) >= 4
    print('lift scalar checks:', checks, 'survivors:', len(lifts), 'all order two')

    residual = []
    profiles = 0
    for M,m,N,a in lifts:
        q = M//2
        D = max(1,M-F(m)+1)
        for r in range(m//4+1):
            for j in range((m-4*r)//3+1):
                for s in range((m-4*r-3*j)//2+1):
                    b = m-4*r-3*j-2*s
                    v = j+2*s+b
                    if v*v+4*D > 2*m-3 or r+j+s+b > (q-1)//2:
                        continue
                    profiles += 1
                    if r:
                        t = r+j
                        k = m-2*t
                        # Direct t=1; BGGH odd xi=1 for even t.
                        L = t*(t+1)//2 + int(t == 1 or t % 2 == 0)
                        y = 2*L + F(k)-4
                        if y >= q or q+y >= F(m):
                            continue
                    residual.append((M,m,r,j,s,b))
    assert profiles == 139
    assert residual == [(26,9,0,3,0,0), (42,12,0,4,0,0)]
    print('orbit profiles:', profiles, 'residuals:', residual)

    # Both residual odd orders 13 and 21 are squarefree, so G is cyclic.
    # Its actual antipodal projected orbit for a=1,...,(q-1)/2 is
    # {a,a+q,q-a,2q-a} in Z/(2q); each orbit has weight exactly three.
    for M,m,r,j,s,b in residual:
        assert r == s == b == 0 and m == 3*j
        q = M//2
        mask = (1 << M)-1
        total = 0
        for dirs in combinations(range(1, (q+1)//2), j):
            orbits = [(x,x+q,q-x,M-x) for x in dirs]
            for omissions in product(range(4), repeat=j):
                S = [x for O,o in zip(orbits,omissions)
                     for i,x in enumerate(O) if i != o]
                assert len(S) == m and len(set(S)) == m
                A = 1  # bit zero, empty sum
                for x in S:
                    A |= ((A << x) | (A >> (M-x))) & mask
                total += 1
                assert A == mask, (M,S,A)
        assert total == {26:1280,42:53760}[M]
        print('order', M, 'complete support for all', total, 'sets')
    print('PASS: no paired split residual')


if __name__ == '__main__':
    verify()
