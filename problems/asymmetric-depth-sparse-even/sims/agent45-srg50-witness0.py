"""Exact rank-36 negative certificate for Spence SRG50 input 0."""
from pathlib import Path
from itertools import combinations
base = Path(__file__).parent
A = list(map(int, (base / "agent45-srg50-0.dat").read_text().split()))
assert len(A)==50 and all(0<=a<2**50 for a in A)
for i in range(50):
    assert not (A[i]>>i&1) and A[i].bit_count()==21
    for j in range(i+1,50):
        e=A[i]>>j&1
        assert e==(A[j]>>i&1)
        assert (A[i]&A[j]).bit_count()==9-e
f=[tuple(map(int,x.split(":"))) for x in "1:18 3:16 4:36 5:6 6:19 7:34 8:24 9:48 10:32 11:12 12:31 13:43 14:25 15:2 17:3 18:27 21:9 22:29 24:33 25:0 28:47 29:23 32:30 33:28 35:40 36:4 37:39 39:38 40:26 41:49 42:41 43:20 44:15 45:8 46:7 47:45".split()]
assert len(f)==36 and len({i for i,j in f})==36 and len({j for i,j in f})==36
assert all(0<=i<50 and 0<=j<50 for i,j in f)
assert any(i!=j for i,j in f)
for (i,j),(k,l) in combinations(f,2):
    assert (A[i]>>k&1)==(A[j]>>l&1)
print("PASS: input 0 has rank-36 nonidentity partial isomorphism; D<=14")
