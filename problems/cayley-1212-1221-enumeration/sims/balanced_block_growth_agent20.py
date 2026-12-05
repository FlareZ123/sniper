#!/usr/bin/env python3
"""Finite diagnostics for the balanced-block growth theorem; no proof depends on this."""
from collections import Counter, defaultdict
from itertools import combinations, permutations, product
from math import comb, factorial
from random import Random


def multiset_words(counts):
    if not sum(counts):
        yield ()
    else:
        for i, a in enumerate(counts):
            if a:
                c = list(counts); c[i] -= 1
                for tail in multiset_words(c):
                    yield (i + 1,) + tail


def standard(w):
    d = {a: i + 1 for i, a in enumerate(sorted(set(w)))}
    return tuple(d[a] for a in w)


def contains(w, p):
    return any(standard(v) == p for v in combinations(w, len(p)))


def block(p, q):
    return all(set(p[i:i+q]) == set(range(1, q+1)) for i in range(0, len(p), q))


def test_split_equivalence():
    checked = 0
    for q, m, r in [(2,2,4), (2,3,3), (3,2,3), (3,3,3)]:
        ps = list(multiset_words([m]*q))
        perms = list(permutations(range(1,r+1)))
        for blocks in product(perms, repeat=m):
            w = sum(blocks, ())
            # Exact pattern set from q-letter restrictions, using every occurrence.
            restrictions = {standard(tuple(a for a in w if a in S)) for S in combinations(range(1,r+1),q)}
            # Coordinate order of each selected rank tuple, independent of global word restriction.
            coords = set()
            for S in combinations(range(1,r+1),q):
                coords.add(sum((standard(tuple(a for a in b if a in S)) for b in blocks), ()))
            assert coords == restrictions
            for p in ps:
                expected = p in coords
                assert expected == (p in restrictions)
                if not block(p,q): assert not expected
                # Since exactly m copies per label, literal subsequence checking
                # is identical to selecting q labels and all their copies.
                checked += 1
    return checked


def packed_words(n):
    if n == 0:
        yield (); return
    for k in range(1,n+1):
        for w in product(range(1,k+1),repeat=n):
            if len(set(w)) == k: yield w


def test_light_transform():
    patterns = [(1,2,1,2), (1,1,2,2), (1,2,2,1,1,2), (1,1,2,1,2,2), (1,2,3,1,3,2)]
    N=7
    # light_count(t,s,m) = number of packed light words of length t and s labels
    light={}
    for m in (2,3):
        for s in range(N+1):
            for a in product(range(1,m), repeat=s):
                t=sum(a)
                if t<=N:
                    v=factorial(t)
                    for j in a: v//=factorial(j)
                    light[m,t,s]=light.get((m,t,s),0)+v
    C={p:Counter() for p in patterns}; H={p:Counter() for p in patterns}; checked=0
    for n in range(N+1):
        for w in packed_words(n):
            counts=Counter(w); k=len(counts)
            for p in patterns:
                m=p.count(1)
                h=standard(tuple(a for a in w if counts[a]>=m))
                ok=not contains(w,p)
                assert ok == (not contains(h,p))
                if ok:
                    C[p][n,k]+=1
                    if all(a>=m for a in counts.values()): H[p][n,k]+=1
                checked+=1
    for p in patterns:
        m=p.count(1)
        for n in range(N+1):
            for k in range(n+1):
                total=0
                for (h,r),cnt in H[p].items():
                    if h<=n and r<=k:
                        total+=cnt*light.get((m,n-h,k-r),0)*comb(n,h)*comb(k,r)
                assert total==C[p][n,k], (p,n,k,total,C[p][n,k])
    return checked


def bad(w): return sum(a==b for a,b in zip(w,w[1:]))


def repair(w):
    w=list(w); n=len(w); steps=0
    while bad(w):
        i=next(i for i in range(n-1) if w[i]==w[i+1]); a=w[i]
        forb={a,w[i+1]}
        if i: forb.add(w[i-1])
        js=[j for j in range(n) if abs(j-i)>1 and w[j] not in forb
            and (j==0 or w[j-1]!=a) and (j==n-1 or w[j+1]!=a)]
        assert js
        j=js[0]; old=bad(w); w[i],w[j]=w[j],w[i]
        assert bad(w)<old
        steps+=1
    return w,steps


def test_repair():
    rng=Random(20261205); trials=0
    for m in range(2,9):
        for k in (3*m+5, 50, 100):
            for _ in range(100):
                w=[a for a in range(k) for _ in range(rng.randrange(1,m))]
                rng.shuffle(w)
                old=bad(w); out,steps=repair(w)
                assert bad(out)==0 and Counter(out)==Counter(w) and steps<=old
                trials+=1
    return trials

if __name__=='__main__':
    print('split-coordinate pattern checks:',test_split_equivalence())
    print('literal light/core and coefficient checks:',test_light_transform())
    print('bounded-multiplicity swap-repair trials:',test_repair())
    print('PASS balanced-block diagnostics')
