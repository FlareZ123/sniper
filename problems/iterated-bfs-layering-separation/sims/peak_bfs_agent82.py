#!/usr/bin/env python3
"""Finite diagnostics only for peak-label and parity-spoke companion."""
from collections import deque


def construct(k, lengths, m, parity):
    if k == 1:
        return [{1}, {0, 2}, {1}], [0, 1, 0], [0, 0, 0], [], []
    core, col, lab, _, old_paths = construct(k-1, lengths, m, parity)
    L = lengths[k]
    g, colors, labels, branches, paths = [set()], [0], [0], [], []
    for _ in range(k):
        start = len(g)
        n = len(core)
        J = list(range(start, start+n))
        g += [{start+w for w in A} for A in core]
        colors += col
        labels += lab if L >= 2*m else [0]*n
        branch = set(J)
        branch_paths = []
        for v in J:
            length = L + (colors[v] if parity else 0)
            if L >= 2*m:
                d = labels[v]
                word = list(range(m+1)) + [m]*(length-2*m+d) + list(range(m-1,d-1,-1))
            else:
                word = [0]*(length+1)
            assert len(word) == length+1 and word[0] == 0 and word[-1] == labels[v]
            P = [0]
            for i in range(1, length):
                P.append(len(g)); g.append(set()); colors.append(i%2); labels.append(word[i]); branch.add(P[-1])
            P.append(v)
            for u, w in zip(P, P[1:]): g[u].add(w); g[w].add(u)
            branch_paths.append(P); paths.append((L,P))
        branches.append((branch, J, branch_paths))
        paths += [(a,[start+x for x in P]) for a,P in old_paths]
    return g, colors, labels, branches, paths


def dists(g,r,skip=-1):
    d={r:0}; q=deque([r])
    while q:
        v=q.popleft()
        for w in g[v]:
            if w != skip and w not in d: d[w]=d[v]+1; q.append(w)
    return d


def components(g, S):
    unseen=set(S)
    while unseen:
        r=unseen.pop(); C={r}; q=[r]
        while q:
            for w in g[q.pop()] & unseen:
                unseen.remove(w); C.add(w); q.append(w)
        yield C


def run():
    graphs=windows=paths_tested=roots=deletions=0
    for parity in (False,True):
        for lengths in ({2:4,3:4},{2:4,3:6},{2:6,3:8}):
            for k in (2,3):
                for m in (1,2,3,4):
                    g,c,l,branches,paths=construct(k,lengths,m,parity)
                    graphs+=1
                    assert len(dists(g,0))==len(g)
                    assert all(abs(l[u]-l[v])<=1 for u,A in enumerate(g) for v in A)
                    if parity: assert all(c[u]!=c[v] for u,A in enumerate(g) for v in A)
                    for i in range(m+1):
                        S={v for v,a in enumerate(l) if i<=a<i+m}
                        if all(lengths[j]>=2*m for j in range(2,k+1)):
                            for C in components(g,S): assert sum(len(g[v]&C) for v in C)==2*(len(C)-1)
                        for L,P in paths:
                            if L>=2*m:
                                assert not set(P)<=S; paths_tested+=1
                        windows+=1
                    # Root outside every clean top branch: all core vertices
                    # in one/two layers, no complete spoke to hub in that window.
                    for r in range(len(g)):
                        D=dists(g,r)
                        for B,J,P in branches:
                            if r in B: continue
                            a=D[0]+lengths[k]
                            assert all(D[v]==a+(c[v] if parity else 0) for v in J)
                            S={v for v in D if a<=D[v]<a+(2 if parity else 1)}
                            assert 0 not in S and set(J)<=S
                            assert all(not set(Q)<=S for Q in P)
                            roots+=1
                    # A deletion outside a branch keeps its geometry intact.
                    for v in range(1,len(g)):
                        for B,J,P in branches:
                            if v not in B:
                                assert all(w!=v for Q in P for w in Q)
                                deletions+=1
    print('PASS',graphs,'graphs;',windows,'layer windows;',paths_tested,'spoke/window exclusions;',roots,'exterior root/branch tests;',deletions,'deletion/branch tests')


if __name__=='__main__': run()
