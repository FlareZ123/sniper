#!/usr/bin/env python3
"""Finite path checks for the all-order common-bad anchor lemma.
No bound on G: only a forced P2/P3/P4 union or one exterior path is tested.
"""
from itertools import combinations


def edges(p):
    return {tuple(sorted(e)) for e in zip(p,p[1:])}


def adj(n, E):
    g = [set() for _ in range(n)]
    for i, j in E:
        g[i].add(j); g[j].add(i)
    return g


def has_path(g, s, t, length):
    def dfs(v, seen, left):
        if left == 0:
            return v == t
        if v == t:
            return False
        return any(dfs(u, seen | {u}, left-1) for u in g[v]-seen)
    return dfs(s, {s}, length)


def admissible(n, E, a, b):
    g = adj(n,E)
    return (1 not in g[0] and g[0]&g[1] == {2,3}
            and not has_path(g,1,a,4) and not has_path(g,0,b,4)
            and all(not has_path(g,u,v,5) for u,v in E))


def extend_paths(n, L):
    # all overlap patterns: old labels or next unused label, first-use order
    def rec(p, nn):
        if len(p) == L:
            yield p+[1], nn
            return
        for i in range(2,nn+1):
            if i not in p:
                yield from rec(p+[i], max(nn,i+1))
    yield from rec([0], n)


def main():
    # x=0,y=1,a=2,b=3,r=4, with fixed two common vertices
    S = {(0,2),(0,3),(1,2),(1,3),(2,3),(2,4),(3,4)}
    common = S-{(2,3),(2,4),(3,4)}
    for marks in ((2,2),(2,3)):
        tested = survived = 0
        for p3,n3 in extend_paths(4,3):
            for p4,n4 in extend_paths(n3,4):
                tested += 1
                F = common | edges(p3) | edges(p4)
                if admissible(n4,F,*marks):
                    survived += 1
                    assert n4 == 5 and F == S, (marks,p3,p4,F)
        assert survived > 0
        print(f"forced-union marks={marks}: {tested} overlap patterns, {survived} admissible, all exact anchor")
        for i,j in combinations(range(5),2):
            for L in range(2,6):
                p = [i]+list(range(5,5+L-1))+[j]
                F = S | edges(p)
                good = admissible(5+L-1,F,*marks)
                tips = {0,1,4}
                expected = (({i,j} == {2,3} and L == 2)
                            or (i in tips and j in tips and L == 5))
                assert good == expected, (marks,i,j,L,good)
        print(f"exterior path table marks={marks}: all 40 pair/length tests pass")
    # A length-four tip-to-hub path can use at most one exterior excursion;
    # the only allowed one has length two between a and b.
    for E,n in ((S,5),(S|{(2,5),(3,5)},6)):
        g=adj(n,E)
        assert all(not has_path(g,t,h,4) for t in (0,1,4) for h in (2,3))
    print("anchor leaf impossibility: all tip-hub four-path tests pass")

if __name__ == '__main__':
    main()
