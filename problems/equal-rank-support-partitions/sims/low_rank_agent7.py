#!/usr/bin/env python3
"""Exact all-order rank 2,3,4 support-balance certificate over R.
Every row type is a nonzero binary r-vector on r independent columns.
Only integer determinants, exact rational-form normalization, and bit sets.
"""
from itertools import combinations, permutations, product
from math import gcd
from collections import Counter


def det(a):
    n = len(a)
    return sum((-1)**sum(p[i] > p[j] for i in range(n) for j in range(i+1,n))
               * prod(a[i][p[i]] for i in range(n))
               for p in permutations(range(n)))


def prod(xs):
    out = 1
    for x in xs:
        out *= x
    return out


def certificate(r):
    vectors = list(product((0,1), repeat=r))[1:]
    N = len(vectors)
    ranks = [0]*(1<<N)
    valid = {}
    for k in range(1,r+1):
        for ids in combinations(range(N), k):
            rows = [vectors[i] for i in ids]
            mask = sum(1<<i for i in ids)
            if k < r:
                if any(det([[row[j] for j in cols] for row in rows])
                       for cols in combinations(range(r), k)):
                    ranks[mask] = k
                continue
            D = det(rows)
            if D == 0:
                continue
            ranks[mask] = r
            # adjugate: cofactor at (j,i) is entry (i,j).
            adj = [[(-1)**(i+j)*det([[rows[u][v] for v in range(r) if v != i]
                                     for u in range(r) if u != j])
                    for j in range(r)] for i in range(r)]
            for y in vectors:
                num = tuple(sum(adj[i][j]*y[j] for j in range(r)) for i in range(r))
                den = D
                if den < 0:
                    den, num = -den, tuple(-x for x in num)
                g = gcd(den, *num)
                key = (tuple(x//g for x in num), den//g)
                if key not in valid:
                    a,b = key
                    valid[key] = sum(1<<i for i,x in enumerate(vectors)
                                     if sum(u*v for u,v in zip(a,x)) in (0,b))
    # Rank of a set = maximum cardinality of an independent subset.
    for j in range(N):
        for m in range(1<<N):
            if m>>j & 1:
                ranks[m] = max(ranks[m], ranks[m^(1<<j)])
    # Number of nonzero linear forms that evaluate in {0,1} on the set.
    counts = [0]*(1<<N)
    for mask in valid.values():
        counts[mask] += 1
    for j in range(N):
        for m in range(1<<N):
            if not m>>j & 1:
                counts[m] += counts[m|(1<<j)]
    hard = Counter(); max_min = 0; full = 0
    for S,c in enumerate(counts):
        if ranks[S] != r:
            continue
        full += 1
        m = S.bit_count()
        max_min = max(max_min, min(m,c))
        if r <= 3:
            assert min(m,c) <= 2*((r+1)//2)
        elif min(m,c) >= 7:
            hard[m,c] += 1
            T = S
            while T and not (ranks[T] == ranks[S^T] == 3):
                T = (T-1)&S
            assert T, (S,m,c)
    print('rank',r,'nonzero forms',len(valid),'spanning row sets',full,
          'max min(m,c)',max_min,'hard',sorted(hard.items()))
    assert (len(valid),max_min) == {2:(5,2),3:(35,4),4:(579,7)}[r]
    if r == 4:
        assert hard == {(7,7):1720,(7,8):145,(8,7):90}


def main():
    for r in (2,3,4):
        certificate(r)
    # Lower bound F(4)>=3: four-cycle incidence block plus isolated 1.
    M = [[int(j==i or j==(i+1)%4) if i<4 and j<4 else int(i==j==4)
          for j in range(5)] for i in range(5)]
    assert det(M)==0
    assert det([row[:3]+[row[4]] for row in M[:3]+M[4:]]) != 0
    ones = [(i,j) for i in range(5) for j in range(5) if M[i][j]]
    best = 5; witnesses = 0
    def rank(A):
        for k in range(5,0,-1):
            if any(det([[A[i][j] for j in J] for i in I])
                   for I in combinations(range(5),k) for J in combinations(range(5),k)):
                return k
        return 0
    for mask in range(1<<len(ones)):
        Q=[[0]*5 for _ in range(5)]
        for l,(i,j) in enumerate(ones):
            Q[i][j]=(mask>>l)&1
        P=[[M[i][j]-Q[i][j] for j in range(5)] for i in range(5)]
        a,b=rank(Q),rank(P)
        if a==b:
            best=min(best,a)
            witnesses += 1
    assert best==3 and witnesses
    print('rank-four witness partitions',1<<len(ones),'balanced',witnesses,'minimum',best)
    print('PASS exact all-order low-rank certificate')


if __name__ == '__main__':
    main()
