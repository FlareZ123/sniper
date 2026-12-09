#!/usr/bin/env python3
"""Finite diagnostics for the Critic's cycle-power deletion theorems."""
import argparse
from itertools import combinations


def adjacent(n, r, a, b):
    return a != b and min((a-b) % n, (b-a) % n) <= r


def check_model(n, r, deleted, branches, expected):
    assert len(branches) == expected, (n, r, deleted, expected, branches)
    used = set()
    for branch in branches:
        assert branch and not (set(branch) & (used | deleted))
        used.update(branch)
        reached = {branch[0]}
        while True:
            new = reached | {v for v in branch if any(adjacent(n, r, u, v) for u in reached)}
            if new == reached:
                break
            reached = new
        assert reached == set(branch)
    for a, b in combinations(branches, 2):
        assert any(adjacent(n, r, u, v) for u in a for v in b), (n, r, deleted, a, b)


def triples(n, r, deleted):
    # Assumes the intact singleton arc [0,r].
    assert not (deleted & set(range(r+1)))
    x = [i for i in range(r+1, n) if i not in deleted]
    m, ell = divmod(len(x), 3)
    j = ell//2
    return [(v,) for v in range(r+1)] + [(x[i], x[m+j+i], x[len(x)-m+i]) for i in range(m)]


def three_deletions(max_r):
    cases = balanced = failures_of_unqualified_formula = 0
    for r in range(1, max_r+1):
        for n in range(3*r+2, 4*r-4):  # n <= 4r+1-6
            N = n-3
            # D_3 permutes all three survivor runs, so sorted triples suffice.
            for a in range(N//3+1):
                for b in range(a, (N-a)//2+1):
                    c = N-a-b
                    T = {c, c+1+a, n-1}
                    assert len(T) == 3
                    if c >= r+1:
                        model = triples(n, r, T)
                        target = (N+2*r+2)//3
                    else:
                        balanced += 1
                        V = [v for v in range(n) if v not in T]
                        assert a >= r-1 and n in (3*r+2, 3*r+3)
                        for i,j in combinations(range(N), 2):
                            assert adjacent(n,r,V[i],V[j]) == adjacent(N,r-1,i,j)
                        model = [tuple(V[i] for i in B) for B in triples(N,r-1,set())]
                        target = (N+2*r)//3
                        failures_of_unqualified_formula += target != (N+2*r+2)//3
                    check_model(n, r, T, model, target)
                    cases += 1
    return cases, balanced, failures_of_unqualified_formula


def boundary(max_r):
    cases = rotations = 0
    for r in range(2, max_r+1):
        n = 3*r+1
        pairs = [(y % n, (y+2*r+1) % n) for y in range(-r,0)]
        assert len({v for B in pairs for v in B}) == 2*r
        for T in [set(), {0}] + [{0,d} for d in range(1,n//2+1)]:
            target = 2*r+1-len(T) + int(len(T)==2 and r in T)
            valid = []
            for s in range(n):
                S = {(s+i)%n for i in range(r+1)}
                if S & T:
                    continue
                translated = [tuple((s+v)%n for v in B) for B in pairs]
                # Necessary equality condition for even deletions, checked
                # independently over all intact singleton arcs.
                valid.append([(v,) for v in sorted(S)] + [B for B in translated if not (set(B)&T)])
                if len(T)==2:
                    assert (all(len(set(B)&T) in (0,2) for B in translated)
                            == (len(valid[-1])==2*r))
                rotations += 1
            model = max(valid,key=len)
            assert len(model)==target
            check_model(n,r,T,model,target)
            cases += 1
    return cases, rotations


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--max-r',type=int,default=20)
    p.add_argument('--boundary-max-r',type=int,default=35)
    a = p.parse_args()
    print('three-deletion (models, balanced, naive-formula failures):',three_deletions(a.max_r))
    print('boundary (models, intact-arc checks):',boundary(a.boundary_max_r))
