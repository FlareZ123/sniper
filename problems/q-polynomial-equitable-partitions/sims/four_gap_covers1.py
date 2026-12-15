"""Exact independent finite set census for the four-gap two-Z one-J gate.
Necessary conditions only; the graph/Fourier bridge is analytic."""
from itertools import combinations
from collections import Counter

omega = frozenset("abyzfg")
Z, Y, S = frozenset("ab"), frozenset("yz"), frozenset("abyz")
a = frozenset("a")
masks = [frozenset(c) for k in (1, 2, 3) for c in combinations(sorted(omega), k)]

def private(triple):
    return [triple[i] - (triple[(i+1)%3] | triple[(i+2)%3]) for i in range(3)]

def admissible_private(I):
    return bool(I & S) and (len(I) != 1 or I == a) and (
        len(I) != 2 or bool(I & Z) or I == Y)

def minimal_cover(t):
    return frozenset.union(*t) == omega and all(u | v != omega for u,v in combinations(t,2))

def admissible(F,G):
    for H,K in ((F,G),(G,F)):
        if any(u | v == omega for u,v in combinations(H,2)):
            return False
        shared = [u for u in H if any(u <= v for v in K)]
        if any(len(u | v) >= 5 for u,v in combinations(shared,2)):
            return False
        for t in combinations(H,3):
            if not minimal_cover(t):
                continue
            P = private(t)
            if not all(admissible_private(I) for I in P):
                return False
            opp = [any(I <= v for v in K) for I in P]
            if all(opp) or any(sh and not I & Z for I,sh in zip(P,opp)):
                return False
    return True

seeds = []
for t in combinations(masks,3):
    if not minimal_cover(t):
        continue
    P = private(t)
    if not all(admissible_private(I) for I in P):
        continue
    for i,I in enumerate(P):
        if I & Z:
            continue
        j,k = [x for x in range(3) if x != i]
        if not (P[j] & Z and P[k] & Z):
            continue
        if not P[j] & a:
            j,k=k,j
        assert P[j] & a and P[k] & frozenset("b")
        seeds.append((t[i],t[j],t[k],I,P[j],P[k]))
assert len(seeds) == 15

pairs=[]
for s,t in combinations(seeds,2):
    R,M,N,*_ = s
    r,m,n,*_ = t
    common={M,N,m,n}
    F,G=common|{R},common|{r}
    if not admissible(F,G):
        continue
    assert M == m == a
    assert private((R,M,N))[1] == private((r,m,n))[1] == a
    # Every actual a,b first mask would already contradict a gate in the
    # minimal combined families.
    for U in masks:
        if Z <= U:
            assert not admissible(F|{U},G)
            assert not admissible(F,G|{U})
    pairs.append((s,t))
assert len(pairs)==12

def key(s):
    return tuple("".join(sorted(x)) for x in s)

def transform(s,sy,sf):
    d=dict(zip("abyzfg","ab"+("zy" if sy else "yz")+("gf" if sf else "fg")))
    return tuple(frozenset(d[c] for c in x) for x in s)

def canonical(s,t):
    return min(tuple(sorted((key(transform(s,sy,sf)),key(transform(t,sy,sf)))))
               for sy in (False,True) for sf in (False,True))
orbits={canonical(s,t) for s,t in pairs}
assert len(orbits)==5
classes=Counter(sum(Y <= v[0] for v in (s,t)) for s,t in pairs)
assert classes=={0:1,1:10,2:1},classes
for orb in sorted(orbits):
    print(orb)
print("PASS: 15 seeds, 12 paired seeds, five orbits; a is double singleton-private, no a,b first mask.")
