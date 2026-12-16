#!/usr/bin/env python3
"""Literal independent finite checks of the PES/URM four-cycle compiler.

No theorem-based pruning of the edge-set search. A BFS visits initial endpoint
sets in nondecreasing number of selected edges. URM is computed by exhaustive
matching enumeration and counting perfect matchings on the endpoints.
"""
from itertools import product, permutations
from collections import deque


def urm(p, q, rows):
    best = 0
    def visit(i, pairs, used):
        nonlocal best
        if i == p:
            if len(pairs) <= best:
                return
            rr, cc = zip(*pairs)
            count = 0
            for perm in permutations(cc):
                if all(rows[r] >> c & 1 for r, c in zip(rr, perm)):
                    count += 1
                    if count == 2:
                        break
            if count == 1:
                best = len(pairs)
            return
        visit(i+1, pairs, used)
        for c in range(q):
            if rows[i] >> c & 1 and not (used >> c & 1):
                visit(i+1, pairs+[(i,c)], used | (1 << c))
    visit(0, [], 0)
    return best


def compile_graph(p,q,rows):
    # Each left actor is one corner of its own private 4-cycle.
    edges = []
    for i in range(p):
        v = 4*i
        edges += [(v,v+1),(v+1,v+2),(v+2,v+3),(v+3,v)]
        for j in range(q):
            if rows[i] >> j & 1:
                edges += [(v,4*p+2*j),(v,4*p+2*j+1)]
    return 4*p+2*q,edges


def exact_pes(n,edges):
    nbr = [0]*n
    for u,v in edges:
        nbr[u] |= 1<<v
        nbr[v] |= 1<<u
    full = (1<<n)-1
    emasks = [1<<u | 1<<v for u,v in edges]
    def succeeds(b):
        while b != full:
            w = full ^ b
            add = 0
            for i in range(n):
                if b >> i & 1:
                    s = nbr[i] & w
                    if s and not (s & (s-1)):
                        add |= s
            if not add:
                return False
            b |= add
        return True
    todo=deque([(0,0)])
    seen={0}
    while todo:
        b,d=todo.popleft()
        if succeeds(b):
            return d
        for m in emasks:
            z=b|m
            if z not in seen:
                seen.add(z)
                todo.append((z,d+1))
    return None


def main():
    count=0
    for p,q in [(0,0),(1,0),(2,0),(3,0),(1,1),(1,2),(1,3),(2,1),(2,2),(2,3),(3,1)]:
        for rows in product(range(1<<q), repeat=p):
            seen=0
            for row in rows:
                seen |= row
            if seen != (1<<q)-1:
                continue # isolated right vertex would make PES infeasible
            n,edges=compile_graph(p,q,rows)
            expected=p+2*q-urm(p,q,rows)
            actual=exact_pes(n,edges)
            assert actual == expected, (p,q,rows,expected,actual)
            count+=1
    print(f'PASS: {count} labelled bipartite input matrices, literal PES BFS and independent exhaustive URM')

if __name__ == '__main__':
    main()
