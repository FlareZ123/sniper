"""Independent literal Hamming-distance replay of the original Q6 disproof."""
from itertools import product

V = tuple(product(range(2), repeat=6))
N = {v: {w for w in V if sum(a != b for a,b in zip(v,w)) == 1} for v in V}

def label(v):
    return sum(a << i for i,a in enumerate(v))

S = {v for v in V if 0x56a676c017bdb149 >> label(v) & 1}
assert len(S) == 32
assert sorted(map(label,S)) == [0,3,6,8,12,13,15,16,18,19,20,21,23,24,25,26,28,38,39,41,42,44,45,46,49,50,53,55,57,58,60,62]
expected = [[56], [59], [61], [52], [37], [47], [14], [4], [22], [2], [7], [5,31,35], [1,11,36], [32,33,40], [48], [17,34,54], [9,10,29,30,51], [27,43,63]]
B = set(S)
for i,r in enumerate(expected,1):
    F = {next(iter(N[u]-B)) for u in B if len(N[u]-B)==1}
    assert sorted(map(label,F)) == r
    assert F and not F & B
    B |= F
    assert (B == set(V)) == (i == 18)
    print(i, r, len(B))
print('PASS: all 18 rounds, complete first at round 18')
