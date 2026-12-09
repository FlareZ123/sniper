#!/usr/bin/env python3
"""Exact small planar catalogues and unit-seed boundary-slice exclusions."""
from functools import lru_cache


def catalogue(mass):
    n = mass // 2
    top = 1 << (n - 1)
    results = set()
    visits = 0

    @lru_cache(maxsize=16384)
    def rows(must, ban, cap):
        if must & ban:
            return ()
        out = []
        def fill(i, r, left):
            if i == n:
                if r:
                    out.append(r)
                return
            if not (must >> i) & 1:
                fill(i + 1, r, left)
            if i + 1 < n and left >= 2 and not (ban & (3 << i)):
                fill(i + 2, r | (3 << i), left - 2)
        fill(0, 0, cap)
        return tuple(out)

    def walk(a, b, remaining, used, path):
        nonlocal visits
        visits += 1
        if path and not (a or b):
            if remaining == 0 and used & 1:
                results.add(tuple(path))
            return
        if remaining <= 0:
            return
        must, ban = a | b, top & ~b
        for r in rows(must, ban, remaining):
            nr = remaining - r.bit_count()
            aa, bb = r ^ a, (r ^ b) << 1
            if (aa | bb).bit_count() > nr:
                continue
            walk(aa, bb, nr, used | r, path + [r])

    walk(0, 0, mass, 0, [])
    sets = {frozenset((x, y) for x, r in enumerate(path)
                      for y in range(n) if (r >> y) & 1)
            for path in results}
    print(f"mass={mass}, visits={visits}, catalogue={len(sets)}")
    return sets


def shift(A, dx, dy):
    return frozenset((x + dx, y + dy) for x, y in A)


def placements(A, p):
    for q in A:
        yield shift(A, p[0] - q[0], p[1] - q[1])


def contains_connected(P, shapes):
    p = min(P)
    return any(P <= T for A in shapes for T in placements(A, p))


def contains_two_minimal(P, shapes):
    assert len(P) > 16
    p = min(P)
    for A in shapes:
        for T in placements(A, p):
            q = min(P - T)
            for B in shapes:
                for U in placements(B, q):
                    if not T & U and P <= T | U:
                        return True
    return False


def matches(A, v):
    R = set(A)
    for p in sorted(A, key=lambda p: sum(a*b for a,b in zip(p,v))):
        if p in R:
            q = (p[0] + v[0], p[1] + v[1])
            if q not in R:
                return False
            R.remove(p)
            R.remove(q)
    return not R


def main():
    C = {m: catalogue(m) for m in (8, 16, 24, 32)}
    assert [len(C[m]) for m in (8, 16, 24, 32)] == [0, 2, 3, 313]
    for m, Aset in C.items():
        assert all(len(A) == m and all(matches(A, v) for v in [(1,0),(0,1),(1,1)]) for A in Aset)
    tests = 0
    for a in (16, 24):
        for A in C[a]:
            P = A | shift(A, 0, 1)
            assert len(P) > a
            for u in (24, 32):
                if u <= a:
                    continue
                assert not contains_connected(P, C[u]), (a,u,A)
                if u == 32:
                    assert not contains_two_minimal(P, C[16]), (a,u,A)
                tests += 1
    assert tests == 7
    print(f"{tests} extremal slice tests PASS (all connected and 16+16 cases)")


if __name__ == '__main__':
    main()
