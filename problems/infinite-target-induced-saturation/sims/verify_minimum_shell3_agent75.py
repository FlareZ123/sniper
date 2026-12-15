#!/usr/bin/env python3
"""Exhaustive t=3, n=9 shell-core frontier. Standard library only."""
import itertools as I
from collections import Counter

N = 9
V = range(N)
Q = range(4)
MAX = 3
NEG = -10**6

def add(g, a, b):
    g[a] |= 1 << b
    g[b] |= 1 << a

def clique(g, s):
    while s:
        x = (s & -s).bit_length() - 1
        s &= s - 1
        if s & ~g[x]:
            return False
    return True

def triangle(g, s):
    while s:
        x = (s & -s).bit_length() - 1
        s &= s - 1
        a = s & g[x]
        while a:
            y = (a & -a).bit_length() - 1
            a &= a - 1
            if a & g[y]:
                return True
    return False

def free(g):
    return all(not triangle(g, g[a] & g[b]) for a in V
               for b in range(a+1, N) if not g[a] >> b & 1)

def core(g):
    return all(not clique(g, g[a]) and triangle(g, g[a]) for a in V)

def cases():
    # Three Z and two W is excluded analytically by their shared S cap 2.
    for z in (1, 2):
        Z = range(4, 4+z)
        W = range(4+z, N)
        for gaps in I.combinations_with_replacement(range(3), z):
            if all(a == 2 for a in gaps):
                continue  # max-rank v must see at least one z
            base = [0]*N
            for a,b in I.combinations(Q, 2):
                add(base,a,b)
            for a,h in zip(Z,gaps):
                for b in Q:
                    if b not in (h,h+1):
                        add(base,a,b)
            for a,b in I.combinations(Z,2):
                if gaps[a-4] != gaps[b-4]:
                    add(base,a,b)
            A = [a for a in range(4+z) if a != MAX]
            masks = [sum(1 << a for a in t)
                     for j in range(3) for t in I.combinations(A,j)]
            for ns in I.combinations_with_replacement(masks,len(W)):
                if any(not any(m >> a & 1 for m in ns) for a in Z):
                    continue
                g = base[:]
                for w,m in zip(W,ns):
                    for a in A:
                        if m >> a & 1:
                            add(g,w,a)
                E = list(I.combinations(W,2))
                for i in range(1 << len(E)):
                    h = g[:]
                    for j,(a,b) in enumerate(E):
                        if i >> j & 1:
                            add(h,a,b)
                    if core(h) and free(h):
                        yield z,gaps,tuple(h)

def insert(d,i,j,w):
    """Add r[j]>=r[i]+w to closed longest-bound matrix, or reject cycle."""
    if d[i][j] >= w:
        return d
    if d[j][i] != NEG and d[j][i]+w > 0:
        return None
    a = [row[:] for row in d]
    for u in V:
        if d[u][i] == NEG:
            continue
        for v in V:
            if d[j][v] != NEG:
                a[u][v] = max(a[u][v],d[u][i]+w+d[j][v])
    return a

def solve(d, clauses):
    # OR of directed inequalities; a singleton is forced, otherwise branch.
    while True:
        candidates = []
        forced = False
        for c in clauses:
            if any(d[i][j] >= w for i,j,w in c):
                continue
            live = [(i,j,w) for i,j,w in c
                    if d[j][i] == NEG or d[j][i]+w <= 0]
            if not live:
                return None
            if len(live) == 1:
                d = insert(d,*live[0])
                assert d is not None
                forced = True
                break
            candidates.append(live)
        if forced:
            continue
        if not candidates:
            return [max(d[u][v] for u in V) for v in V]
        for x in min(candidates,key=len):
            q = insert(d,*x)
            assert q is not None
            a = solve(q,clauses)
            if a is not None:
                return a
        return None

