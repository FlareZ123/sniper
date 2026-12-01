"""Deterministic numerical sanity checks for the sparse-union entropy lemma.
The manuscript is analytic; numerical tests are not part of its proof.
Run: python3 union_entropy_agent14.py
"""
from collections import Counter
from math import log2, sqrt
from random import Random

def H(weights):
    n = sum(weights)
    return -sum(w/n*log2(w/n) for w in weights if w) if n else 0.

def check(weights, s):
    weights = {x:w for x,w in weights.items() if w>0}
    n = sum(weights.values())
    eta = max(sum(w for x,w in weights.items() if x>>i&1)/n for i in range(s))
    if not 0 < eta < 1:
        return None
    union = Counter()
    disjoint = Counter()
    for x,w in weights.items():
        for y,v in weights.items():
            union[x|y] += w*v
            if not x&y:
                disjoint[x|y] += w*v
    hx, hz = H(weights.values()), H(union.values())
    gamma = 4*log2(3)/log2(1/eta)+2*sqrt(eta)+2*eta
    assert hz+1e-10 >= (2-gamma)*hx
    rho = 1-sum(disjoint.values())/(n*n)
    if rho<1:
        h_rho = H([rho,1-rho])
        hd = H(disjoint.values())
        # For arbitrary weighted distribution use 2 log of support size in
        # place of the uniform 2 H(X) upper bound.
        assert hd+1e-10 >= (hz-h_rho-2*rho*log2(len(weights)))/(1-rho)
    return eta, hx, hz, gamma, rho

rng = Random(1414)
count = 0
for s in range(2,7):
    for _ in range(500):
        weights = {0:rng.randint(0,200)}
        for _ in range(rng.randint(2,min(30,2**s))):
            weights[rng.randrange(1,2**s)] = rng.randint(1,20)
        if check(weights,s) is not None:
            count += 1
# Uniform one-hot families; loss exactly one bit except on the diagonal.
for s in [2,3,7,16,32,64,128,256]:
    out = check({1<<i:1 for i in range(s)},s)
    assert out is not None
    assert abs(2*out[1]-out[2]-(1-1/s)) < 1e-10
    count += 1
# Uniform Cartesian product of one-hot choices in blocks: many correlated
# bits, disjoint-union ambiguity exactly one bit per block given disjointness.
for m,k in [(3,2),(4,3),(8,2),(16,2),(64,1)]:
    fam = [0]
    for j in range(k):
        fam = [x | 1<<(j*m+i) for x in fam for i in range(m)]
    out = check(dict.fromkeys(fam,1),m*k)
    assert out is not None
    assert abs(2*out[1]-out[2]-k*(1-1/m)) < 1e-10
    count += 1
print(f'PASS: {count} distributions, including sparse one-hot and product families')
