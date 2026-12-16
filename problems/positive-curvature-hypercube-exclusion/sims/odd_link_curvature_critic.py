#!/usr/bin/env python3
"""Finite diagnostics for the analytic signed-link obstruction (no proof premise)."""
from itertools import product


def inv(x, p):
    return pow(x % p, -1, p)


def orbit(v, p):
    v = tuple(x % p for x in v)
    return min(v, tuple(-x % p for x in v))


def dot(v, w, p):
    return sum(a*b for a, b in zip(v, w)) % p


def det(v, w, p):
    return (v[0]*w[1] - v[1]*w[0]) % p


def run(p):
    u, v, lij = (1, 0), (0, 1), (1, 1)
    signs = {1, p-1}
    squares = {x*x % p for x in range(1, p)}
    trials = witnesses = anchors = 0
    for a, b, s, t in product(range(1, p), range(1, p), (1, -1), (1, -1)):
        w = (a, b)
        lik = (1, (s-a)*inv(b, p) % p)
        ljk = ((t-b)*inv(a, p) % p, 1)
        if len({orbit(l, p) for l in (lij, lik, ljk)}) != 3:
            continue
        trials += 1
        c = (a+b) % p
        x = 2*a*inv(c-t, p) % p
        y = 2*b*inv(c-s, p) % p
        z = (x, y)
        actual = (x+y) % p == 1 and orbit(z, p) not in {orbit(h, p) for h in (u,v,w)}
        brute = [h for i in range(p) if (h := (i, (1-i) % p)) and
                 orbit(h,p) not in {orbit(g,p) for g in (u,v,w)} and
                 all(dot(h,l,p) in signs for l in (lij,lik,ljk))]
        assert brute == ([z] if actual else [])
        if not actual:
            continue
        witnesses += 1
        assert s*t == -1
        # Switch to an all-negative triangle. If s=+1, negate w;
        # always negate v to make its sign on ij negative.
        A, B = (-s*a) % p, (s*b) % p
        d = (A-B) % p
        assert (d*d + 2*(A+B) + 1) % p == 0
        assert A == -(d-1)**2 * inv(4,p) % p
        assert B == -(d+1)**2 * inv(4,p) % p
        if p % 4 == 3:
            assert A not in squares and B not in squares
    # Verify the anchor parameter identity on all independent pairs.
    for r, s in product(range(p), repeat=2):
        if r in (0,p-1) or s in (0,p-1) or r == s:
            continue
        wr = (-r*r % p, -(r+1)**2 % p)
        ws = (-s*s % p, -(s+1)**2 % p)
        if not det(wr,ws,p):
            continue
        B = ws[1]*inv(wr[1],p) % p
        A = (ws[0]-B*wr[0]) % p
        assert ((A-B)**2+2*(A+B)+1) % p == (4*B*((r-s)**2+1)) % p
        anchors += 1
    return trials,witnesses,anchors


if __name__ == '__main__':
    total = [0,0,0]
    for p in (3,5,7,11,13,17,19,23,31,37,43):
        c = run(p)
        total = [x+y for x,y in zip(total,c)]
        print(p, *c)
    print('TOTAL normalized triples, actual witnesses, independent anchor pairs:', *total, 'PASS')
