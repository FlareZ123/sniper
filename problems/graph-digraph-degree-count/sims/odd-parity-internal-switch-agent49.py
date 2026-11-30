#!/usr/bin/env python3
"""Exact finite checks for the odd-parity internal/internal 2-switch lemma."""
from itertools import permutations

def balanced(E, n):
    out = [0] * n
    inn = [0] * n
    for u, v in E:
        out[u] += 1
        inn[v] += 1
    return out == inn and sum(out) % 2 == 0 and out

def cross_degrees(E, C, H, n):
    return {
        v: sum((u == v and w in H) or (w == v and u in H)
               for u, w in E)
        for v in range(n)
    }

def internal_switch(E, C, H):
    for u, v in E:
        if u not in C or v not in C:
            continue
        for x, y in E:
            if x in H and y in H and (u, y) not in E and (x, v) not in E:
                return (u, v, x, y)
    return None

def exhaustive_n5():
    n = 5
    C, H = set(range(3)), set(range(3, 5))
    arcs = [(u, v) for u in range(n) for v in range(n) if u != v]
    checked = 0
    eligible = 0
    for mask in range(1 << len(arcs)):
        E = {arcs[k] for k in range(len(arcs)) if (mask >> k) & 1}
        d = balanced(E, n)
        if not d or any(d[v] > 2 for v in C):
            continue
        m_c = sum(u in C and v in C for u, v in E)
        if m_c % 2 == 0:
            continue
        b = cross_degrees(E, C, H, n)
        if any(b[v] % 2 for v in C):
            continue
        eligible += 1
        assert internal_switch(E, C, H) is not None, (sorted(E), d, b)
        checked += 1
    return eligible, checked

def derangements(n):
    return [p for p in permutations(range(n)) if all(p[i] != i for i in range(n))]

def exhaustive_2regular_n6():
    n = 6
    C, H = set(range(3)), set(range(3, 6))
    ps = derangements(n)
    eligible = 0
    for p in ps:
        A = {(i, p[i]) for i in range(n)}
        for q in ps:
            B = {(i, q[i]) for i in range(n)}
            if A & B:
                continue
            E = A | B
            m_c = sum(u in C and v in C for u, v in E)
            if m_c % 2 == 0:
                continue
            b = cross_degrees(E, C, H, n)
            if any(b[v] % 2 for v in range(n)):
                continue
            eligible += 1
            assert internal_switch(E, C, H) is not None, (sorted(E), b)
    return len(ps), eligible

def cross_switch(E, C, H):
    for u, x in E:
        if u not in C or x not in H:
            continue
        for y, v in E:
            if y in H and v in C and u != v and x != y:
                if (u, v) not in E and (y, x) not in E:
                    return (u, x, y, v)
    return None

def example():
    # Two directed triangles joined by reciprocal matching arcs.
    E = {(0, 1), (1, 2), (2, 0),
         (3, 4), (4, 5), (5, 3),
         (0, 3), (3, 0), (1, 4), (4, 1), (2, 5), (5, 2)}
    C, H = set(range(3)), set(range(3, 6))
    assert balanced(E, 6) == [2] * 6
    assert cross_switch(E, C, H) is None
    sw = internal_switch(E, C, H)
    assert sw == (0, 1, 3, 4)
    u, v, x, y = sw
    E2 = (E - {(u, v), (x, y)}) | {(u, y), (x, v)}
    assert balanced(E2, 6) == [2] * 6
    assert sum(a in C and b in C for a, b in E2) == 2
    assert sum(a in H and b in H for a, b in E2) == 2
    return sorted(E), sw

if __name__ == "__main__":
    print("n=5 exhaustive:", exhaustive_n5())
    print("n=6 derangements:", exhaustive_2regular_n6())
    print("cross-switch obstruction / internal repair:", example())
