#!/usr/bin/env python3
"""Independent exact GF(2) rank check of A19's literal 10-base, rank-13 example.

This checks the scalar image/radical profile of the already published witness,
not the 30-vertex arc condition, the full original problem, or novelty.
"""
from itertools import chain

LABELS = [
    18,17,30,25,6,25,41,9,41,69,5,69,134,6,134,
    279,23,279,539,27,539,1047,23,1047,2068,20,2068,4119,23,4119
]

def rank(rows):
    basis = {}
    for value in rows:
        x = value
        while x:
            j = x.bit_length() - 1
            if j in basis:
                x ^= basis[j]
            else:
                basis[j] = x
                break
    return len(basis)

def inner(x,y):
    return (x & y).bit_count() & 1

def main():
    n = 10
    assert len(LABELS) == 3*n
    even = [LABELS[3*i]^LABELS[3*i+1] for i in range(n)]
    even += [LABELS[3*i+1]^LABELS[3*i+2] for i in range(n)]
    d = rank(even)
    restricted = [
        sum(inner(a,b)<<j for j,b in enumerate(even))
        for a in even
    ]
    r = rank(restricted)
    k = rank(LABELS)
    result = dict(n=n,k=k,d=d,r=r,s=d-r,delta=d-n,
                  g=k-d-(d-r),e=k-n)
    assert result == dict(n=10,k=13,d=11,r=9,s=2,delta=1,g=0,e=3)
    print("PASS:", result)

if __name__ == "__main__":
    main()
