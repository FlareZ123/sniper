#!/usr/bin/env python3
"""Exact replay of the regular-tournament support construction and count."""
from itertools import product
from math import comb

def tables(s):
    n = 2*s+1
    q = 2*n
    allmask = (1 << q)-1
    A = [sum(1 << b for b in range(q)
             if (1 <= (b-a)%n <= s if a < n else s < (b-a)%n <= 2*s))
         for a in range(q)]
    B = [allmask ^ A[a] ^ (1 << a) for a in range(q)]
    col = lambda M,b: sum(1 << a for a in range(q) if (M[a] >> b)&1)
    Ac = [col(A,b) for b in range(q)]
    Bc = [col(B,b) for b in range(q)]
    assert all(r.bit_count() == 2*s for r in A+Ac)
    assert all(r.bit_count() == 2*s+1 for r in B+Bc)
    assert all((A[a]&Ac[b]).bit_count()+((A[a]>>b)&1) == s
               for a in range(q) for b in range(q))
    G = [[A[a]&Bc[b] for b in range(q)] for a in range(q)]
    assert all(G[a][b].bit_count()==s and not (G[a][b]&((1<<a)|(1<<b)))
               for a in range(q) for b in range(q))
    assert all(not A[a]&B[a] for a in range(q))
    return G

def closed(s,m):
    return (2*s)**m+(2*s+1)**m+(-1)**m*(4*s+1)

def independent_set_count(s,m):
    q = 4*s+2
    return (q-1)**m+(-1)**m*(q-1)+sum(
        (-1)**j*s**j*(m*comb(m-j,j)//(m-j))*q**j*(q-1)**(m-2*j)
        for j in range(1,m//2+1))

def literal(s,m):
    G = tables(s)
    q = len(G)
    proper = losing = 0
    for w in product(range(q),repeat=m):
        if any(w[i] == w[(i+1)%m] for i in range(m)):
            continue
        proper += 1
        hits = [bool(G[w[i-1]][w[(i+1)%m]] & (1<<w[i])) for i in range(m)]
        assert not any(hits[i] and hits[(i+1)%m] for i in range(m))
        losing += not any(hits)
    assert proper == (q-1)**m+(-1)**m*(q-1)
    assert losing == closed(s,m)
    print('literal',s,m,proper,losing)

if __name__ == '__main__':
    for s in range(1,51):
        tables(s)
        for m in range(3,101):
            assert independent_set_count(s,m) == closed(s,m)
    for s,m in [(1,3),(1,4),(1,5),(1,6),(2,3),(2,4),(2,5),(3,4)]:
        literal(s,m)
    print('PASS 50 support systems, 4900 counts, 8 literal cycle games')
