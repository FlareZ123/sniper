#!/usr/bin/env python3
"""Exact independent finite diagnostics for bounded-height bearing reconstruction.

All graph calculations use literal BFS trees and tuple isomorphism types.
No hashes, external packages, numerical tolerances or random acceptance decisions.
The theorem is analytic; these tests are diagnostics, not premises.
"""
from collections import Counter, deque
from functools import lru_cache
from itertools import combinations
import random

@lru_cache(None)
def sz(c):
    return 1 + sum(map(sz, c))

@lru_cache(None)
def ht(c):
    return max((1 + ht(a) for a in c), default=0)

@lru_cache(None)
def levels(c):
    a = [1]
    for b in c:
        for i, x in enumerate(levels(b), 1):
            if len(a) <= i:
                a.append(0)
            a[i] += x
    return tuple(a)

def rooted(g, r, p=-1):
    return tuple(sorted(rooted(g, s, r) for s in g[r] if s != p))

def marked(g, r, mark, p=-1):
    return (r == mark, tuple(sorted(marked(g, s, mark, r)
                                     for s in g[r] if s != p)))

def add(g, a, b):
    g[a].add(b)
    g[b].add(a)

def build(g, r, code):
    for c in code:
        s = len(g)
        g.append(set())
        add(g, r, s)
        build(g, s, c)

def from_codes(codes):
    L = len(codes)
    g = [set() for _ in codes]
    for i in range(L):
        add(g, i, (i+1) % L)
        build(g, i, codes[i])
    return g

def bfs(g, r):
    d = [-1] * len(g)
    p = [-1] * len(g)
    d[r] = 0
    q = deque([r])
    t = [set() for _ in g]
    while q:
        u = q.popleft()
        for v in g[u]:
            if d[v] < 0:
                d[v] = d[u]+1
                p[v] = u
                q.append(v)
                add(t,u,v)
    assert min(d) >= 0
    assert all(v == r or sum(d[u] == d[v]-1 for u in g[v]) == 1
               for v in range(len(g)))
    return t, d, p

def path(p, a, b):
    up = []
    v = a
    while v != -1:
        up.append(v)
        v = p[v]
    v = b
    down = []
    while v not in up:
        down.append(v)
        v = p[v]
    return up[:up.index(v)+1] + down[::-1]

def depth_to_cycle(g, cyc):
    d = [-1] * len(g)
    q = deque(cyc)
    for i in cyc:
        d[i] = 0
    while q:
        u = q.popleft()
        for v in g[u]:
            if d[v] < 0:
                d[v] = d[u]+1
                q.append(v)
    return d

def top_bag(g, cyc):
    C = set(cyc)
    return Counter(rooted(g, v, u) for u in cyc for v in g[u] if v not in C)

def attachments(g, cyc):
    C = set(cyc)
    return tuple(tuple(sorted(rooted(g,v,u) for v in g[u] if v not in C))
                 for u in cyc)

def dihedral(word):
    L = len(word)
    return min(w[i:]+w[:i] for w in (word, word[::-1]) for i in range(L))

def deck(g):
    return Counter(rooted(bfs(g,r)[0],r) for r in range(len(g)))

