"""Exact finite regression for ordered pattern kernels and bridge projections.
Run with Python 3; no dependencies beyond the standard library.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, product
from math import factorial, prod
import random


def induced(word, cells, cs, rs):
    n = len(word)
    x = sorted(range(n), key=lambda i: (cells[word[i]][0], cs[cells[word[i]][0]] * i))
    y = sorted(range(n), key=lambda i: (cells[word[i]][1], rs[cells[word[i]][1]] * i))
    rank = {i: k + 1 for k, i in enumerate(y)}
    return tuple(rank[i] for i in x)


def standardize(seq):
    rank = {v: i + 1 for i, v in enumerate(sorted(seq))}
    return tuple(rank[v] for v in seq)


def ordered(arrs, n):
    v = [1] + [0] * len(arrs)
    for t in range(n):
        for r in range(len(arrs), 0, -1):
            v[r] += v[r-1] * arrs[r-1][t]
    return v[-1]


def weakparts(m, j):
    if j == 1:
        yield (m,)
    else:
        for k in range(m + 1):
            for tail in weakparts(m-k, j-1):
                yield (k,) + tail


def poly_add(a, b):
    out = [Q(0)] * max(len(a), len(b))
    for i, v in enumerate(a): out[i] += v
    for i, v in enumerate(b): out[i] += v
    return out


def poly_mul(a, b):
    out = [Q(0)] * (len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): out[i+j] += x*y
    return out


def poly_pow(a, k):
    out = [Q(1)]
    for _ in range(k): out = poly_mul(out, a)
    return out


def ordered_integral(word, phases):
    """phases: (length polynomial in local time u, stationary letter law)."""
    if not phases:
        return [Q(not word)]
    out = [Q(0)]
    for counts in weakparts(len(word), len(phases)):
        term, pos = [Q(1)], 0
        for k, (length, p) in zip(counts, phases):
            c = prod((p[a] for a in word[pos:pos+k]), start=Q(1)) / factorial(k)
            term = poly_mul(term, [c*x for x in poly_pow(length, k)])
            pos += k
        out = poly_add(out, term)
    return out


def influence(words, phases, i, letter):
    length, p = phases[i]
    before = phases[:i] + [([Q(0), Q(1)], p)]
    after = [([length[0], Q(-1)], p)] + phases[i+1:]
    out = [Q(0)]
    for w in words:
        for r, a in enumerate(w):
            if a == letter:
                out = poly_add(out, poly_mul(ordered_integral(w[:r], before),
                                              ordered_integral(w[r+1:], after)))
    return out


def covariance(words1, words2, phases, sigmas):
    out = Q(0)
    for i, ((length, p), sigma) in enumerate(zip(phases, sigmas)):
        for a,b in product(range(len(p)), repeat=2):
            coeff = poly_mul(influence(words1, phases, i, a), influence(words2, phases, i, b))
            out += sigma[a][b] * sum(v * length[0]**(r+1) / (r+1) for r,v in enumerate(coeff))
    return out


def rank(mat):
    a = [list(map(Q, row)) for row in mat]
    r = 0
    for c in range(len(a[0])):
        i = next((i for i in range(r,len(a)) if a[i][c]), None)
        if i is None: continue
        a[r],a[i] = a[i],a[r]
        v = a[r][c]
        a[r] = [x/v for x in a[r]]
        for i in range(r+1,len(a)):
            v = a[i][c]
            a[i] = [x-v*y for x,y in zip(a[i],a[r])]
        r += 1
    return r


def main():
    rng = random.Random(79)
    grids = [([(0,0),(1,0)],[1,1],[1]),
             ([(0,0),(0,1),(1,0),(1,1)],[1,-1],[-1,1]),
             ([(0,0),(1,1),(0,1)],[1,-1],[1,-1])]
    num = 0
    for cells, cs, rs in grids:
        a = len(cells)
        words = [w for n in range(1, 8 if a == 2 else 5) for w in product(range(a),repeat=n)]
        words += [tuple(rng.randrange(a) for _ in range(9)) for _ in range(50)]
        for w in words:
            pi = induced(w,cells,cs,rs)
            for m in range(1,min(4,len(w))+1):
                lhs = Counter(standardize([pi[i] for i in S]) for S in combinations(range(len(w)),m))
                rhs = Counter(induced(tuple(w[i] for i in S),cells,cs,rs) for S in combinations(range(len(w)),m))
                assert lhs == rhs
                num += 1
    print('literal pattern-count comparisons:', num)
    for _ in range(300):
        n = rng.randrange(1,10)
        m = rng.randrange(1,min(6,n)+1)
        w = [rng.randrange(3) for _ in range(n)]
        letters = [rng.randrange(3) for _ in range(m)]
        p = [[Q(rng.randrange(5),4) for _ in range(n)] for _ in range(m)]
        e = [[Q(w[t] == a) for t in range(n)] for a in letters]
        y = [[e[r][t]-p[r][t] for t in range(n)] for r in range(m)]
        terms = {mask: ordered([y[r] if mask>>r&1 else p[r] for r in range(m)],n) for mask in range(1<<m)}
        assert sum(terms.values()) == ordered(e,n)
        for r in range(m):
            assert terms[1<<r] == sum(y[r][t] * ordered([row[:t] for row in p[:r]],t) * ordered([row[t+1:] for row in p[r+1:]],n-t-1) for t in range(n))
    print('exact rational all-mask and singleton-projection checks: 300')
    p = [Q(1,2),Q(1,2)]
    sigma = [[Q(1,4),Q(-1,4)],[Q(-1,4),Q(1,4)]]
    phase = [([Q(1)],p)]
    assert covariance([(1,0)],[(1,0)],phase,[sigma]) == Q(1,48)
    for m in range(1,5):
        ww = list(product(range(2),repeat=m))
        M = [[covariance([w],[v],phase,[sigma]) for v in ww] for w in ww]
        assert rank(M) == m
    print('fair two-run inversion variance: 1/48; full word ranks m=1,2,3,4')
    # For the 2-state symmetric Markov chain with probability 3/4 of staying,
    # label = arrival state, Sigma = (1+1/2)/(1-1/2) times iid Sigma.
    sigmarkov = [[3*x for x in row] for row in sigma]
    assert covariance([(1,0)],[(1,0)],phase,[sigmarkov]) == Q(1,16)
    phase2 = [([Q(1,3)],[Q(2,3),Q(1,3)]),([Q(2,3)],[Q(1,3),Q(2,3)])]
    sig2 = [[[p[a]*(int(a==b)-p[b]) for b in range(2)] for a in range(2)] for _,p in phase2]
    v = covariance([(1,0)],[(1,0)],phase2,sig2)
    assert v == Q(2,9) * (Q(1,12) + (Q(4,9)-Q(1,2))**2), v
    print('two-phase independent Bernoulli inversion variance:',v)

if __name__ == '__main__':
    main()
