"""Exact small-instance diagnostic for unequal shared weights.

This is not a finite premise of the asymptotic proof. It compares literal
minimal hitting sets with the complement/mark characterization and checks
all error estimates for a deterministic suite of small random facet systems.
"""
from fractions import Fraction as Q
from itertools import combinations
from random import Random
from math import prod


def subsets(n, k=None):
    if k is None:
        return (frozenset(j for j in range(n) if (b >> j) & 1)
                for b in range(1 << n))
    return map(frozenset, combinations(range(n), k))


def minimal_hitting_sets(n, edges):
    em = [sum(1 << j for j in E) for E in edges]
    out = set()
    for S in range(1 << n):
        if any(not (S & E) for E in em):
            continue
        private = 0
        for E in em:
            h = S & E
            if h & (h - 1) == 0:
                private |= h
        if private == S:
            out.add(frozenset(j for j in range(n) if (S >> j) & 1))
    return out


def weight(T, w):
    return prod((w[j] for j in T), start=Q(1))


def run(n, t, ws, ext, rng):
    m = len(ws)
    rs = [int((1-w)/t) for w in ws]
    r = max(rs)
    assert min(rs) >= 2 and r + 1 <= n and (r+1)*t <= 1
    X = frozenset(range(n))
    D = frozenset(range(n, n+m))
    marked = [(E, n+i) for i,k in enumerate(rs)
              for E in subsets(n,k) if rng.random() < 0.13]
    ridges = set(subsets(n,r))
    U = {R for R in ridges if not any(E <= R for E,j in marked)}
    C = {}
    covered = {j:set() for j in D}
    candidates = list(subsets(n,r+1)); rng.shuffle(candidates)
    for F in candidates:
        marks = [(E,j) for E,j in marked if E <= F]
        if len(marks) != 1:
            continue
        E,j = marks[0]
        H = {F-{v} for v in E}
        assert len(H) == rs[j-n] and H <= U
        if H & covered[j]:
            continue
        # No complete (r+2)-set after adding this facet.
        if any(all((F|{v})-{u} == F or (F|{v})-{u} in C
                   for u in F|{v}) for v in X-F):
            continue
        C[F] = (E,j)
        covered[j] |= H
    assert all(not all(Q0-{u} in C for u in Q0) for Q0 in subsets(n,r+2))
    edges = [E for E in subsets(n,r+1) if E not in C] + [E|{j} for E,j in marked]
    w = [t]*n + list(ws) + ([ext] if ext else [])
    assert all(sum(w[j] for j in E) <= 1 for E in edges)
    # Some random tiny systems have a label absent; retain the exact-overlap
    # statement by skipping those when checking the prescribed harmonic bound.
    old = minimal_hitting_sets(n+m, edges)
    admissible = []
    for R in subsets(n):
        if len(R) > r+1 or (len(R)==r+1 and R not in C):
            continue
        I = frozenset(j for E,j in marked if E <= R)
        admissible.append((X-R)|I)
    predicted = {T for T in admissible if not any(S < T for S in admissible)}
    assert old == predicted
    pure = {X-R for R in U}
    mixed = {(X-F)|{j} for F,(E,j) in C.items()}
    assert pure <= old and mixed <= old and not pure & mixed
    exceptions = old - pure - mixed
    unit = t**(n-r)
    assert all(weight(T,w) <= unit for T in exceptions)
    B = sum((weight(T,w) for T in old if not T & D), Q(0))
    A = sum((weight(T,w) for T in old if T & D), Q(0))
    assert B >= len(U)*unit and B-len(U)*unit <= len(exceptions)*unit
    Atop = sum((ws[j-n]*unit/t for E,j in C.values()), Q(0))
    assert A >= Atop and A-Atop <= len(exceptions)*unit
    new0 = minimal_hitting_sets(n+m, edges+[D])
    assert new0 & old == {T for T in old if T & D}
    genuine = new0-old
    predicted_genuine = {T|{j} for T in old if not T&D for j in D
                         if not any(S < T|{j} for S in old if S&D)}
    assert genuine == predicted_genuine
    for R in U:
        for j in D:
            if R in covered[j]:
                assert (X-R)|{j} not in genuine
    V = sum((weight(T,w) for T in genuine), Q(0))
    assert V <= unit*(sum((len(U-covered[j])*ws[j-n] for j in D),Q(0))
                      + len(exceptions)*sum(ws))
    DF = D|({n+m} if ext else set())
    new = minimal_hitting_sets(len(w), edges+[DF])
    Wnew = sum((weight(T,w) for T in new), Q(0))
    assert Wnew == A+V+ext*B
    shared = {j for E,j in marked}
    e = ext+sum((ws[j-n] for j in D-shared),Q(0))
    L = sum((ws[j-n]/(1-ws[j-n]) for j in shared),Q(0))
    assert Wnew*(1+L) >= (L+e)*(A+B)
    return len(old), len(new), len(C)


def main():
    rng = Random(20261203)
    settings = [(Q(1,5),(Q(2,5),Q(3,5)),Q(0)),
                (Q(1,6),(Q(1,3),Q(1,2)),Q(1,6)),
                (Q(1,7),(Q(2,7),Q(3,7)),Q(1,7)),
                (Q(1,8),(Q(1,4),Q(3,8),Q(1,8)),Q(1,8))]
    totals = [0,0,0]; count = 0
    for t,ws,e in settings:
        r = max(int((1-w)/t) for w in ws)
        for n in range(r+1,r+4):
            for _ in range(10):
                z=run(n,t,ws,e,rng)
                totals=[a+b for a,b in zip(totals,z)]; count+=1
    # Exact attainment for two unequal shared weights summing to one.
    for p in (Q(1,9),Q(2,5),Q(1,2),Q(8,9)):
        q=1-p; w=[p,q,q,p]
        F=[{0,2},{1,3},{2,3}]
        a=minimal_hitting_sets(4,F); b=minimal_hitting_sets(4,F+[{0,1}])
        assert sum((weight(T,w) for T in b),Q(0))/sum((weight(T,w) for T in a),Q(0)) == (p/q+q/p)/(1+p/q+q/p)
    print('PASS',count,'literal unequal-weight facet systems; old/new minima and facets',totals,'; four exact two-color attainment checks')

if __name__ == '__main__':
    main()
