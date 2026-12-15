#!/usr/bin/env python3
"""Exact rank-defect/worst-case symmetric-form certificate for a code incidence clique."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from math import comb
from check_explicit_agent151 import rank
from check_ferrers_agent151 import states, add_rows

@lru_cache(None)
def gaussian(n,r):
    if r<0 or r>n:return 0
    if r==0 or r==n:return 1
    return gaussian(n-1,r-1)+(1<<r)*gaussian(n-1,r)

@lru_cache(None)
def subspaces(k):
    result=[]
    for r in range(k+1):
        masks=[]
        for piv in combinations(range(k),r):
            pset=set(piv);rows=[]
            for i in piv:
                free=[j for j in range(i) if j not in pset]
                rows.append([(1<<i)|sum((1<<j) for h,j in enumerate(free) if x>>h&1)
                             for x in range(1<<len(free))])
            for basis in product(*rows):
                span=[0]
                for x in basis:span += [v^x for v in span]
                masks.append(sum(1<<x for x in span))
        assert len(masks)==gaussian(k,r)==len(set(masks))
        result.append(tuple(masks))
    return tuple(result)

def rank_counts(k,cols):
    """counts[r][t] = number of t-subsets of column positions of rank r."""
    n=len(cols);mult=Counter(cols)
    assert all(0<=x<1<<k for x in cols)
    layers=[sum(1<<x for x,c in mult.items() if c>=j)
            for j in range(1,max(mult.values(),default=0)+1)]
    counts=[]
    for r,masks in enumerate(subspaces(k)):
        hist=Counter(sum((u&layer).bit_count() for layer in layers) for u in masks)
        v=[sum(c*comb(b,t) for b,c in hist.items() if b>=t) for t in range(n+1)]
        for s in range(r):
            g=gaussian(k-s,r-s)
            for t in range(n+1):v[t]-=g*counts[s][t]
        assert min(v)>=0
        counts.append(v)
    for t in range(n+1):assert sum(v[t] for v in counts)==comb(n,t)
    return counts

def code_columns():
    return [1 | (x<<1) | ((((x&1)*((x>>1)&1)+((x>>2)&1)*((x>>3)&1))&1)<<6)
            for x in range(3,32)]

def parity_check(k,cols):
    n=len(cols)
    basis={}
    for i in range(k):
        v=sum(((x>>i)&1)<<j for j,x in enumerate(cols))
        for p in sorted(basis,reverse=True):
            if v>>p&1:v^=basis[p]
        if v:
            p=v.bit_length()-1
            for q in list(basis):
                if basis[q]>>p&1:basis[q]^=v
            basis[p]=v
    assert len(basis)==k
    rows=[]
    for j in range(n):
        if j in basis:continue
        rows.append((1<<j)|sum(((v>>j)&1)<<p for p,v in basis.items()))
    assert len(rows)==n-k and rank(rows)==n-k
    assert all(not ((h&g).bit_count()&1) for h in rows for g in basis.values())
    assert all(any(h>>j&1 for h in rows) for j in range(n))
    return rows

def test_counts():
    for k,cols in ((0,[0,0]),(2,[1,2,3]),(3,[0,1,1,2,3,4,5,7]),(4,list(range(16)))):
        want=Counter((rank([x for j,x in enumerate(cols) if mask>>j&1]),mask.bit_count())
                     for mask in range(1<<len(cols)))
        got=rank_counts(k,cols)
        assert all(got[r][t]==want[r,t] for r in range(k+1) for t in range(len(cols)+1))
    print('Subspace rank counts vs exhaustive subsets: PASS')

def certificate(m=81,cols=None,k=7,center=4):
    if cols is None:cols=code_columns()
    n=len(cols);d=n-k;K=center+2
    H=parity_check(k,cols)
    print('parity-check row masks (hex):',','.join(hex(x) for x in H))
    cnt=rank_counts(k,cols)
    p={s:[int(j==s[0]-s[1]) for j in range(K)] for s in states(d)}
    p=add_rows(p,d,m,0,K)
    p={s:[v[j]+(v[j-1] if j else 0) for j in range(K)] for s,v in p.items()}
    N=m*(d+2)+n+1
    low=[0,0]
    for b0,v in enumerate(cnt):
        z=k-b0
        for t,c in enumerate(v):
            if not c:continue
            b=n-t-z;assert 0<=b<=d
            def coeff(poly,j):return poly[j] if 0<=j<K else 0
            forms=[poly for (B,r,T),poly in p.items() if B==b]
            for j,u in enumerate((center-1,center+1)):
                v0=min(coeff(poly,u-z)-coeff(poly,center-z) for poly in forms)
                low[j] += (c*v0) << (m*(d-b))
    err=1<<(N+1-m)
    print('graph order:',m*(d+2)+n,'reference denominator exponent:',N)
    print('floors of certified normalized gaps at scale 10^12:',[(10**12*(x-err))>>N for x in low])
    assert min(low)>err
    return N,low,err

if __name__=='__main__':
    test_counts()
    N,low,err=certificate()
    assert 10**12*(low[0]-err)>21890758*(1<<N)
    assert 10**12*(low[1]-err)>196893551*(1<<N)
    print('EXACT CODE VALLEY PASS')
