#!/usr/bin/env python3
"""Exhaustive small-grid certificate for the exact unrestricted grid-path theorem.
Only Python's standard library is needed. A surviving s-t path is unique iff
each of its edges individually disconnects s from t when removed.
"""
from itertools import combinations


def unique_path(n, deleted):
    deleted = set(deleted)
    s, t = (0, 0), (n-1, n-1)

    def bfs(skip=None):
        pred = {s: None}
        queue = [s]
        for x, y in queue:
            if (x, y) == t:
                break
            for z in [(x+1,y),(x-1,y),(x,y+1),(x,y-1)]:
                if not (0 <= z[0] < n and 0 <= z[1] < n):
                    continue
                if z in deleted or z in pred:
                    continue
                if skip and ((x,y),z) in skip:
                    continue
                pred[z] = (x,y)
                queue.append(z)
        return pred

    path = bfs()
    if t not in path:
        return False
    v = t
    while path[v] is not None:
        u = path[v]
        if t in bfs({(u,v),(v,u)}):
            return False
        v = u
    return True


def verify():
    expected = {2: [0,2], 3: [0,0,8], 4: [0,0,0,0,52]}
    for n, counts in expected.items():
        vertices = [(x,y) for x in range(n) for y in range(n)
                    if (x,y) not in [(0,0),(n-1,n-1)]]
        actual = []
        for k in range(len(counts)):
            actual.append(sum(unique_path(n, R)
                              for R in combinations(vertices, k)))
        assert actual == counts, (n, actual, counts)
        print(n, actual)


if __name__ == "__main__":
    verify()
