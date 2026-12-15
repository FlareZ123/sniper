"""Exact diagnostics for A28's multi-plane separator window.
Graph-level witness arguments are analytic, not verified by this finite test.
"""
from itertools import product, combinations
from math import comb

def count_profiles(t):
    r = 2*t
    q = 3*r
    # In a plane use mask values a,b,a xor b; keep first mask at y fixed.
    patterns = [(a,b,a^b) for a,b in product(range(2),repeat=2)]
    base = (0,0,0)
    hist = {}
    near_agree = near_disagree = 0
    for v in product(patterns, repeat=r):
        if all(z == base for z in v):
            continue
        j = sum(z != base for z in v)
        diff = sum(sum(z) for z in v)
        assert diff == 2*j
        if v[0][0] == 0:
            if j == 1: near_agree += 1
            if v[0] == base:
                hist[j] = hist.get(j,0)+1
                assert q-1-diff == q-1-2*j
        elif j == 1:
            near_disagree += 1
            assert q-diff == q-2
    assert near_agree == q-2
    assert near_disagree == 2
    for j in range(1,r):
        assert hist[j] == 3**j*comb(r-1,j)
    return 4**r

def numeric(t):
    r=2*t
    q=3*r
    b=q-1
    N=4**r
    checks=0
    for ell in range(0,3*t-2):
        s=2*b+ell
        k=b+ell
        j=(ell+4)//2
        assert s+1 < N//4-1
        assert 9*comb(r-1,2)>k+1
        assert b-4>ell+2
        assert 2<=j<=r-1
        assert ell < b-2*j < b-ell-2
        assert 3**j*comb(r-1,j)>k+1
        assert k<2*b and s>2*(ell+2)
        assert N//2-2>s
        assert ell<(s+1)/2
        checks+=1
    return checks

def shadow_test(n):
    sets=[frozenset(c) for m in range(2,n+1)
          for c in combinations(range(n),m)]
    pairs=0
    for x,y in combinations(sets,2):
        if len(x-y)<2 or len(y-x)<2:
            continue
        pairs+=1
        shadows=[x-{z} for z in x]+[y-{z} for z in y]
        for a,b in combinations(shadows,2):
            assert not (a<=b or b<=a)
    return pairs

def main():
    rows=sum(count_profiles(t) for t in (2,3))
    windows=sum(numeric(t) for t in range(2,101))
    pairs=sum(shadow_test(n) for n in range(2,9))
    print(f"PASS: {rows} affine rows, {windows} separator-window inequalities, {pairs} deletion-shadow profile pairs")
if __name__=="__main__":
    main()
