#!/usr/bin/env python3
"""Diagnostic for the hexagon-free finite closure construction on Andrasfai blow-ups."""
from random import Random

def adjs(k, mult):
    n = 3*k-1
    cls = [i for i in range(n) for _ in range(mult[i])]
    return [sum(1<<j for j,y in enumerate(cls) if k <= (y-x)%n <= 2*k-1) for x in cls]

def check(A, W):
    # Maximal independent subsets of W are exactly the inclusion-maximal
    # neighborhood traces in a complete finite Andrasfai graph (or its blow-up).
    traces = {a&W for a in A}
    maximal = [I for I in traces if not any(I != J and I&J == I for J in traces)]
    U = W
    for I in maximal:
        if any((W>>v)&1 and A[v]&W == I for v in range(len(A))):
            continue
        v = next(v for v,a in enumerate(A) if a&W == I)
        U |= 1<<v
    assert U.bit_count() <= 2*W.bit_count()
    assert len(maximal) <= W.bit_count()
    verts = [v for v in range(len(A)) if U>>v&1]
    for i,v in enumerate(verts):
        for w in verts[i+1:]:
            if not (A[v]>>w&1):
                assert A[v]&A[w]&U
    return U

def main():
    tested = 0
    for k in range(1,6):
        A = adjs(k, [1]*(3*k-1))
        for W in range(1,1<<len(A)):
            check(A,W); tested += 1
    rng = Random(40056)
    for _ in range(1200):
        k = rng.randrange(2,15)
        A = adjs(k,[rng.randrange(1,5) for _ in range(3*k-1)])
        W = sum(1<<v for v in rng.sample(range(len(A)),rng.randrange(1,len(A)+1)))
        check(A,W); tested += 1
    print(f'PASS: {tested} nonempty prescribed sets')
if __name__ == '__main__': main()
