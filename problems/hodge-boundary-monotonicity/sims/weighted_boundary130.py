#!/usr/bin/env python3
"""Exact integer matrix checks for the weighted boundary localization identity.
No external dependencies. The analytic proof, not this finite test, is universal.
"""
from collections import defaultdict
from itertools import combinations
from random import Random


def add_outer(matrix, terms, factor=1):
    for i, a in terms:
        for j, b in terms:
            matrix[i, j] += factor * a * b


def sign(i):
    return (-1) ** i


def zero_free(matrix):
    return {ij: v for ij, v in matrix.items() if v}


def exact_check(n, r, faces, w):
    f = tuple(sorted(faces))
    idx = {s: i for i, s in enumerate(f)}
    facets = defaultdict(list)
    contractions = defaultdict(list)
    for j, s in enumerate(f):
        for i, v in enumerate(s):
            t = s[:i] + s[i+1:]
            facets[t].append((j, sign(i) * w[v]))
            contractions[v, t].append((j, sign(i)))

    gram = defaultdict(int)
    for terms in facets.values():
        add_outer(gram, terms)

    # (B^* I_v) indexed by (v, output face); sum of its Gram matrices.
    slices = defaultdict(list)
    for (v, t), terms in contractions.items():
        for j, c in terms:
            for i, b in facets[t]:
                slices[v, i].append((j, b*c))
    h = defaultdict(int)
    for terms in slices.values():
        add_outer(h, terms)
    for ij, a in gram.items():
        h[ij] -= a

    # Rank-one certificate and local weighted neighbor sums.
    rank_one = defaultdict(int)
    multi = defaultdict(int)
    c = [sum(x*x for x in w)] * len(f)
    for u in combinations(range(n), r+1):
        terms = [(idx[u[:i]+u[i+1:]], sign(i)*w[v])
                 for i,v in enumerate(u) if u[:i]+u[i+1:] in idx]
        m = len(terms)
        if m == 1:
            j,a = terms[0]
            c[j] -= a*a
        elif m >= 2:
            add_outer(rank_one, terms, m-1)
            add_outer(multi, terms)
    assert zero_free(h) == zero_free(rank_one), (n,r,f,w,'localization')
    decomposition = defaultdict(int, {(i,i): a for i,a in enumerate(c)})
    for ij, a in multi.items():
        decomposition[ij] -= a
    assert zero_free(gram) == zero_free(decomposition), (n,r,f,w,'diagonal')
    return len(f)**2


def main():
    rng = Random(20261214)
    families = entries = 0
    for n in range(2, 6):
        for r in range(2, n+1):
            all_faces = list(combinations(range(n), r))
            for mask in range(1 << len(all_faces)):
                faces = [s for i,s in enumerate(all_faces) if (mask >> i)&1]
                w = [rng.randrange(-3,4) for _ in range(n)]
                entries += exact_check(n,r,faces,w)
                families += 1
    for n in range(6,10):
        for r in range(2,n+1):
            all_faces = list(combinations(range(n),r))
            for trial in range(30):
                p = (trial+1)/31
                faces = [s for s in all_faces if rng.random() < p]
                w = [rng.randrange(-5,6) for _ in range(n)]
                entries += exact_check(n,r,faces,w)
                families += 1
    print(f'PASS: {families} weighted families; {entries} ordered matrix entries per identity; seed 20261214')

if __name__ == '__main__':
    main()
