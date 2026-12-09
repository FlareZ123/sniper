#!/usr/bin/env python3
"""Exact diagnostics for the marginal-moment graph theorem (Agent27)."""
from collections import Counter, defaultdict
from itertools import product, combinations
from fractions import Fraction
from math import comb


def moments(mask, L):
    p = [0]
    for i in range(L):
        p.append(p[-1] + ((mask >> i) & 1))
    out = []
    for ell in range(1, L + 1):
        v = [p[i + ell] - p[i] for i in range(L + 1 - ell)]
        out.extend((sum(v), sum(x*x for x in v)))
    return tuple(out)


def components(word):
    parent = list(range(max(word, default=-1) + 1))
    active = set()
    def root(a):
        while parent[a] != a:
            parent[a] = parent[parent[a]]
            a = parent[a]
        return a
    for a, b in zip(word, word[::-1]):
        if a != b:
            active.update((a, b))
            parent[root(a)] = root(b)
    return len({root(a) for a in active})


def check_words():
    checks = good_checks = extra = 0
    for q, nmax in [(2, 15), (3, 10), (4, 8)]:
        for n in range(3, nmax + 1):
            L = n - 1
            sig = [moments(b, L) for b in range(1 << L)]
            counts = Counter(sig)
            ids = {s: i for i, s in enumerate(counts)}
            records = []
            sizes = Counter()
            for w in product(range(q), repeat=L):
                masks = [0]*q
                for i, a in enumerate(w):
                    masks[a] |= 1 << i
                s = tuple(ids[sig[b]] for b in masks)
                good = all(counts[sig[b]] <= 2 for b in masks)
                c = components(w)
                records.append((s, good, c))
                sizes[s] += 1
            for s, good, c in records:
                assert sizes[s] >= (1 << c), (n, q, s, c, sizes[s])
                checks += 1
                if good:
                    assert sizes[s] == (1 << c), (n, q, s, c, sizes[s])
                    good_checks += 1
                extra += sizes[s] > (1 << c)
    return checks, good_checks, extra


def check_sparse_relations(nmax=16):
    """Test every disjoint ternary cyclic antisymmetric split, not merely actual mates."""
    splits = zeros = 0
    for n in range(3, nmax + 1):
        d = (n - 1)//2
        for w in product(range(5), repeat=d):
            A = [(i+1, 1 if t == 1 else -1) for i, t in enumerate(w) if t in (1, 2)]
            B = [(i+1, 1 if t == 3 else -1) for i, t in enumerate(w) if t in (3, 4)]
            if not A or not B:
                continue
            splits += 1
            v = [0]*n
            fibres = defaultdict(list)
            for a, x in A:
                for b, y in B:
                    for s, t in product((1, -1), repeat=2):
                        r = (s*a+t*b) % n
                        v[r] += s*t*x*y
                        fibres[r].append((a, s, b, t))
            if any(v):
                continue
            zeros += 1
            rels = []
            for fibre in fibres.values():
                for u, v in combinations(fibre, 2):
                    row = [0]*d
                    row[u[0]-1] += u[1]
                    row[u[2]-1] += u[3]
                    row[v[0]-1] -= v[1]
                    row[v[2]-1] -= v[3]
                    rels.append(row)
            r = rels[0]
            j = next(i for i, x in enumerate(r) if x)
            assert any(r[j]*s[i] != r[i]*s[j] for s in rels[1:] for i in range(d)), (n, w)
    return splits, zeros


def check_graph_moments():
    cases = sequences = 0
    for q in range(2, 6):
        for m in range(5):
            C = Counter()
            for seq in product(range(q*q), repeat=m):
                parent = list(range(q))
                def root(i):
                    while parent[i] != i:
                        i = parent[i]
                    return i
                for e in seq:
                    a,b = divmod(e,q)
                    parent[root(a)] = root(b)
                counts = Counter(root(i) for i in range(q))
                N2 = sum(v == 2 for v in counts.values())
                C[N2] += 1
                sequences += 1
            for r in range(1, min(2, q//2)+1):
                falling = lambda a, k: __import__('math').prod(a-i for i in range(k))
                actual = Fraction(sum(falling(k,r)*v for k,v in C.items()), q**(2*m))
                allowed = (q-2*r)**2 + 4*r
                cnt = sum((-1)**j*comb(r,j)*(allowed-2*j)**m for j in range(r+1))
                formula = Fraction(falling(q,2*r)*cnt, 2**r*q**(2*m))
                assert actual == formula, (q,m,r,actual,formula)
                cases += 1
    return cases, sequences


if __name__ == '__main__':
    print('word graph-class diagnostics:', check_words(), flush=True)
    print('sparse split diagnostics:', check_sparse_relations(), flush=True)
    print('isolated-pair factorial moments:', check_graph_moments(), flush=True)
    assert Fraction(3,3136) > Fraction(1,2048)
    print('PASS', flush=True)
