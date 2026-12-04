#!/usr/bin/env python3
"""Exact certificate for the seven-bit simplex-port radius-one lift."""
from itertools import permutations
from collections import defaultdict

C = tuple(sum(((u & i).bit_count() & 1) << (i-1)
              for i in range(1, 8)) for u in range(8))
A = (0, 102)
B = tuple(c for c in C if c not in A)
NONPORTS = set(range(128)) - set(C)
EVEN = (
    (0,1,3,11,15,14,46,38,36,37,101,97,99,107,106,104,108,76,68,70,86,22,18,50,114,112,80,88,89,91,95,127,63,59,57,56,60,28,29,21,85),
    (0,2,34,42,106,74,72,88,92,124,126,127,119,115,114,112,48,49,57,121,105,109,101,37,36,44,12,13,15,11,27,19,23,22,86,70,71,67,65,81,85),
)
ODD = (
    (0,1,17,49,51,35,39,38,36,100,101,109,45,41,40,42,106,98,114,112,120,124,126,127,123,91,75,79,78,76,12,28,30,22,86,84,85),
    (0,2,6,38,36,37,45,41,57,25,17,19,51,50,58,42,106,98,99,97,113,112,120,124,126,127,63,31,30,28,12,76,72,73,75,91,90,82,86,87,85),
    (0,2,66,67,75,107,111,127,95,94,30,14,46,38,54,52,116,100,108,76,72,88,120,121,113,115,51,59,27,25,9,41,45,37,5,21,85),
    (0,8,12,28,30,94,78,110,46,42,58,122,120,88,80,82,66,98,96,100,36,52,54,118,119,115,51,35,39,7,15,11,75,73,77,109,45,61,57,25,17,21,85),
    (0,2,18,82,83,115,51,49,48,56,120,124,126,62,30,31,27,25,9,73,75,74,106,98,96,100,68,76,12,44,45,47,39,7,5,21,85),
)

def check_path(P, a, b, odd):
    assert P[0] == a and P[-1] == b
    S = set(P)
    assert len(S) == len(P) and S <= set(range(128))
    for i, u in enumerate(P):
        for j in range(i+1, len(P)):
            assert ((u ^ P[j]).bit_count() == 1) == (j == i+1)
    assert all(v in S or any(v ^ (1 << i) in S for i in range(7))
               for v in range(128))
    if odd:
        assert set(B) | {a} <= S
    else:
        assert S & set(C) == {a, b}

def route_families():
    ans = defaultdict(set)
    for perm in permutations(range(7)):
        def move(v):
            return sum(((v >> i) & 1) << perm[i] for i in range(7))
        if set(map(move, C)) != set(C):
            continue
        for shift in C:
            f = tuple(move(v) ^ shift for v in range(128))
            for reverse in (False, True):
                a,b = (f[85],f[0]) if reverse else (f[0],f[85])
                if a not in A or b not in B:
                    continue
                for odd, paths in enumerate((EVEN, ODD)):
                    if odd and f[102] != A[1-A.index(a)]:
                        continue
                    for p in paths:
                        q = tuple(f[v] for v in (p[::-1] if reverse else p))
                        ans[a,b,odd].add(q)
    return {k:tuple(sorted(v)) for k,v in ans.items()}

def verify():
    assert len(set(C)) == 8
    assert all((u^v).bit_count() == 4 for u in C for v in C if u != v)
    for odd, paths in enumerate((EVEN, ODD)):
        for p in paths:
            check_path(p, 0, 85, odd)
    F = route_families()
    assert set(F) == {(a,b,q) for a in A for b in B for q in (0,1)}
    for (a,b,q), paths in sorted(F.items()):
        for p in paths:
            check_path(p,a,b,q)
        assert NONPORTS <= set().union(*map(set, paths)), (a,b,q)
        assert len(paths) == (40 if q else 96)
        print(a,b,q,len(paths),'all 120 nonports covered')
    print('PASS: all 24 route families, inducedness, domination, port conditions and coverage')
    return F

def gray_colors(x,m):
    a=(x>>1).bit_count()%2
    p=(x & -x).bit_length()-1
    b=(3*(p%2)+(x>>(p+2)).bit_count())%6 if 0<=p<m-1 else 2
    return A[a],B[b]

def syndrome(x,m):
    h=0
    for i in range(m):
        if x>>i&1:
            h^=1+i%127
    return h

def fiber(x,m,F):
    a,b=gray_colors(x,m)
    q=x.bit_count()%2
    h=syndrome(x,m)
    paths=F[a,b,q]
    path=next((p for p in paths if h in p), paths[0]) if h in NONPORTS else paths[0]
    assert h not in NONPORTS or h in path
    if q:
        return (a,)+tuple(v|128 for v in path)+(b,)
    return path

if __name__ == '__main__':
    verify()
