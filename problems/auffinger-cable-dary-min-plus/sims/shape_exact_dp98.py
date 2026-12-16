#!/usr/bin/env python3
"""Exact increasing-concave frontier DP for fixed n and rational p=a/b.
The numerator vector D has common denominator b^(n-1). Every full binary
shape is covered inductively by child leaf splits. Pruning is exact because
SUM and MIN are each increasing concave in each argument, and expectation
preserves that property with independent other children. On integer
nonnegative support <=n, increasing concave order is equivalent to the n
truncated first-moment comparisons E[min(X,k)], 1<=k<=n.
"""
from functools import lru_cache
from argparse import ArgumentParser
from math import gcd


def merge(l, r, a, b):
    n = len(l) + len(r) - 1
    c = [0] * n
    for i, x in enumerate(l):
        if not x:
            continue
        for j, y in enumerate(r):
            if not y:
                continue
            z = x*y
            c[i+j] += a*z
            c[min(i,j)] += (b-a)*z
    return tuple(c)


def truncated(v):
    # First differences of min(i,k) are indicators i>=k.
    tail = sum(v[1:])
    total = 0
    out = []
    for k in range(1, len(v)):
        total += tail
        out.append(total)
        tail -= v[k]
    return tuple(out)


def run(a,b,N,verbose=True):
    if not (0 <= a <= b and b > 0 and gcd(a,b)==1):
        raise ValueError('p=a/b must be reduced and in [0,1]')
    @lru_cache(None)
    def packed(n):
        if n == 1:
            return (0,1)
        k = 1 << (n.bit_length()-1)
        i = max(k//2,n-k)
        return merge(packed(i),packed(n-i),a,b)
    dp = {1:{(0,1):'1'}}
    for n in range(2,N+1):
        laws = {}
        for i in range(1,n//2+1):
            for l,sl in dp[i].items():
                for r,sr in dp[n-i].items():
                    c = merge(l,r,a,b)
                    laws.setdefault(c,f'({sl},{sr})')
        # Sort by all truncated moments in reverse lexicographic order,
        # which is a linear extension of dominance. Then no later law can
        # dominate an earlier one, except identical vectors (deduplicated).
        rows = [(truncated(c),c,s) for c,s in laws.items()]
        rows.sort(reverse=True)
        front = []
        for tv,c,s in rows:
            if any(all(u>=v for u,v in zip(tw,tv)) for tw,_,_ in front):
                continue
            front.append((tv,c,s))
        dp[n] = {c:s for _,c,s in front}
        tv,c,s = max(front,key=lambda x:x[0][-1])
        h = truncated(packed(n))
        if verbose or n&(n-1)==0 or tv[-1]>h[-1]:
            print('p',f'{a}/{b}','n',n,'candidates',len(laws),'front',len(front),'gap_num',tv[-1]-h[-1], 'den',b**(n-1), 'shape',s if tv[-1]>h[-1] else 'PACKED_OPTIMAL',flush=True)
        if n&(n-1)==0 and tv[-1]>h[-1]:
            print('POWER_OF_TWO_COUNTEREXAMPLE',flush=True)
            break
    return dp

if __name__ == '__main__':
    p=ArgumentParser();p.add_argument('a',type=int);p.add_argument('b',type=int);p.add_argument('n',type=int);p.add_argument('--quiet',action='store_true');q=p.parse_args();run(q.a,q.b,q.n,not q.quiet)
