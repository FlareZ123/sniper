#!/usr/bin/env python3
"""Exhaustive corroboration of A74's two-label theorem; no proof cutoff."""
import functools
import itertools

def zquot(l, labels, adj):
    n = l + len(labels)
    closed = [0]*n
    allowed = [0]*n
    for i in range(l):
        closed[i] = allowed[i] = (1 << i) | sum(
            1 << (l+j) for j,e in enumerate(labels) if i in e)
    for j,e in enumerate(labels):
        allowed[l+j] = sum(1 << i for i in e) | (adj[j] << l)
        closed[l+j] = allowed[l+j] | (1 << (l+j))
    @functools.lru_cache(None)
    def visit(covered):
        return max((1 + visit(covered | closed[r]) for r in range(n)
                    if allowed[r] & ~covered), default=0)
    return visit(0)

def pairs_ok(labels, adj):
    m = len(labels)
    for a,b in itertools.combinations(range(m), 2):
        if labels[a] != labels[b]:
            if bool(adj[a] & (1 << b)) != bool(set(labels[a]) & set(labels[b])):
                return False
    for a,b,c,d in itertools.permutations(range(m), 4):
        if not (labels[a] == labels[b] == labels[c] == labels[d]):
            continue
        if (not(adj[a] & (1 << c)) and not(adj[b] & (1 << c))
                and not(adj[a] & (1 << d)) and adj[b] & (1 << d)):
            return False
    return True

def census(l, maxm):
    cnt = eq = 0
    E = list(itertools.combinations(range(l), 2))
    for m in range(maxm+1):
        ps = list(itertools.combinations(range(m), 2))
        for labels in itertools.combinations_with_replacement(E, m):
            for mask in range(1 << len(ps)):
                adj = [0]*m
                for j,(a,b) in enumerate(ps):
                    if mask >> j & 1:
                        adj[a] |= 1 << b
                        adj[b] |= 1 << a
                ok = pairs_ok(labels, adj)
                actual = zquot(l, labels, adj) == l
                assert ok == actual, (l, labels, adj, ok, actual)
                cnt += 1
                eq += ok
    return cnt,eq

if __name__ == "__main__":
    assert census(2,5) == (1100,208)
    assert census(3,5) == (22560,1040)
    print("PASS 23660 cases, 1248 equalities")
