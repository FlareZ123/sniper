"""Exact independent enumeration of ordinary descent counts."""
from itertools import permutations
from math import factorial

def cycle_lengths(p):
    seen = set()
    sizes = []
    for i in range(len(p)):
        if i in seen:
            continue
        j, m = i, 0
        while j not in seen:
            seen.add(j)
            j = p[j]
            m += 1
        sizes.append(m)
    return sizes

def coefficients(n, k):
    counts = [0] * n
    for p in permutations(range(n)):
        if min(cycle_lengths(p)) < k:
            continue
        counts[sum(a > b for a,b in zip(p,p[1:]))] += 1
    return counts

def evaluate(a, x):
    y = 0
    for c in reversed(a):
        y = y*x+c
    return y

for k in (4,5):
    a,b = coefficients(5,k), coefficients(6,k)
    assert a == [0,6,12,6,0] and b == [0,9,53,47,11,0]
    assert sum(a) == factorial(4) and sum(b) == factorial(5)
    assert evaluate(a,-1) == 0
    assert evaluate([i*a[i] for i in range(1,len(a))],-1) == 0
    assert evaluate(b,-1) == 8
    print(f"k={k}: n=5 {a}, n=6 {b}, D6(-1)={evaluate(b,-1)}; weak interlacing fails.")
