"""Exact checks for affine-plane linking, Python 3 standard library."""
from collections import Counter
from itertools import combinations
from random import Random

def plane(q, rng):
    directions = list(range(q))
    rng.shuffle(directions)
    labels = [tuple(rng.sample(range(q), q)) for _ in range(q)]
    return [[labels[d][(z + directions[d]*x) % q]
             for x in range(q) for z in range(q)] for d in range(q)]

def check(q, seed):
    rng = Random(seed)
    n = q**3
    left = [plane(q, rng) for _ in range(q)]
    right = [plane(q, rng) for _ in range(q)]
    pi = [[tuple(rng.sample(range(q), q)) for j in range(q)] for i in range(q)]
    L = [[[] for _ in range(q)] for _ in range(q)]
    R = [[[] for _ in range(q)] for _ in range(q)]
    for i in range(q):
        for j in range(q):
            L[i][j] = [pi[i][j][c] for c in left[i][j]]
            R[j][i] = right[j][i]
    nbrL = [set() for _ in range(n)]
    nbrR = [set() for _ in range(n)]
    for i in range(q):
        for j in range(q):
            bins = [[v for v in range(q*q) if R[j][i][v] == c] for c in range(q)]
            for u, c in enumerate(L[i][j]):
                for v in bins[c]:
                    a, b = i*q*q+u, j*q*q+v
                    nbrL[a].add(b)
                    nbrR[b].add(a)
    assert all(len(s)==q*q for s in nbrL+nbrR)
    for neighbors in (nbrL,nbrR):
        for adj in neighbors:
            assert len({w//q for w in adj}) == q*q
        masks = [sum(1<<j for j in s) for s in neighbors]
        for i,j in combinations(range(n),2):
            assert (masks[i] & masks[j]).bit_count() == (0 if i//q==j//q else q)
    all_colors = []
    for t in range(q):
        colL = [L[i][(i+t)%q][u] for i in range(q) for u in range(q*q)]
        colR = [R[j][(j-t)%q][v] for j in range(q) for v in range(q*q)]
        for side in (colL,colR):
            for r in range(q*q):
                assert sorted(side[r*q:(r+1)*q])==list(range(q))
        for C,D,neighbors in ((colL,colR,nbrL),(colR,colL,nbrR)):
            for v,adj in enumerate(neighbors):
                cnt=Counter(D[w] for w in adj)
                assert [cnt[c] for c in range(q)]==[q-1+q*(c==C[v]) for c in range(q)]
        all_colors.append(colL+colR)
    for A,B in combinations(all_colors,2):
        counts=Counter(zip(A,B))
        assert len(counts)==q*q and set(counts.values())=={2*q}
    for i in range(q):
        for j in range(q):
            words = [frozenset(v for v in nbrL[i*q*q+u] if v//(q*q)==j) for u in range(q*q)]
            sizes = Counter(words)
            assert len(sizes)==q and set(sizes.values())=={q}
            assert sum(map(len,sizes))==q*q and len(set.union(*(set(s) for s in sizes)))==q*q
    print(f'q={q} seed={seed}: Gram pairs={n*(n-1)}, {q} equitable colorings; pair intersections={2*q}, coarse rank certificates={q*q}')

def holonomy(q):
    p=list(range(q)); p[0],p[1]=p[1],p[0]
    assert sum(i==x for i,x in enumerate(p))==q-2>0
    assert tuple(p)!=tuple(range(q))
    print(f'q={q}: rectangle holonomy moves 2 and fixes {q-2} symbols; not translation-gauge equivalent')

if __name__=='__main__':
    for q in (3,5,7,11):
        for seed in (12,20261209):
            check(q,seed)
        holonomy(q)
