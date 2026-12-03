#!/usr/bin/env python3
"""Exact finite certificate for the infinite induced-saturation theorem.
Python 3 standard library only; no SAT solver, random search, or tolerance.
"""
from itertools import combinations, combinations_with_replacement, permutations, product

# H mask: lexicographic triples on range(n). A root is the three digits.
# For repeated class d outside R and third class w, the repeat bit is
# n*index(d among nonroots)+w. Triple d,d,d uses w=d.
# Entries: (cross colour, (nonedge root, repeat mask), (edge root, repeat mask)).
CERT = {
    5: {
        0x7: (1, ("023",898), ("012",66)),
        0x1f: (0, ("123",1023), ("012",0)),
        0x57: (0, ("023",0), ("012",0)),
    },
    6: {
        0x7f: (0, ("123",262143), ("012",0)),
        0xff: (0, ("123",0), ("012",0)),
        0x47f: (0, ("345",0), ("012",0)),
        0x4ff: (0, ("124",0), ("012",0)),
        0x67f: (0, ("034",0), ("012",0)),
        0x6af: (0, ("124",0), ("012",0)),
        0x6bf: (0, ("124",0), ("012",0)),
        0xc7f: (0, ("345",0), ("012",0)),
        0xcff: (0, ("125",0), ("012",0)),
        0xd7f: (0, ("034",0), ("012",0)),
        0xd9f: (0, ("135",0), ("012",0)),
        0xdbf: (0, ("135",0), ("012",0)),
        0xfb6: (0, ("012",0), ("013",0)),
        0xfb7: (0, ("125",0), ("012",0)),
        0x1c7f: (0, ("034",229688), ("012",0)),
        0x1ccf: (0, ("035",0), ("012",0)),
        0x1cdf: (0, ("035",0), ("012",0)),
        0x2df3: (0, ("014",0), ("012",0)),
        0x3cf9: (0, ("035",0), ("012",0)),
    },
}

def check(n):
    V = tuple(range(n))
    T = tuple(combinations(V,3))
    I = {t:i for i,t in enumerate(T)}
    full = (1 << len(T))-1
    pair_masks = [(p,sum(1<<i for i,t in enumerate(T) if set(p)<=set(t)))
                  for p in combinations(V,2)]
    def b(h,t): return (h >> I[tuple(sorted(t))]) & 1
    def orbit(h):
        E = [t for t in T if b(h,t)]
        return {sum(1<<I[tuple(sorted(p[v] for v in t))] for t in E)
                for p in permutations(V)}
    def exceptional(h):
        Z = {v for p,m in pair_masks if h&m==0 for v in p}
        U = {v for p,m in pair_masks if h&m==m for v in p}
        return bool(Z and U and n-min(len(Z),len(U))<4)
    reps = set(CERT[n]) | ({0xf} if n==5 else set())
    covered = set()
    orbs = {}
    for h in sorted(reps):
        O = orbit(h); orbs[h] = O
        C = O | {full^x for x in O}
        assert not (C&covered)
        covered.update(C)
    remaining = {h for h in range(1,full) if exceptional(h)}
    assert covered==remaining, (covered-remaining,remaining-covered)
    multisets = embeddings = 0
    for h,(cross,*rows) in CERT[n].items():
        partitions = []
        for p in product(range(3),repeat=n):
            A,B,S = ([v for v in V if p[v]==i] for i in range(3))
            if not A or not B or len(S)>3: continue
            if all(b(h,t)==cross for t in T if 0 in [p[v] for v in t] and 1 in [p[v] for v in t]):
                partitions.append((B,S))
        for t,(root,repeat) in enumerate(rows):
            R = tuple(map(int,root))
            D = tuple(v for v in V if v not in R)
            assert b(h,R)==t and 0<=repeat<1<<(n*len(D))
            hflip = h ^ (1<<I[R])
            def g(triple):
                a,b_,c = sorted(triple)
                if a<b_<c: return b(hflip,(a,b_,c))
                d,w = (a,c) if a==b_ else (b_,a)
                return (repeat>>(n*D.index(d)+w))&1
            for s in combinations_with_replacement(V,n):
                if any(s.count(r)>1 for r in R): continue
                m = sum(g(s[v] for v in t_)<<i for i,t_ in enumerate(T))
                assert m not in orbs[h], (n,h,R,s,m)
                multisets += 1
            for B,S in partitions:
                TS = list(combinations(sorted(B+S),3))
                for rs in permutations(R,len(S)):
                    for ds in product(D,repeat=len(B)):
                        f = dict(zip(S,rs)) | dict(zip(B,ds))
                        assert not all(g(f[v] for v in e)==b(h,e) for e in TS), (n,h,R,B,S,f)
                        embeddings += 1
    if n==5:
        O = orbs[0xf]
        extensions = set()
        for w in product(range(2),repeat=5):
            m = sum((w[i]^w[j])<<a for a,(i,j,k) in enumerate(T))
            assert m not in O
            extensions.update(tuple(w[x] for x in e) for i,e in enumerate(T) if (m^(1<<i)) in O)
        assert extensions==set(product(range(2),repeat=3))
    print(f"n={n}: {len(remaining)} exceptional labelled targets, {len(reps)} classes up to complement and isomorphism; {multisets} gadget multisets, {embeddings} crossing embeddings; PASS")

if __name__ == '__main__':
    check(5)
    check(6)
