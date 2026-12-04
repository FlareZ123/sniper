#!/usr/bin/env python3
"""Finite diagnostics for the near-neighbour/rich-kernel rank theorem.
The proof in the companion manuscript is analytic; none of these tests is a
premise. Python >=3.9, standard library only.
"""
from collections import defaultdict
from itertools import combinations
from math import comb
import random


def params(k, ell):
    b, r = divmod(k, ell)
    h = max(k, 4*ell*ell-2*ell+1)
    c = k*h//ell + 1
    return b, r, h, c


def rank_mod(rows, p=1000003):
    a = [[x % p for x in row] for row in rows]
    nr = len(a)
    nc = len(a[0]) if a else 0
    i = 0
    for j in range(nc):
        q = next((q for q in range(i, nr) if a[q][j]), None)
        if q is None:
            continue
        a[i], a[q] = a[q], a[i]
        v = pow(a[i][j], -1, p)
        a[i] = [(x*v) % p for x in a[i]]
        for q in range(i+1, nr):
            v = a[q][j]
            if v:
                a[q] = [(x-v*y) % p for x, y in zip(a[q], a[i])]
        i += 1
        if i == nr:
            break
    return i


def check(F, ell, check_rank=True):
    F = list(dict.fromkeys(map(frozenset, F)))
    if not F:
        return (0, 0, 0, 0)
    k = len(F[0])
    b, r, h, c = params(k, ell)
    assert b >= 1 and all(len(A) == k for A in F)
    N = len(F)
    ground = sorted(set.union(*(set(A) for A in F)))
    classes = defaultdict(set)
    for x in ground:
        classes[tuple(i for i,A in enumerate(F) if x in A)].add(x)
    atoms = set(frozenset(T) for T in classes.values() if len(T) == ell)
    residual = set(ground).difference(*(set(T) for T in atoms))
    near = [[] for _ in F]
    core_members = defaultdict(set)
    for i, j in combinations(range(N), 2):
        C = F[i] & F[j]
        assert len(C) % ell == r
        if len(C) == k-ell:
            near[i].append((j,C))
            near[j].append((i,C))
            core_members[C].update((i,j))
    rich = {C for C, I in core_members.items() if len(I) > h}
    rich_at = [set() for _ in F]
    for C in rich:
        for i in core_members[C]:
            rich_at[i].add(C)
            assert F[i]-C in atoms
        assert all(len(C & A) % ell == r for A in F)
    bad = [set(j for j,C in L if C not in rich) for L in near]
    assert all(len(L) < c for L in bad)
    full_core = set.intersection(*(set(A) for A in F))
    if r and len(full_core) < r:
        assert all(len(L) < b for L in rich_at)
    if not r:
        for i,A in enumerate(F):
            if A & residual:
                assert len(A & residual) >= 2*ell
                assert len(rich_at[i]) <= b-2
    checks = 0
    def independent_colour(I, s, x=None):
        nonlocal checks
        colours = {}
        for i in I:
            forbidden = {colours[j] for j in bad[i] if j in colours}
            colours[i] = next(j for j in range(c) if j not in forbidden)
        groups = defaultdict(list)
        for i, v in colours.items():
            groups[v].append(i)
        n = len(ground)-(x is not None)
        for J in groups.values():
            assert len(J) <= comb(n,s)
            for i in J:
                hs = {C for C in rich_at[i] if x is None or x in C}
                assert len(hs) < s+1
                for j in J:
                    if i != j:
                        ht = {C for C in rich_at[j] if x is None or x in C}
                        assert len(hs & ht) == int(len(F[i]&F[j]) == k-ell)
            if check_rank and len(J) <= 45:
                rows = [[s+1 if i==j else int(len(F[i]&F[j]) == k-ell) for j in J] for i in J]
                # Modular rank can be smaller than real rank at a bad prime;
                # for these particular small diagnostic examples it is full.
                assert rank_mod(rows) == len(J)
                checks += 1
    if r and len(full_core) < r:
        independent_colour(range(N), b-1)
    if not r and b >= 2:
        for x in residual:
            I = [i for i,A in enumerate(F) if x in A]
            independent_colour(I, b-2, x)
    return (N, len(rich), sum(map(len,bad))//2, checks)


def blocks(ell, b, m, r=0):
    return [frozenset(range(r)) | frozenset(x for j in I for x in range(r+j*ell,r+(j+1)*ell)) for I in combinations(range(m),b)]


def plane(q):
    # Prime q: projective plane PG(2,q), affine lines plus infinity line.
    P = [frozenset(x*q+(a*x+b)%q for x in range(q)) | {q*q+a} for a in range(q) for b in range(q)]
    P += [frozenset(x*q+y for y in range(q)) | {q*q+q} for x in range(q)]
    P += [frozenset(range(q*q,q*q+q+1))]
    return P


def test():
    rng = random.Random(231204)
    totals = [0]*4
    families = 0
    def add(F, ell, rank=True):
        nonlocal families
        out = check(F,ell,rank)
        families += 1
        for i,x in enumerate(out):
            totals[i] += x
    # Full/partial atomic systems, including many actual rich kernels.
    for ell,b,m in [(2,2,18),(3,2,35),(2,3,17),(2,4,8),(3,3,8)]:
        for r in range(ell):
            F = blocks(ell,b,m,r)
            add(F,ell,False)
            add(rng.sample(F, min(70,len(F))),ell)
    # Non-atomic, projective plane line products, with and without common residue points.
    for ell in (2,3,5):
        P = plane(ell)
        v = ell*ell+ell+1
        for r in (1,ell-1):
            P2 = [A | frozenset(range(v,v+r-1)) for A in P]
            for a in (0,1,2):
                Q = blocks(ell,a,5)
                F = [A | frozenset(x+v+r-1 for x in B) for A in P2 for B in Q]
                add(F,ell,False)
                add(rng.sample(F,min(50,len(F))),ell)
    # Fano line complements (weight 4, intersection 2), optionally add blocks.
    H = [frozenset(range(7))-A for A in plane(2)]
    for b in (2,3,4):
        Q=blocks(2,b-2,6)
        add([A | frozenset(x+7 for x in B) for A in H for B in Q],2)
    # Random greedy modular cliques among all small k-sets.
    for n in range(5,11):
        for ell in range(2,min(5,n)+1):
            for k in range(ell,n):
                U = list(map(frozenset,combinations(range(n),k)))
                for _ in range(4):
                    rng.shuffle(U)
                    F=[]
                    for A in U:
                        if all(len(A&B)%ell == k%ell for B in F):
                            F.append(A)
                    add(F,ell)
    # Check the elementary uniform simplification for all k<=1000.
    inequalities=0
    for k in range(2,1001):
        for ell in range(2,k+1):
            b,r,h,c=params(k,ell)
            T=r+max(2*b*k,4*c*b*ell**b,2*c*b*(b-1)*ell**(b-1))
            assert T <= 10*k**4*ell**b
            inequalities+=1
    print('PASS',families,'families;',totals[0],'member incidences;',totals[1],'rich kernels;',totals[2],'bad edges;',totals[3],'rank checks;',inequalities,'threshold simplifications')

if __name__ == '__main__':
    test()
