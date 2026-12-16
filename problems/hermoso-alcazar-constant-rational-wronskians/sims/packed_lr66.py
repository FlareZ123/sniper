#!/usr/bin/env python3
"""Finite diagnostics for the analytic row-major LR construction (not a proof)."""
from collections import Counter
from itertools import product

def check(n, M, p, w):
    q, rem = divmod(w, M)
    cells = {divmod(z, M) for z in range(p, p+w)}
    height = Counter(c for r,c in cells)
    assert all(height[c] in (q,q+1) for c in range(M))
    assert sum(height[c] == q+1 for c in range(M)) == rem
    top = {c:min(r for r,cc in cells if cc==c) for c in height}
    T = {(r,c):r-top[c]+1 for r,c in cells}
    assert all((r,c+1) not in cells or T[r,c]<=T[r,c+1] for r,c in cells)
    assert all((r+1,c) not in cells or T[r,c]<T[r+1,c] for r,c in cells)
    prefix=Counter()
    for r,c in sorted(cells,key=lambda x:(x[0],-x[1])):
        k=T[r,c]
        if k>1:
            assert (r-1,c) in T and T[r-1,c]==k-1
        prefix[k]+=1
        assert all(prefix[j]>=prefix[j+1] for j in range(1,n))
    assert [prefix[j] for j in range(1,n+1)] == [M]*q+([rem] if rem else [])+[0]*(n-q-(rem>0))

if __name__ == '__main__':
    count=0
    for n,M in product(range(1,8),range(1,10)):
        for p in range(n*M+1):
            for w in range(n*M-p+1):
                check(n,M,p,w)
                count+=1
    print(f'{count} row-major interval LR tableaux: PASS')
