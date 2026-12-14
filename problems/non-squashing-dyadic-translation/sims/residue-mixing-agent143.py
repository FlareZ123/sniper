#!/usr/bin/env python3
"""Exact bounded checks of the reset/affine argument, not a zero scan."""
from collections import Counter, deque
from itertools import product


def system(K):
    m = 1 << K
    L = 2*K-1
    rows = [[1]]
    for n in range(1,L+2):
        rows.append([1]+[sum(rows[-1][i]*rows[i][j]
                            for i in range(j,n)) % m for j in range(n)])
    u = tuple(((-1)**j * sum(i*(-1)**(i-1)*row[i]
                             for i in range(1,len(row)))) % m
              for j,row in enumerate(rows[1:]))
    w = tuple(((-1)**j * sum(row[1::2])) % (m//2)
              for j,row in enumerate(rows[1:]))
    trans = [[(-1)**(j+1-i)*row[i] for i in range(j+2)]
             for j,row in enumerate(rows[1:])]

    def step(v, bit, mod=m, increment=2):
        ext = v+((v[-2]+increment) % mod,)
        if bit == 0:
            return ext[1:]
        return tuple(sum(a*b for a,b in zip(row,ext)) % mod for row in trans)

    def apply(v, word, mod=m, increment=2):
        for bit in word:
            v = step(v,bit,mod,increment)
        return v

    def S(y):
        return tuple((a+2*y*b)%m for a,b in zip(u,w))

    return u,w,step,apply,S


def check(K):
    m = 1 << K
    M = m//2
    R = 2*K-2
    u,w,step,apply,S = system(K)
    rho = (0,)*R+(1,)
    sigma = (0,)*(R+1)+(1,)
    rho2 = (0,)*(R+2)+(1,)
    d = ((u[R+1]-u[R]-1)//2)%M
    lam = (w[R+1]-w[R])%M
    assert d%2==1 and lam%4==1
    assert all(v%4==(1 if j%2==0 else 2) for j,v in enumerate(w))
    T = lambda y: (d+lam*y)%M
    x=0
    orbit=set()
    while x not in orbit:
        orbit.add(x)
        x=T(x)
    assert x==0 and len(orbit)==M
    for y in range(M):
        assert apply(S(y),rho)==S(T(y))
        assert apply(S(y),sigma)==S(-T(y))
        assert apply(S(y),rho2)==S(T(y))

    # The entire reachable finite automaton at these SMALL precisions.
    seen={u}
    todo=deque([u])
    while todo:
        b=todo.popleft()
        assert (b[R+1]-b[R]-1)%2==0
        y=((b[R+1]-b[R]-1)//2)%M
        assert apply(b,rho)==S(y)
        assert apply(b,sigma)==S(-y)
        assert apply(b,rho2)==S(y)
        for bit in (0,1):
            c=step(b,bit)
            if c not in seen:
                seen.add(c)
                todo.append(c)
    assert all(S(y) in seen for y in range(M))

    # Every short suffix: the coefficient of a uniform S-parameter has
    # the exact required valuation; enumerate its residue fibers.
    suffixes=0
    for length in range(9):
        for bits in product((0,1), repeat=length):
            q=1
            for bit in bits: q=2*q+bit
            t=(q&-q).bit_length()-1
            a=apply(u,bits)[0]
            c=apply(w,bits,M,0)[0]
            assert c%2==1 if t%2==0 else c%4==2
            cnt=Counter((a+2*y*c)%m for y in range(M))
            if t%2==0:
                expected={v:1 for v in range(1,m,2)}
            else:
                expected={v:2 for v in range((t-1)%4,m,4)}
            assert cnt==expected, (K,bits,c,cnt)
            suffixes+=1

    # Independent short literal recurrence, solely to check the state
    # indexing, not to search for zeros or infer an asymptotic.
    a=[0,1]
    for n in range(2,512): a.append((a[-1]-a[n//2])%m)
    for n in range(1,len(a)):
        bits=tuple(map(int,bin(n)[3:]))
        assert apply(u,bits)[0]==a[n]
    print(f'K={K}: states={len(seen)}, reset checks={3*len(seen)}, '
          f'full affine cycle={M}, suffix histograms={suffixes}, '
          f'literal indexing=511, d={d}, lambda={lam} PASS')


if __name__=='__main__':
    for K in range(3,8): check(K)
