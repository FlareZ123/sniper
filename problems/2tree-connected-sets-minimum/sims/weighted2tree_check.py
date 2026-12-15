"""Independent exact enumeration of a coefficientwise theorem for 2-trees.
All increasing-label 2-tree constructions from edge 0--1; these cover every
unlabeled 2-tree up to relabeling, and all their distinguished edges.
"""
from itertools import combinations
from math import comb
import argparse


def connected_sets(adj):
    n = len(adj)
    for mask in range(1, 1 << n):
        seen = frontier = mask & -mask
        while frontier:
            bit = frontier & -frontier
            frontier ^= bit
            new = adj[bit.bit_length()-1] & mask & ~seen
            seen |= new
            frontier |= new
        if seen == mask:
            yield mask, mask.bit_count()


def increment(a, b):
    return [x+y for x, y in zip(a, b)]


def shift(a):
    return [0]+a[:-1]


def run(nmax):
    # p,c have coefficient exponents equal to the selected internal vertices.
    graphs = {(2, 1)}
    p = c = [1]+[0]*(nmax+1)
    all_graphs = all_roots = 0
    for n in range(2, nmax+1):
        if n > 2:
            nxt = set()
            for g in graphs:
                for a,b in combinations(range(n-1), 2):
                    if (g[a] >> b) & 1:
                        h = list(g)+[(1<<a)|(1<<b)]
                        h[a] |= 1<<(n-1)
                        h[b] |= 1<<(n-1)
                        nxt.add(tuple(h))
            graphs = nxt
            p,c = increment([1]+[0]*(nmax+1),shift(c)),increment(p,shift(c))
        target = [0]+[sum(comb(k-1,j)*(n-k-j+1) for j in range(min(k-1,n-k)+1)) for k in range(1,n+1)]
        path = tuple(sum(1<<j for j in range(n) if 0 < abs(i-j) <= 2) for i in range(n))
        check = [0]*(n+1)
        for _,k in connected_sets(path): check[k] += 1
        assert check == target
        roots=0; equal=0
        for g in graphs:
            sets = list(connected_sets(g)); cnt = [0]*(n+1)
            for _, k in sets: cnt[k]+=1
            assert all(x>=y for x,y in zip(cnt,target)),(n,g,cnt,target)
            equal += cnt==target
            for a,b in combinations(range(n),2):
                if not ((g[a]>>b)&1): continue
                roots+=1
                A=[0]*(nmax+2);B=A.copy();C=A.copy()
                for mask,k in sets:
                    left = (mask>>a)&1; right = (mask>>b)&1
                    if left and right: C[k-2]+=1
                    elif left: A[k-1]+=1
                    elif right: B[k-1]+=1
                assert all(x>=y for x,y in zip(C,c)),(n,g,a,b,'C')
                lower = increment(p,shift(c))
                assert all(x>=y for x,y in zip(increment(A,shift(C)),lower)),(n,g,a,b,'A')
                assert all(x>=y for x,y in zip(increment(B,shift(C)),lower)),(n,g,a,b,'B')
                assert all(x>=y for x,y in zip(increment(increment(A,B),shift(C)),increment(c,lower))),(n,g,a,b,'S')
        all_graphs+=len(graphs); all_roots+=roots
        print(f'n={n}: graphs={len(graphs)}, root edges={roots}, polynomial equalities={equal}',flush=True)
    print(f'PASS: {all_graphs} graph constructions, {all_roots} rooted signatures; every coefficient and explicit path formula')

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--max-n',type=int,default=8)
    run(parser.parse_args().max_n)
