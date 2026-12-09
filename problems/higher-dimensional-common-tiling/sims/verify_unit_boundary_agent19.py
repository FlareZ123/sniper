#!/usr/bin/env python3
"""Reproduce the exact <=40 planar containment exclusion; requires C++17 and Python 3."""
from itertools import product
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory

D = ((1, 0), (0, 1), (1, 1))
STEPS = D + tuple((-x, -y) for x, y in D)
T = (0, 1)


def add(a, b):
    return (a[0] + b[0], a[1] + b[1])


def sub(a, b):
    return (a[0] - b[0], a[1] - b[1])


def shift(A, d):
    return frozenset(add(p, d) for p in A)


def normalize(A):
    return shift(A, (-min(x for x, y in A), -min(y for x, y in A)))


def matches(A, d):
    remaining = set(A)
    for p in sorted(A, key=lambda p: p[0]*d[0] + p[1]*d[1]):
        if p in remaining:
            q = add(p, d)
            if q not in remaining:
                return False
            remaining.remove(p)
            remaining.remove(q)
    return not remaining


def catalogues():
    expected = {8: (3, 0), 16: (77, 2), 24: (1787, 3),
                32: (64326, 313), 40: (2296851, 1430)}
    C = {}
    with TemporaryDirectory() as td:
        exe = Path(td) / 'unit_catalog'
        src = Path(__file__).with_name('unit_planar_catalog_agent19.cpp')
        run(['g++', '-O3', '-std=c++17', str(src), '-o', str(exe)], check=True)
        for m, (visits, count) in expected.items():
            p = run([str(exe), str(m)], capture_output=True, text=True, check=True)
            assert tuple(map(int, p.stderr.split())) == (m, visits, count)
            words = [tuple(map(int, line.split())) for line in p.stdout.splitlines()]
            C[m] = {frozenset((x, y) for x, r in enumerate(word)
                              for y in range(m//2) if (r >> y) & 1)
                    for word in words}
            assert len(words) == len(C[m]) == count
            for A in C[m]:
                assert len(A) == m and normalize(A) == A
                assert all(matches(A, d) for d in D)
            print('catalogue', m, visits, count, flush=True)
    return C


def contain_component(I, C):
    """Does I contain a translate of a catalogue shape? The anchor test is exhaustive."""
    for m, shapes in C.items():
        if m > len(I):
            continue
        for A in shapes:
            anchor = min(A)
            for p in I:
                d = sub(p, anchor)
                if all(add(q, d) in I for q in A):
                    return True
    return False


def main():
    C = catalogues()
    expected = {16: 2, 24: 3, 32: 329, 40: 1490}
    # Induction in total mass. A connected component of any putative A is enough.
    # In a disconnected U with <=40 points there are exactly two components,
    # and C0 union (C0+T) must cross them, by the already checked smaller U masses.
    for u in (16, 24, 32, 40):
        Us = set(C[u])
        if u >= 32:
            for A, B in product(C[16], C[u-16]):
                offsets = {sub(add(p, d), q) for p in A for q in B for d in STEPS}
                for off in offsets:
                    BB = shift(B, off)
                    if not A & BB:
                        Us.add(normalize(A | BB))
        assert len(Us) == expected[u]
        for U in Us:
            assert len(U) == u and all(matches(U, d) for d in D)
            I = U & shift(U, (0, -1))
            assert not contain_component(I, C), (u, U)
        print('containment exclusion', u, 'candidate shapes', len(Us), 'PASS', flush=True)
    print('PASS: every nonempty planar A with A and A+T contained in a planar U has |U| >= 48.')


if __name__ == '__main__':
    main()
