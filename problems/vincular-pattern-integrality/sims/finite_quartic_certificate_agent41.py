#!/usr/bin/env python3
"""Independent exact finite rectangular-difference diagnostic for A39's Q7 proof.
All tests compare whole literal spanning-pattern count vectors, not only the target.
The theorem is analytic and holds for arbitrary finite d; these runs are diagnostics.
"""
from collections import Counter
from itertools import product
import argparse


def tests():
    z, o = (0,)*4, (1,)*4
    e = [tuple(int(i == j) for j in range(4)) for i in range(4)]
    pairs = [(x,y) for x in (z,o) for y in (z,o)]
    pairs += [(x,z) for x in e] + [(z,y) for y in e]
    pairs += [(e[i],e[j]) for i in range(4) for j in range(4) if i//2 == j//2]
    pairs += [(x,o) for x in e[:2]] + [(o,y) for y in e[:2]]
    assert len(pairs) == len(set(pairs)) == 24
    return pairs


def fixture(x, y, m, n, N):
    """Distinct integer letters, six increasing anchors, exact designated swaps."""
    cats = [0]*N
    swaps = []
    for reps, cycle, bits in [(m,(0,1,2,3),x), (n,(0,4,5,6),y)]:
        for _ in range(reps):
            for k, cat in enumerate(cycle):
                cats += [cat]*N
                if bits[k]: swaps.append(len(cats)-2)
    cats += [0]*N
    step = len(cats)+1
    used = [0]*7
    letters = []
    for cat in cats:
        used[cat] += 1
        letters.append(cat*step+used[cat])
    for i in swaps: letters[i],letters[i+1] = letters[i+1],letters[i]
    w = [step*i for i in range(1,7)] + letters
    assert len(w)==len(set(w))
    return w, 6+N, 6+N+4*m*N


def standardize(w):
    # Small pattern lengths only.  Encode all pairwise comparisons as one int.
    mask = 0
    for j in range(1,len(w)):
        for i in range(j):
            mask = 2*mask + int(w[i] < w[j])
    return mask


def shapes(d):
    for r in range(1,5):
        for lengths in product(range(1,d+1), repeat=r):
            if sum(lengths)<=d:
                yield lengths


def span_counts(w, lens):
    n = len(w)
    r = len(lens)
    if r==1:
        return Counter({standardize(w):1}) if lens[0]==n else Counter()
    a,z = lens[0],lens[-1]
    P,S = w[:a],w[n-z:]
    if r==2:
        return Counter({standardize(P+S):1}) if a+z<=n else Counter()
    b = lens[1]
    if r==3:
        return Counter(standardize(P+w[i:i+b]+S) for i in range(a,n-z-b+1))
    c = lens[2]
    return Counter(standardize(P+w[i:i+b]+w[j:j+c]+S)
                   for i in range(a,n-z-b-c+1) for j in range(i+b,n-z-c+1))


def cyclic_cross_counts(w, L, R, N, lens):
    if len(lens)<4: return Counter()
    a,b,c,z = lens
    P,S = w[:a],w[-z:]
    # Each window starts in the first of two periods, so it is a cyclic type
    # without wrapping by hand.  Left/right segments and endpoint blocks are
    # disjoint and correctly ordered for every choice.
    return Counter(standardize(P+w[i:i+b]+w[j:j+c]+S)
                   for i in range(L,L+4*N) for j in range(R,R+4*N))


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--d',type=int,nargs='+',default=[4,5])
    args=ap.parse_args()
    comparisons=0; shapes_checked=0; cells=0
    for d in args.d:
        N=d+3
        ss=list(shapes(d))
        for x,y in tests():
            w11,_,_=fixture(x,y,1,1,N)
            w12,_,_=fixture(x,y,1,2,N)
            w21,_,_=fixture(x,y,2,1,N)
            w22,L,R=fixture(x,y,2,2,N)
            for lens in ss:
                actual=span_counts(w22,lens)
                actual.subtract(span_counts(w21,lens))
                actual.subtract(span_counts(w12,lens))
                actual.update(span_counts(w11,lens))
                expected=cyclic_cross_counts(w22,L,R,N,lens)
                assert all(actual[k]==expected[k] for k in actual.keys()|expected.keys()),(d,x,y,lens)
                cells += len(actual.keys()|expected.keys())
                comparisons += 4
                shapes_checked += 1
        print(f'd={d}: {len(ss)} shapes, 24 sparse pairs PASS',flush=True)
    print(f'PASS: {shapes_checked} shape/assignment mixed differences; '
          f'{comparisons} literal count vectors; {cells} exact pattern cells')

if __name__=='__main__': main()
