#!/usr/bin/env python3
"""Independent exact-mask diagnostic for the two-car classification."""
from itertools import combinations, combinations_with_replacement
from collections import Counter

def mask(w, slots):
    slots = list(slots)
    m = 0
    for i, x in enumerate(w):
        p = next((j for j, s in enumerate(slots) if s >= x), None)
        if p is not None:
            if slots[p] == x:
                m |= 1 << i
            slots.pop(p)
    return m

def rev(x):
    return ((x & 1) << 1) | ((x & 2) >> 1)

def predicted(u, B):
    r, M, L = len(B), u[-1], u[-2]
    s = len(set(u))
    if s == len(u):
        return max(B) <= L
    if L == M:
        return r == 1 and M == 1
    g, e, f = M-L, r-s, M-r
    t = sum(c == 1 for c in Counter(u).values())
    prev = D = 0
    for a, c in sorted(Counter(u).items()):
        if a <= L and c == 1:
            D += a-prev
        prev = a
    A = set(range(1, M+1))-set(B)
    return (max(A, default=0) == D
            and g*(g-1) == e*M+D
            and g+(e+1)*f == e*s+t)

def main():
    cases = affirm = 0
    for r in range(1, 7):
        for M in range(r, 9):
            for u0 in combinations_with_replacement(range(1, M+1), r):
                u = tuple(u0)+(M,)
                L = u[-2]
                W = [(x,y) for x in range(1,M+1) for y in range(1,M+1)
                     if min(x,y) <= L]
                F = Counter(mask(w,u) for w in W)
                for B in combinations(range(1,M+1),r):
                    A = [a for a in range(1,M+1) if a not in B]
                    G = Counter(3^rev(mask(w,A)) for w in W)
                    p = predicted(u,B)
                    assert (F == G) == p, (u,B,F,G,p)
                    cases += 1
                    affirm += p
    assert (cases,affirm) == (156961,3239), (cases,affirm)
    print(cases,affirm,"PASS")
    # Explicit family: check literal equality for g=2,...,8.
    for g in range(2,9):
        f = g*(g-1)//2
        r = f+g+1
        L = 2*f+1
        M = L+g
        u = (1,)+tuple(range(1,r-1))+(L,M)
        A = set(range(1,f))|{2*f}
        B = tuple(a for a in range(1,M+1) if a not in A)
        assert len(u)==r+1 and len(B)==r
        W = [(x,y) for x in range(1,M+1) for y in range(1,M+1)
             if min(x,y)<=L]
        assert Counter(mask(w,u) for w in W)==Counter(3^rev(mask(w,sorted(A))) for w in W)
        assert predicted(u,B)
    print("7 explicit nonconsecutive families PASS")
if __name__ == "__main__":
    main()
