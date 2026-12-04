#!/usr/bin/env python3
"""Literal rank-free certificate, independent of the F64 search implementation."""
from itertools import product

# F4 digits 0,1,w,w+1, w*w=w+1. Packed columns in base 4, low digit first.
G = (
    ((5,17,19,69,296), (20,31,121,303,438), (11,39,264,440,842),
     (64,918,266,726,900), (256,889,151,19,695)),
    ((5,17,48,85,281), (20,31,108,265,413), (11,39,299,423,894),
     (64,671,773,175,130), (256,404,230,107,711)),
)
T = ((0,0,0,0), (0,1,2,3), (0,2,3,1), (0,3,1,2))
D = [tuple((v >> (2*i)) & 3 for i in range(5)) for v in range(1024)]
S = [[sum(T[a][x] << (2*i) for i,x in enumerate(d)) for d in D]
     for a in range(4)]
assert len(set(S[2])) == 1024 and len(set(S[3])) == 1024
for a,b,c in product(range(4), repeat=3):
    assert T[a][T[b][c]] == T[T[a][b]][c]
    assert T[a][b ^ c] == T[a][b] ^ T[a][c]

def mat(g,p):
    a,b,c,d,e = D[p]
    return tuple(S[a][g[0][j]] ^ S[b][g[1][j]] ^ S[c][g[2][j]] ^
                 S[d][g[3][j]] ^ S[e][g[4][j]] for j in range(5))

def image(m):
    # Enumerate literal evaluations in all 1024 input directions.
    v = [0]
    for c in m:
        v = [x ^ S[a][c] for a in range(4) for x in v]
    return v

for i,g in enumerate(G,1):
    mats = [mat(g,p) for p in range(1024)]
    assert len(set(mats)) == 1024 and mats[0] == (0,)*5
    counts = [0,0]
    for p,m in enumerate(mats):
        vals = image(m)
        if p:
            assert len(set(vals)) == 1024, (i,p,m)
        # C is span of coordinates 0,1; U0 is span of coordinates 0,1,2.
        z = sum(x < 64 for x in vals[:16])
        assert z == (16 if p < 64 else 1), (i,p,z)
        counts[p >= 64] += 1
    assert counts == [64,960]
    print(f'witness {i}: 1023 invertible combinations; 64 low and 960 disjoint graphs; PASS')
