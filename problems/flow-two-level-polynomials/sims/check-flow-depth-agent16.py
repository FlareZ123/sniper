#!/usr/bin/env python3
"""Exact small-graph audit of the flow-codegree cutoff and two-shore band.
Uses a signed subset-zeta transform; no third-party dependencies.
"""
from itertools import combinations
from math import comb
from collections import Counter


def components(n, edges, mask):
    p = list(range(n))
    def root(x):
        while p[x] != x:
            x = p[x]
        return x
    c = n
    while mask:
        bit = mask & -mask
        u, v = edges[bit.bit_length()-1]
        a, b = root(u), root(v)
        if a != b:
            p[a] = b
            c -= 1
        mask ^= bit
    return c


def audit(n):
    edges = list(combinations(range(n),2))
    M = 1 << len(edges)
    cs = [components(n, edges, mask) for mask in range(M)]
    beta = [mask.bit_count()-n+cs[mask] for mask in range(M)]
    coeff = []
    for i in range(max(beta)+1):
        arr = [(-1)**mask.bit_count() if b == i else 0 for mask,b in enumerate(beta)]
        for bit in range(len(edges)):
            step = 1 << bit
            for start in range(0,M,2*step):
                for j in range(start+step,start+2*step):
                    arr[j] += arr[j-step]
        coeff.append(arr)
    cuts = []
    for a in range(1,1<<(n-1)):
        cuts.append(sum(1<<j for j,(u,v) in enumerate(edges) if ((a>>u)^(a>>v))&1))
    checked = Counter()
    for mask in range(1,M):
        if cs[mask]!=1:
            continue
        m=mask.bit_count()
        cut_sizes=Counter((mask&cut).bit_count() for cut in cuts)
        lam=min(cut_sizes)
        if lam<2:
            assert all(row[mask]==0 for row in coeff)
            checked['bridged']+=1
            continue
        d=beta[mask]
        actual=lambda r: (-1)**m*coeff[d-r][mask] if 0<=r<=d else 0
        for r in range(lam-1):
            assert actual(r)==(-1)**r*comb(m,r),(n,mask,r)
            checked['universal']+=1
        r=lam-1
        assert actual(r)!=(-1)**r*comb(m,r),(n,mask,r)
        checked['sharp']+=1
        if lam>=3:
            assert actual(r)==(-1)**r*(comb(m,r)-cut_sizes[lam]),(n,mask,r)
            checked['first_correction']+=1
        for r in range(max(0,(3*lam+1)//2-2)):
            value=comb(m,r)-sum(a*comb(m-b+1,r+1-b) for b,a in cut_sizes.items() if b<=r+1)
            assert actual(r)==(-1)**r*value,(n,mask,r,lam)
            checked['two_shore']+=1
    return checked


if __name__=='__main__':
    total=Counter()
    for n in range(2,7):
        c=audit(n)
        total.update(c)
        print(n,dict(c))
    print('TOTAL',dict(total))
