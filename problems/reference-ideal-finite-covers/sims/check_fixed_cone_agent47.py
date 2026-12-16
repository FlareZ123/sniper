"""Finite diagnostics for graph-constrained threshold posets and orthant gluing.
No external dependencies. Tests finite analogues, not substitutes for limits.
"""
from itertools import product, combinations
from random import Random


def closure(n, edges):
    p = [(1 << i) for i in range(n)]
    for i, j in edges:  # i <= j
        p[j] |= 1 << i
    for k in range(n):
        for j in range(n):
            if p[j] >> k & 1:
                p[j] |= p[k]
    assert all(not (p[i] >> j & 1 and p[j] >> i & 1)
               for i in range(n) for j in range(i))
    return p


def ideals(p):
    return [s for s in range(1 << len(p))
            if all(not (s >> j & 1) or p[j] & ~s == 0
                   for j in range(len(p)))]


def vec(s, labels, w):
    return tuple(sum((s >> j) & 1 for j, i in enumerate(labels) if i == k)
                 for k in range(w))


def masks(rows):
    w = len(rows)
    return [s for s in range(1 << w)
            if all(not (s >> i & 1) or rows[j] & ~rows[i] or (s >> j & 1)
                   for i in range(w) for j in range(w))]


def projection(x, s):
    return tuple(a if s >> i & 1 else 0 for i, a in enumerate(x))


def threshold(T, rows):
    w = len(rows)
    T = sorted(T)
    levels = [(i, s) for i in range(w)
              for s in range(1, max(x[i] for x in T) + 1)]
    supports = [sum(1 << z for z, x in enumerate(T) if x[i] >= s)
                for i, s in levels]
    blocks = {}
    for a, s in enumerate(supports):
        blocks.setdefault(s, []).append(a)
    edges = []
    for a, s in enumerate(supports):
        for b, t in enumerate(supports):
            if a != b and t & ~s == 0 and (s != t or a < b):
                assert rows[levels[a][0]] & ~rows[levels[b][0]] == 0
                edges.append((a, b))
    p = closure(len(levels), edges)
    labels = [i for i, _ in levels]
    U = {vec(I, labels, w) for I in ideals(p)}
    assert set(T) <= U
    assert max(min(sum(abs(a-b) for a,b in zip(u,t)) for t in T)
               for u in U) <= w//2
    for i in range(w):
        ix = [a for a, (j, _) in enumerate(levels) if i == j]
        assert all(p[b] >> a & 1 for a,b in zip(ix, ix[1:]))
    return labels, edges, len(U)


def test_threshold():
    rng = Random(4712087)
    cases = total = 0
    for w in (2,3,4):
        grid = list(product(range(3 if w <= 3 else 2), repeat=w))
        for _ in range(150):
            rows = [(1<<i) | rng.randrange(1<<w) for i in range(w)]
            allowed = masks(rows)
            T = {tuple(0 for _ in range(w))}
            T |= {rng.choice(grid) for _ in range(3)}
            # Close under masks and coordinate meet/join.
            while True:
                U = T | {projection(x,s) for x in T for s in allowed}
                for x,y in combinations(T,2):
                    U.add(tuple(min(a,b) for a,b in zip(x,y)))
                    U.add(tuple(max(a,b) for a,b in zip(x,y)))
                if U == T: break
                T = U
            # Fill gaps in each projection by compressing its finite levels.
            ranks = [{a:j for j,a in enumerate(sorted({x[i] for x in T}))}
                     for i in range(w)]
            T = {tuple(ranks[i][a] for i,a in enumerate(x)) for x in T}
            assert all(projection(x,s) in T for x in T for s in allowed)
            _, _, u = threshold(T, rows)
            cases += 1
            total += u
    return cases,total


def test_gluing():
    """Exhaustive all 64 width-three directed graphs, two levels per half.
    Any allowed tail relation is imposed, including cross-block row/col links.
    Enumerate mixed ideals and check generator-closure compatibility exactly.
    """
    w=3; pairs=[(i,j) for i in range(w) for j in range(w) if i!=j]
    total=0; glues=0; projections=0
    for g in range(1<<len(pairs)):
        E=[1<<i for i in range(w)]
        for k,(i,j) in enumerate(pairs):
            if g>>k&1: E[i]|=1<<j
        C=[sum(1<<i for i in range(w) if E[i]>>j&1) for j in range(w)]
        lab=[i for l in range(2) for i in range(w)]
        pos=closure(2*w,[(j,w+i) for i in range(w) for j in range(w)
                           if E[j]&~E[i]==0])
        neg=closure(2*w,[(j,w+i) for i in range(w) for j in range(w)
                           if C[j]&~C[i]==0]) # removal order
        edges=[]
        for a,b in product(range(2*w),repeat=2):
            if a!=b and pos[b]>>a&1: edges.append((2*w+a,2*w+b))
            if a!=b and neg[b]>>a&1: edges.append((b,a))
        # Base cross witnesses; same-chain cross via loop.
        edges += [(j,2*w+i) for i,j in product(range(w),repeat=2)
                  if E[i]>>j&1]
        p=closure(4*w,edges)
        seen=[0]*w
        labels=lab+lab
        for a,b in product(range(4*w),repeat=2):
            if p[b]>>a&1: seen[labels[b]]|=1<<labels[a]
        assert seen==E
        assert all(not (p[i]>>j&1) for i in range(w) for j in range(w) if i!=j)
        for I in ideals(pos):
            for J in ideals(neg):
                a,b=vec(I,lab,w),vec(J,lab,w)
                sa=sum(1<<i for i,x in enumerate(a) if x)
                sb=sum(1<<i for i,x in enumerate(b) if x)
                if all(not(sa>>i&1) or not(E[i]&sb) for i in range(w)):
                    K=((1<<(2*w))-1)^J | (I<<(2*w))
                    assert all(not(K>>j&1) or p[j]&~K==0 for j in range(4*w))
                    glues+=1
        # All mask projections are ideals in each finite tail model.
        for tail,rows in ((pos,E),(neg,C)):
            for I in ideals(tail):
                for s in masks(rows):
                    J=sum(1<<j for j,i in enumerate(lab) if s>>i&1 and I>>j&1)
                    assert all(not(J>>j&1) or tail[j]&~J==0 for j in range(2*w))
                    projections+=1
        total+=1
    return total,glues,projections


if __name__=='__main__':
    a,b=test_threshold()
    g,c,d=test_gluing()
    print(f'PASS: {a} constrained threshold cases, {b} extension vertices; '
          f'{g} directed graphs, {c} orthant gluings, {d} mask projections.')