def completions(z,gaps,g):
    W = list(range(4+z,N))
    S = list(range(4+z))
    h = list(g)
    for a,b in I.combinations(S,2):
        add(h,a,b)
    opts = []
    for w in W:
        b = [s for s in S if not g[w] >> s & 1]
        d = 2-(g[w] & ((1 << len(S))-1)).bit_count()
        opts.append([t for k in range(d+1) for t in I.combinations(b,k)])
    missing = [(a,b) for a,b in I.combinations(W,2) if not g[a] >> b & 1]
    for xs in I.product(*opts):
        p = h[:]
        for w,t in zip(W,xs):
            for s in t:
                add(p,w,s)
        # Do not filter intermediate p: later additions can remove an F3.
        for mask in range(1 << len(missing)):
            q = p[:]
            for j,(a,b) in enumerate(missing):
                if mask >> j & 1:
                    add(q,a,b)
            if free(q):
                yield q

def tryranks(z,gaps,g,h):
    d = [[0 if u == v else NEG for v in V] for u in V]
    fixed = [(a,MAX,0) for a in V if a != MAX]
    fixed += [(a,a+1,2) for a in range(3)]
    for k,gap in enumerate(gaps):
        x = 4+k
        fixed += [(gap,x,1),(x,gap,-1),(x,gap+1,1),(gap+1,x,-1)]
    clauses = []
    for a,b in I.combinations(V,2):
        if g[a] >> b & 1:
            clauses.append([(a,b,2),(b,a,2)])
        elif h[a] >> b & 1:
            fixed += [(a,b,-1),(b,a,-1)]
    for a in V:
        nb = [b for b in V if g[a] >> b & 1]
        for P in I.combinations(nb,4):
            mask = sum(1 << b for b in P)
            if triangle(h,mask) and not clique(h,mask):
                clauses.append([(a,b,2) for b in P])
    for x in fixed:
        d = insert(d,*x)
        if d is None:
            return None
    return solve(d,clauses)

def check(z,gaps,g,h,r):
    assert free(h) and free(g) and core(g)
    assert r[MAX] == max(r)
    for a,b in I.combinations(V,2):
        assert bool(g[a] >> b & 1) == bool((h[a] >> b & 1) and abs(r[a]-r[b]) >= 2)
    for a in V:
        earlier = sum(1 << b for b in V if g[a] >> b & 1 and r[b] < r[a])
        assert clique(h,earlier) or not triangle(h,earlier)
    for k,gap in enumerate(gaps):
        assert r[4+k] == r[gap]+1 == r[gap+1]-1

def permute(g,p):
    return tuple(sum(1 << p[j] for j in V if g[i] >> j & 1)
                 for i in sorted(V,key=lambda i:p[i]))

def isomorphic(g,h):
    # Enumerate only degree-respecting bijections, still exhaustive.
    gd = [a.bit_count() for a in g]
    hd = [a.bit_count() for a in h]
    if sorted(gd) != sorted(hd):
        return False
    groups = sorted(set(gd))
    src = [[i for i in V if gd[i] == d] for d in groups]
    dst = [[i for i in V if hd[i] == d] for d in groups]
    for images in I.product(*(I.permutations(t) for t in dst)):
        p = [None]*N
        for xs,ys in zip(src,images):
            for x,y in zip(xs,ys):
                p[x] = y
        if permute(g,p) == tuple(h):
            return True
    return False

def main():
    A = (414,45,75,23,393,450,420,369,241)
    B = (222,301,267,23,201,450,433,369,230)
    Bp = (222,269,299,23,201,452,433,369,230)
    n = nc = 0
    feasible = {}
    counts = Counter()
    for z,gaps,g in cases():
        n += 1
        counts[z,gaps] += 1
        for h in completions(z,gaps,g):
            nc += 1
            r = tryranks(z,gaps,g,h)
            if r is not None:
                check(z,gaps,g,h,r)
                feasible[g] = (z,gaps,h,r)
                break
    assert n == 38, n
    assert counts == {(1,(0,)):19,(1,(1,)):19}, counts
    assert set(feasible) == {A,B,Bp}, feasible
    assert isomorphic(B,Bp) and not isomorphic(A,B)
    assert sum(x.bit_count() for x in A)//2 == 20
    assert sum(x.bit_count() for x in B)//2 == 21
    for g,(z,gaps,h,r) in sorted(feasible.items()):
        print("candidate",g,"original",tuple(h),"ranks",tuple(r))
    print("PASS: 38 reduced patterns,",nc,"original completions tested until first witness per pattern;",
          len(feasible),"rank-feasible labeled patterns; 2 isomorphism classes")

if __name__ == "__main__":
    main()
