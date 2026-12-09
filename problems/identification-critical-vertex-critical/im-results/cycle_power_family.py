#!/usr/bin/env python3
"""Construct the clique-minor lower-bound certificates for C_n^r - T.
Range: 3r+2 <= n <= 4r+1-2|T|, |T| <= 2.
The upper bound is analytic; no optimization solver or graph library.
"""
from itertools import combinations
import argparse


def adjacent(n, r, x, y):
    d = (x - y) % n
    return x != y and min(d, n-d) <= r


def model(n, r, deleted=()):
    removed = set(deleted)
    t = len(removed)
    assert r >= 1 and t <= 2 and 3*r+2 <= n <= 4*r+1-2*t
    assert all(0 <= x < n for x in removed)
    a = next(a for a in range(n) if all((a+i)%n not in removed for i in range(r+1)))
    outside = [i for i in range(r+1, n) if (a+i)%n not in removed]
    m, ell = divmod(len(outside), 3)
    j = ell//2
    branches = [[i] for i in range(r+1)]
    branches += [[outside[i], outside[m+j+i], outside[len(outside)-m+i]] for i in range(m)]
    return [[(a+x)%n for x in B] for B in branches]


def verify(n, r, deleted, branches):
    t = len(set(deleted))
    assert len(branches) == (n-t+2*r+2)//3
    flat = [x for B in branches for x in B]
    assert len(flat) == len(set(flat))
    assert not set(flat).intersection(deleted)
    assert all(0 <= x < n for x in flat)
    for B in branches:
        assert len(B) in (1,3)
        assert all(adjacent(n,r,x,y) for x,y in zip(B,B[1:]))
    for A,B in combinations(branches,2):
        assert any(adjacent(n,r,x,y) for x in A for y in B)


def run(max_r):
    cnt = 0
    for r in range(1,max_r+1):
        for n in range(3*r+2,4*r+2):
            for deleted in [(), (0,), *((0,d) for d in range(1,n//2+1))]:
                if n+2*len(deleted)>4*r+1:
                    continue
                verify(n,r,deleted,model(n,r,deleted))
                cnt += 1
    print(f"PASS: {cnt} exact clique-minor model checks for 1 <= r <= {max_r}; all n,t in theorem and all deletion types modulo dihedral symmetry")


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--max-r',type=int,default=30)
    run(parser.parse_args().max_r)
