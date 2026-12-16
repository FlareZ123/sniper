#!/usr/bin/env python3
"""Exact chain profile DP; finite check of the closed label-pool envelopes.
The upper bounds are proved analytically in chain-library-envelope-agent25.md;
this script is not a replacement for the arbitrary-size proof.
"""
from itertools import product
import argparse
C = (3, 3, 3)
H = (12, 24, 18)
P = (9, 18, 13)
M = (7, 13, 11)


def profile(matrix):
    """Rows contain (alpha, v, ideal regularity) triples; exact V,D,W."""
    m, s = len(matrix), len(matrix[0])
    assert s >= 1 and m >= 2*s+2 and all(len(row) == s for row in matrix)
    f, g = [0]*m, [0]*m
    for j in range(s):
        fp, gp = float('inf'), -1
        F, G = [], []
        for i in range(m):
            a, v, r = matrix[i][j]
            F.append(min(f[i]+v, fp+a-1))
            fp = min(fp, f[i]+a)
            gp = max(gp, g[i])
            G.append(gp+r-1)
        f, g = F, G
    V = m-1+min(f)
    D = m-1+max(g)
    W = m-2+sum(min(a for a, v, r in row) for row in matrix)
    return V, D, W


def envelope(D, odd=False):
    """Largest eventual (and exact-all-power) gap in stated label pool."""
    assert D >= 1
    block, gain = (14, 5) if odd else (19, 6)
    h, r = divmod(D-1, block)
    ans = (D-1)//4 if h == 0 else gain*h+max(0, (r-1)//4)
    if odd and (D == 23 or D in [14*j+13 for j in range(1, 6)]):
        ans += 1
    if not odd and D == 36:
        ans += 1
    return ans


def counts(costs, budget, i=0, prefix=()):
    if i == len(costs):
        yield prefix
    else:
        for n in range(budget//costs[i]+1):
            yield from counts(costs, budget-n*costs[i], i+1, prefix+(n,))


def check_budget(limit, odd=False):
    lib = [C,P,M,H] if odd else [C,H]
    costs = [r+1 for a,v,r in lib]
    best = [0]*(limit+1)
    exact = [0]*(limit+1)
    for N in counts(costs, limit-1):
        s = sum(N)
        if s == 0: continue
        d0 = 1+sum(n*c for n,c in zip(N,costs))
        g = sum(n*min(v,2*a-1) for n,(a,v,r) in zip(N,lib))
        rsum = sum(n*(r-1) for n,(a,v,r) in zip(N,lib))
        amin = min(a for n,(a,v,r) in zip(N,lib) if n)
        for D in range(d0,limit+1):
            m = D+1-rsum
            assert m >= 2*s+2
            V, W = m-1+g, m-2+m*amin
            gap = min(V,W+1)-D
            best[D] = max(best[D],gap)
            if V <= W+1:
                exact[D] = max(exact[D],V-D)
    for D in range(1,limit+1):
        # disjoint sums and square padding
        for arr in (best, exact):
            arr[D] = max(arr[D],arr[D-1])
            for k in range(1,D//2+1):
                arr[D] = max(arr[D],arr[k]+arr[D-k])
        assert best[D] == exact[D] == envelope(D,odd), (D, best[D],exact[D],envelope(D,odd))
    print(('odd characteristic' if odd else 'all fields'), 'uniform counts + arbitrary padding + disjoint sums:', limit, 'budgets agree')


def check_small_matrices():
    # All 2^12 all-field 2-rank matrices; all 3^12 odd C/P/M matrices.
    # The fourth odd type H is included in the analytic theorem and budget census.
    for lib,odd in [([C,H],False),([C,P,M],True)]:
        for s in (1,2):
            m=2*s+2; total=0
            for I in product(range(len(lib)), repeat=m*s):
                matrix=[[lib[I[i*s+j]] for j in range(s)] for i in range(m)]
                V,D,W=profile(matrix)
                assert min(V,W+1)-D <= envelope(D,odd)
                total+=1
            print('odd' if odd else 'all', 's=',s,'matrices=',total)

if __name__ == '__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--limit',type=int,default=300);ap.add_argument('--matrix',action='store_true');args=ap.parse_args()
    check_budget(args.limit);check_budget(args.limit,True)
    if args.matrix:check_small_matrices()
