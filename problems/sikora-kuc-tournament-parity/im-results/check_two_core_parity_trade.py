#!/usr/bin/env python3
"""Exact local parity-trade diagnostics (no probabilistic certification)."""
from itertools import product


def check(r, s):
    n = r * s
    assert n <= 16
    full = 0
    rooted = {(i, j): 0 for i in range(r) for j in range(s)}
    triples = []
    for bits in product(range(2), repeat=n):
        d = [bits[i*s:(i+1)*s] for i in range(r)]
        # For odd occupancy each base cross contribution equals the one-root
        # contribution; an internal vertex at rank i has indegree i.
        rows = [sum(row) % 2 for row in d]
        cols = [sum(d[i][j] for i in range(r)) % 2 for j in range(s)]
        condition = rows == [i % 2 for i in range(r)] and cols == [j % 2 for j in range(s)]
        # Independent literal orientation/indegree computation, for both base arcs.
        for base in (0, 1):
            indeg = [0] * (r + s)
            for i in range(r):
                for j in range(i+1, r):
                    indeg[j] += 1
            for i in range(s):
                for j in range(i+1, s):
                    indeg[r+j] += 1
            for i in range(r):
                for j in range(s):
                    if base ^ d[i][j]:
                        indeg[r+j] += 1
                    else:
                        indeg[i] += 1
            literal = all(z % 2 == 1-base for z in indeg[:r]) and all(z % 2 == base for z in indeg[r:])
            assert literal == condition
        if not condition:
            continue
        full += 1
        for i,j in rooted:
            if not any(d[i]) and not any(d[k][j] for k in range(r)):
                rooted[i,j] += 1
                if r == s == 3:
                    p = [k for k in (0,2) if k != i][0]
                    q = [k for k in (0,2) if k != j][0]
                    v = (d[1][1],d[1][q],d[p][1],d[p][q])
                    assert v in ((1,0,0,0),(0,1,1,1))
                    triples.append(v)
    compatible = ((r//2) % 2 == (s//2) % 2)
    assert full == (2**((r-1)*(s-1)) if compatible else 0)
    for (i,j), v in rooted.items():
        if r >= 3 and s >= 3:
            predicted = 2**((r-2)*(s-2)) if compatible and i%2 == j%2 == 0 else 0
        else:
            predicted = int(r==s==1)
        assert v == predicted, (r,s,i,j,v,predicted)
    if r == s == 3:
        assert triples.count((1,0,0,0)) == triples.count((0,1,1,1)) == 4
    print(f"{r}x{s}: unrooted={full}, rooted={sum(rooted.values())}, distinct_root_positions={sum(bool(x) for x in rooted.values())}")


def verify_multitrade():
    # Exhaustively test all cross defects on three 3-blocks restricted to
    # non-root (2x2) entries, 12 bits. Each has one required middle-degree flip.
    edges = [(i,j,a,b) for i in range(3) for j in range(i+1,3)
             for a in range(1,3) for b in range(1,3)]
    valid = 0
    for bits in product(range(2),repeat=len(edges)):
        deg = [[0]*3 for _ in range(3)]
        for bit,(i,j,a,b) in zip(bits,edges):
            deg[i][a] ^= bit
            deg[j][b] ^= bit
        ok = all(row == [0,1,0] for row in deg)
        assert not ok
        valid += ok
    print(f"3-block 3+3+3 parity obstruction: {valid} trades among {2**len(edges)} assignments")


if __name__ == '__main__':
    for r,s in [(1,1),(1,3),(1,5),(3,3),(3,5),(5,3)]:
        check(r,s)
    verify_multitrade()
    print('PASS')