def recover_h_H(D):
    b = Counter()
    for c,m in D.items():
        a = levels(c)
        for k in range(1,len(a)):
            b[k] += m*((len(c)-1)*a[k] -
                       (a[k+1] if k+1 < len(a) else 0))
    assert all(x >= 0 and x % 2 == 0 for x in b.values())
    b = Counter({k:v//2 for k,v in b.items() if v})
    h = min(b)
    return h, max(b)-h, b

def recover_top_bag(D,h):
    F = Counter()
    ncycle = 0
    for c,m in D.items():
        if sum(1+ht(a) >= h for a in c) >= 2:
            ncycle += m
            continue
        inds = [i for i,a in enumerate(c) if 1+ht(a) > h]
        assert len(inds) == 1, (c,h)
        k = inds[0]
        F[c[:k]+c[k+1:]] += m
    B = F.copy()
    for c,m in F.items():
        for a in c:
            B[a] -= m
    assert all(v >= 0 for v in B.values())
    return +B,ncycle

def check_graph(g,cyc):
    L = len(cyc)
    h = (L-1)//2
    word = attachments(g,cyc)
    heights = tuple(map(ht,word))
    H = max(heights)
    assert H <= h
    D = deck(g)
    hh,HH,b = recover_h_H(D)
    assert (hh,HH) == (h,H)
    assert b == Counter(h+d for d in depth_to_cycle(g,cyc))
    B,k = recover_top_bag(D,h)
    assert k == L and B == top_bag(g,cyc)
    if H == h and min(heights) < h:
        u = next(i for i in range(L) if heights[i] == H
                 and heights[(i+h)%L] < h)
    else:
        u = next(i for i in range(L) if heights[i] == H)
    r = cyc[(u+h)%L]
    T,d,p = bfs(g,r)
    signature = dihedral(word)
    tested = compatible = 0
    for a,z in combinations(range(len(g)),2):
        if d[a] != d[z]:
            continue
        Q = path(p,a,z)
        if len(Q) != L:
            continue
        tested += 1
        g2 = [set(s) for s in T]
        add(g2,a,z)
        if max(depth_to_cycle(g2,Q)) != H or top_bag(g2,Q) != B:
            continue
        compatible += 1
        assert Q[h] == r and cyc[u] in Q
        assert dihedral(attachments(g2,Q)) == signature, (
            word,r,(a,z),attachments(g2,Q))
    assert compatible >= 1
    return tested,compatible

def rooted_catalogue(N):
    bysize = {1:[()]}
    for n in range(2,N+1):
        pool = [(s,c) for s in range(1,n) for c in bysize[s]]
        def gen(rem,start):
            if not rem:
                yield ()
                return
            for i in range(start,len(pool)):
                s,c = pool[i]
                if s > rem:
                    break
                for a in gen(rem-s,i):
                    yield (c,)+a
        bysize[n] = [tuple(sorted(c)) for c in gen(n-1,0)]
        assert len(bysize[n]) == len(set(bysize[n]))
    return bysize

def path_bag(g,Q):
    # Q starts at the root of a rooted tree; exclude every spine edge.
    out = Counter()
    for i,u in enumerate(Q):
        for v in g[u]:
            if (i and v == Q[i-1]) or (i+1 < len(Q) and v == Q[i+1]):
                continue
            out[rooted(g,v,u)] += 1
    return tuple(sorted(out.items()))

def path_rigidity(catalogue):
    trees = paths = 0
    for n,cs in catalogue.items():
        for c in cs:
            g=[set()]
            build(g,0,c)
            _,_,p=bfs(g,0)
            bins={}
            for u in range(len(g)):
                Q=path(p,0,u)
                key=(len(Q),path_bag(g,Q))
                orb=marked(g,0,u)
                if key in bins:
                    assert bins[key] == orb, (c,key)
                bins[key]=orb
                paths += 1
            trees += 1
    print("path-rigidity:",trees,"rooted trees;",paths,"endpoint paths",flush=True)

def cycle_words(catalogue,L,n):
    h=(L-1)//2
    pool={s:[c for c in cs if ht(c)<=h] for s,cs in catalogue.items()}
    def rec(k,rem,word):
        if not k:
            if not rem and word==dihedral(word):
                yield word
            return
        for s in range(1,rem-k+2):
            for c in pool[s]:
                yield from rec(k-1,rem-s,word+(c,))
    yield from rec(L,n,())

def exhaustive(catalogue,N):
    graphs=tested=compatible=0
    for n in range(3,N+1):
        rows=0
        for L in range(3,n+1,2):
            for word in cycle_words(catalogue,L,n):
                a,b=check_graph(from_codes(word),list(range(L)))
                graphs+=1;rows+=1;tested+=a;compatible+=b
        print("order",n,"graphs",rows,flush=True)
    print("exhaustive:",graphs,"graphs;",tested,
          "equal-depth chords;",compatible,"compatible completions",flush=True)

def random_checks(seed=11320261215,count=700):
    rng=random.Random(seed)
    tested=compatible=equal_height=0
    for j in range(count):
        h=rng.randrange(1,13)
        L=2*h+1
        g=from_codes([()]*L)
        depths=[0]*L
        # Plant a path of exactly h at a random port in half the cases.
        if j%2==0:
            v=rng.randrange(L)
            for k in range(1,h+1):
                w=len(g);g.append(set());depths.append(k)
                add(g,v,w);v=w
        for _ in range(rng.randrange(0,51)):
            u=rng.choice([i for i,d in enumerate(depths) if d<h])
            v=len(g);g.append(set());depths.append(depths[u]+1);add(g,u,v)
        equal_height+=max(depths)==h
        a,b=check_graph(g,list(range(L)))
        tested+=a;compatible+=b
    print("seeded:",count,"graphs;",equal_height,"height=h;",
          tested,"equal-depth chords;",compatible,"compatible completions",
          flush=True)

if __name__=="__main__":
    C=rooted_catalogue(11)
    assert [len(C[i]) for i in range(1,12)] == [1,1,2,4,9,20,48,115,286,719,1842]
    path_rigidity(C)
    exhaustive(C,12)
    random_checks()
    print("PASS bounded-height bearing reconstruction",flush=True)
