"""Finite diagnostics of the scalar completion identities, not a Gate A search."""
from math import isqrt
from collections import Counter

def prime(n):
    return n >= 2 and all(n%d for d in range(2,isqrt(n)+1))

counts=Counter()
for p in range(5,102,2):
    if not prime(p):
        continue
    slopes={(1,1),(1,p-1),(0,1),(1,pow(2,-1,p)),(1,0),(1,2)}
    assert len(slopes)==6
    counts["six_lines"]+=1
    h=(p-1)//2
    d=h+1
    for m in range(2,p+1):
        for t in range(1,h+1):
            if (m-1)*t>p-1:
                continue
            assert m+t<=p+1
            for A in range(p,p+t):
                assert A-p<=h and m+A-p<=p
                counts["axis_prefix"]+=1
            for A in range((p+m+1)//2,(p+2*t-2+m)//2+1):
                assert abs(p-A)<=h and m+2*abs(p-A)<=p
                counts["diagonal_prefix"]+=1
    for di in range(1,d+1):
        for A in range(di,2*di-1):
            for m in range(1,A//2+1):
                for B in range(A-m+1):
                    C=p-A
                    D=B if B<=h else p-B
                    assert 0<=C<=p-di and 0<=D<=h
                    assert m+C+D<=p
                    counts["wedge"]+=1
    for A in range(1,p):
        for B in range(1,A+1):
            if not d<=A+B<=p-1:
                continue
            for m in range(1,B+1):
                C=p-A-B
                s=A-B
                D=s if s<=h else p-s
                assert 0<=C<=h and 0<=D<=h and 2*m+C+D<=p
                counts["cross"]+=1
    for M in range(1,d):
        for m in range((M+1)//2,min(M,(d-1)//2)+1):
            for n in range(p-M,p):
                assert n>=m
                for q in range((p-1-n)//2+1):
                    if 2*m+min(m,q)<=d-1:
                        assert n-q>=h+1
                        counts["hex_force"]+=1
print("PASS",dict(sorted(counts.items())))
