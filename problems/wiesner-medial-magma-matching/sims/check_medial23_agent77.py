#!/usr/bin/env python3
"""Exact order-23 counterexample to MO 513835; standard library only."""
from collections import Counter
from itertools import combinations, product
from hashlib import sha256

ROWS = """31108351800305301545183
11114661616401606240113
11174741840444704841184
01777771702277706277183
84477842882272722245284
36778333843372706247383
56474348866445866545183
11112388882371786221183
86878888807006706875183
01408468002402806240180
06022362726206606225283
34422343042442306245143
00477747000457705245343
51472251626275706245115
36777787786377555555555
00002068000000555555555
16462666666656555555555
52822252822222555555555
44474442742444555555555
50175751505555555555555
11112311112131555555555
81888888888441555555555
33434333303335555555555""".splitlines()
N, A, M, STAR = 23, 14, 9, 5
T = [list(map(int, row)) for row in ROWS]
assert len(T) == N and all(len(row) == N for row in T)
assert set(z for row in T for z in row) == set(range(M))
assert all(T[i][j] == T[j][i] for i,j in product(range(N), repeat=2))
assert all(T[i][j] == STAR for i,j in product(range(A,N), repeat=2))
H = [Counter(row) for row in T]
maxima = [(-1,None) for _ in range(3)]
hist = Counter()
for i,j in combinations(range(N),2):
    ca = Counter(T[i][:j]+T[i][j+1:])
    cb = Counter(T[j][:i]+T[j][i+1:])
    r = sum((ca&cb).values())
    assert r == sum((H[i]&H[j]).values())-1
    assert r < (N-1)//2, (i,j,r)
    typ = (i>=A)+(j>=A)
    maxima[typ] = max(maxima[typ], (r,(i,j)))
    hist[r] += 1
assert maxima == [(10,(11,13)),(10,(13,20)),(10,(21,22))]
assert sorted(hist.items()) == [(0,1),(1,4),(2,19),(3,24),(4,15),(5,18),(6,8),(7,17),(8,14),(9,35),(10,98)]
digest = sha256(bytes(z for row in T for z in row)).hexdigest()
assert digest == "3d8606e176626f3052ab53182aed61e0f2b3d721692a9dfaf359f3fef9aea8c4"
print("PASS", N, N*(N-1)//2, maxima, digest)
