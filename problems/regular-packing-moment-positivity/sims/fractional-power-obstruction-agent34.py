#!/usr/bin/env python3
"""Exact certificates for failure of fractional Stieltjes powers, width 3.
No external dependencies. Parameters are horizontal subdivisions; v=(0,0).
"""
from math import comb


def moments(h, R):
    h1, h2, h3 = h
    c1, c2 = h2+1, h3+1
    C = c1+c2
    f = [[0]*(C+1) for _ in range(C+1)]
    f[c1][c2] = 1
    ans = [1]
    for r in range(1, R+1):
        S = r*C
        for _ in range(h1+1):
            for y in range(S+1):
                for x in range(S-y-1, -1, -1):
                    f[x][y] += f[x+1][y]
        for _ in range(h2+1):
            for s in range(S+1):
                for y in range(s-1, -1, -1):
                    f[s-y][y] += f[s-y-1][y+1]
        g = [[0]*(S+C+1) for _ in range(S+C+1)]
        total = 0
        for x in range(S+1):
            for y in range(S-x+1):
                total += f[x][y]
                g[x+c1][y+c2] = f[x][y]
        f = g
        ans.append(total)
    return ans


def direct(h, R):
    h1,h2,h3 = h
    c1,c2 = h2+1,h3+1
    f = {(c1,c2):1}
    ans = [1]
    for _ in range(R):
        g = {}
        for (x,y), w in f.items():
            for l in range(x+1):
                for k in range(y+1):
                    p = (c1+x-l+k,c2+y-k)
                    g[p] = g.get(p,0)+w*comb(l+h1,h1)*comb(k+h2,h2)
        f = g
        ans.append(sum(f.values()))
    return ans


def iroot(x, s):
    if not x:
        return 0
    a = 1 << ((x.bit_length()+s-1)//s)
    while True:
        b = ((s-1)*a+x//a**(s-1))//s
        if b >= a:
            assert a**s <= x < (a+1)**s
            return a
        a = b


def certify(h, s, n, k):
    A = moments(h,n+k)
    assert A[:7] == direct(h,6)
    a = [i+1 for i in h]
    d = sum(a)
    p = d**d
    q = a[0]**a[0]*a[1]**a[1]*a[2]**a[2]
    D = 1 << (k+64)
    U = 0
    for i in range(k+1):
        j = n+i
        num = D**s*A[j]*q**j
        den = p**j
        L = iroot(num//den,s)
        assert L**s*den <= num < (L+1)**s*den
        U += comb(k,i)*(L+1 if i%2 == 0 else -L)
    assert U < 0
    print(f'h={h}, power=1/{s}, n={n}, k={k}, Lambda={p}/{q}')
    print(f'upper bound: {U}/{D}')
    print(f'upper bound < -1/{10**6}: {U*10**6 < -D}')
    return U,D


if __name__ == '__main__':
    for case in [((4,0,0),3,0,150),((1,0,1),4,1,118),((1,0,1),20,0,16)]:
        U,D = certify(*case)
        assert U*10**6 < -D
