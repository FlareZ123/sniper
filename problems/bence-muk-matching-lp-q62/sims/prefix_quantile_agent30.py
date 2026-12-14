#!/usr/bin/env python3
"""Exact A30 prefix-quantile and fixed-link envelope certificates. Python stdlib only."""
from math import comb

# Literal profile from A90, finite-counterexample-r56-agent90.md.
U56 = [1,1,2,2,3,3,4,4,5,5,5,6,6,7,7,7,8,8,9,9,9,10,10,11,11,11,12,12,12,13,13,13,14,14,15,15,15,16,16,16,17,17,17,18,18,19,19,19,20,20,20,21,21,21,22,22,22,23,23,23,24,24,25,25,25,26,26,26,27,27,27,28,28,28,29,29,29,30,30,30,31,31,31,32,32,32,33,33,33,34,34,34,35,35,35,36,36,36,37,37,37,38,38,38,39,39,39,40,40,40,41,41,41,42,42,42,43,43,43,44,44,44,45,45,45,45,46,46,46,47,47,47,48,48,48,49,49,49,50,50,50,50,51,51,51,52,52,52,52,53,53,53,54,54,54,54,55,55,55,56,56,56,56,57,57,57,57,57,57,57]
assert len(U56) == 170 and all(3*u > t for t,u in enumerate(U56))

def count(r, pred):
    n = 3*r+1
    a = [int(pred(0,0))] + [0]*r
    for t in range(1,n+1):
        a = [(v+(a[k-1] if k else 0)) if pred(t,k) else 0
             for k,v in enumerate(a)]
    return a[r]

def data(r):
    n = 3*r+1
    V = comb(n,r)
    A = V-count(r,lambda t,k: 3*k <= t)
    U = V-comb(n-2,r)
    assert count(r,lambda t,k: True)==V
    return n,V,A,U

def exclude(r,K):
    """True proves all high sets of this prefix form have cardinality < K."""
    n,V,A,U = data(r)
    v = [t//3+1 for t in range(n+1)]
    history = []
    while True:
        B = V-count(r,lambda t,k:k < v[t])
        history.append(B)
        if B < K:
            return True,history,v
        w = []
        for s in range(n+1):
            a = v[s]
            # Count B_v intersect {2a+p(s)>s} by difference of two DPs.
            while True:
                L = count(r,lambda t,k:t!=s or 2*a+k>t)
                BL = count(r,lambda t,k:k<v[t] and (t!=s or 2*a+k>t))
                if L-BL >= K:
                    break
                a += 1
                assert a <= n+1
            w.append(a)
        if w == v:
            return False,history,v
        assert all(x<=y for x,y in zip(v,w))
        v = w

def fixed_link_envelope(r):
    n,V,A,U = data(r)
    M = 169-n
    assert 0<=M and M%3==0
    lo = [min(s+j-2*U56[s+j]-j//3+1 for j in range(M+1)) for s in range(n+1)]
    hi = [min(U56[s+j]-j//3 for j in range(M+1)) for s in range(n+1)]
    H = count(r,lambda t,k:k>=lo[t])-count(r,lambda t,k:lo[t]<=k<hi[t])
    return A,H,A+H-3*U

def main():
    for r in range(2,17):
        n,V,A,U = data(r)
        K = 3*U-A+1
        passed,history,_=exclude(r,K)
        assert passed
        print("all-prefix exclusion",r,"K",K,"rounds",history)
    passed,history,v=exclude(9,4498088)
    assert passed and history == [6216210,5476185,5241563,4998401,4903439,4749615,4541561,3830009]
    assert data(9)[2]+4498087-3*data(9)[3] == -632753
    print("rank 9 stronger bound",history,v)
    for r in range(2,41):
        A,H,gap=fixed_link_envelope(r)
        assert gap<0
        print("all-D A90 projection exclusion",r,A,H,gap)
    assert fixed_link_envelope(9)==(6216210,3398871,-1731969)
    print("PASS")
if __name__=="__main__":
    main()
