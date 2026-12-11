#!/usr/bin/env python3
"""Exact cyclotomic determinant norms for the sparse separator branches."""
from collections import Counter
from itertools import combinations
from math import gcd


def bareiss(a):
    a = [row[:] for row in a]
    n, sign, prev = len(a), 1, 1
    for k in range(n - 1):
        if a[k][k] == 0:
            j = next((j for j in range(k + 1, n) if a[j][k]), None)
            if j is None:
                return 0
            a[k], a[j] = a[j], a[k]
            sign = -sign
        pivot = a[k][k]
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                v = a[i][j] * pivot - a[i][k] * a[k][j]
                assert v % prev == 0
                a[i][j] = v // prev
            a[i][k] = 0
        prev = pivot
    return sign * a[-1][-1]


def norm(coeff, phi):
    n = len(phi) - 1
    columns = []
    for i in range(n):
        p = [0] * i + coeff[:]
        while len(p) > n:
            v = p.pop()
            j = len(p) - n
            for k in range(n):
                p[j + k] -= v * phi[k]
        p += [0] * (n - len(p))
        columns.append(p)
    return abs(bareiss(list(map(list, zip(*columns)))))


def count(m, a, b, phi):
    norms = {}
    for j, k in combinations(range(1, m), 2):
        c = [0] * m
        for e, s in [(a*j+b*k, 1), (a*k+b*j, -1), (b*k, -1), (b*j, 1), (a*k, 1), (a*j, -1)]:
            c[e % m] += s
        norms[j, k] = norm(c, phi)
    counts = Counter()
    for i, j, k in combinations(range(1, m), 3):
        if len({(a-b)*t % m for t in (0, i, j, k)}) != 4:
            continue
        g = gcd(norms[i, j], norms[i, k], norms[j, k], norms[j-i, k-i])
        assert g > 0
        counts[g] += 1
    return dict(sorted(counts.items()))


if __name__ == '__main__':
    phi40 = [0] * 17
    for i, c in [(0, 1), (4, -1), (8, 1), (12, -1), (16, 1)]:
        phi40[i] = c
    c40 = count(40, 7, 39, phi40)
    c7 = count(7, 39, 40, [1] * 7)
    print('m=40:', c40)
    print('m=7:', c7)
    assert c40 == {625: 1864, 15625: 8, 25625: 144, 2325625: 8, 8125625: 16, 9150625: 4, 244140625: 4}
    assert c7 == {343: 20}
    print('PASS: exact four-root determinant-norm census')


def residual(p, z):
    # F_p if z has second coordinate zero and p=1 mod40;
    # otherwise F_p[s]/(s^2-2) for the two primes with order 2.
    if p % 40 != 1:
        assert pow(2, (p-1)//2, p) == p-1
    def mul(x, y):
        return ((x[0]*y[0]+2*x[1]*y[1]) % p,
                (x[0]*y[1]+x[1]*y[0]) % p)
    Z = [(1, 0)]
    for _ in range(40):
        Z.append(mul(Z[-1], z))
    assert Z[40] == (1, 0) and len(set(Z[:40])) == 40
    def det(j, k):
        es = [(7*j+39*k, 1), (7*k+39*j, -1), (39*k, -1),
              (39*j, 1), (7*k, 1), (7*j, -1)]
        return tuple(sum(s*Z[e % 40][r] for e, s in es) % p for r in range(2))
    zeros = {(j,k) for j,k in combinations(range(1,40),2) if det(j,k)==(0,0)}
    return [(i,j,k) for i,j,k in combinations(range(1,40),3)
            if len({-32*t % 40 for t in (0,i,j,k)}) == 4
            and all(a in zeros for a in ((i,j),(i,k),(j,k)))]


if __name__ == '__main__':
    from math import isqrt
    for p,z,want in [(11,(1,4),[]), (41,(6,0),[(1,14,37),(3,4,17),(13,36,39),(23,26,27)]),
                     (61,(0,2),[]), (13001,(2332,0),[])]:
        assert all(p % d for d in range(2,isqrt(p)+1))
        got = residual(p,z)
        assert got == want, (p,got)
        print(p,got)
    print('PASS: all good-prime residual cases; only p=41 survives mod p')

if __name__ == '__main__':
    p, m, z = 41, 41**2, 6
    roots = [15,17,23,32]
    for i,j,k in residual(p,(z,0)):
        u,v = pow(z,7*i,p),pow(z,39*i,p)
        B = (v-1)*pow((u-v)%p,-1,p)%p
        C = (-1-B)%p
        alpha = pow(B,23,p)
        e = C*pow(pow(alpha,39,p),-1,p)%p
        assert e == 8
        assert sorted(alpha*pow(z,t,p)%p for t in (0,i,j,k)) == roots
    assert [t for t in range(1,p) if (1-pow(t,40,p))%p == 0
            and (1+pow(t,7,p)+8*pow(t,39,p))%p == 0] == roots
    rows=[]
    for t in roots:
        P=(1-pow(t,40,m))%m
        N=(1+pow(t,7,m)+8*pow(t,39,m))%m
        assert P%p == N%p == 0
        Pd=(-40*pow(t,39,p))%p
        Nd=(7*pow(t,6,p)+8*39*pow(t,38,p))%p
        c=Nd*pow(Pd,-1,p)%p
        rows.append([c*pow(t,39,p)%p,c*pow(t,40,p)%p,pow(t,39,p),(-N//p+c*(P//p))%p])
    assert rows == [[26,21,11,40],[7,37,29,26],[7,38,25,33],[9,1,9,40]]
    w=(15,36,30,1)
    assert [sum(w[i]*rows[i][j] for i in range(4))%p for j in range(4)] == [0,0,0,24]
    print('PASS: unique prime-field residue and first-order sparse lift obstruction')
