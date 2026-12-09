"""Exhaustive corroboration of exact counterexamples for small n.
The mathematical manuscript proves the construction for arbitrary k.
Run python3 check_counterexamples.py.
"""
from itertools import combinations
from math import comb

def members(n, k, s=None):
    if s is not None:
        mask = (1 << (2*s-1))-1
        return {x for x in range(1<<n) if x.bit_count() >= k+1 or
                (x.bit_count()==k and (x&mask).bit_count()<=s-1)}
    return {x for x in range(1<<n) if x.bit_count()>=k+1 or
            (x.bit_count()==k and (x&3).bit_count()<=1) or
            (x.bit_count()==k-1 and not (x&3))}

def max_degree(n, F):
    full=(1<<n)-1
    best=0
    for a in F:
        b=full^a
        j=b
        degree=0
        while True:
            degree += (j in F)
            if j==0:
                break
            j=(j-1)&b
        best=max(best,degree)
    return best

for k in range(2,8):
    for n,s in ((2*k,None),(2*k+1,2)):
        F=members(n,k,s)
        U=sum(comb(n,j) for j in range(k+(n%2),n+1))
        if n%2: U+=comb(2*k,k)
        excess=comb(2*k-2,k-1)//k
        assert len(F)==U+excess
        assert max_degree(n,F)==(4 if s is None else 3)
        print(n,len(F),U,excess,max_degree(n,F))
    prev=None
    for s in range(1,k+1):
        F=members(2*k+1,k,s)
        assert max_degree(2*k+1,F)==s+1
        if prev is not None:
            assert len(F)>prev
        prev=len(F)
print("PASS")
