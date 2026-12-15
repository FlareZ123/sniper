"""Independent exact rational witness and rank-nine lifting checks (stdlib only)."""
from fractions import Fraction
from pathlib import Path
import re
import sys
ROOT = Path(__file__).parent
M = [list(map(int, x)) for x in (ROOT / 'rank8_witness20.txt').read_text().splitlines()]
assert len(M) == 26 and all(len(r) == 22 and set(r) <= {0, 1} for r in M)
if len(sys.argv) > 1:
    source = Path(sys.argv[1]).read_text()
    assert [''.join(map(str, r)) for r in M] == re.findall(r'^"([01]{22})",?$', source, flags=re.M)
def eliminate(rows):
    a = [list(map(Fraction, r)) for r in rows]
    if not a:
        return 0, Fraction(1)
    n, m = len(a), len(a[0])
    rank, d = 0, Fraction(1)
    for j in range(m):
        k = next((i for i in range(rank,n) if a[i][j]), None)
        if k is None:
            continue
        if k != rank:
            a[k], a[rank] = a[rank], a[k]
            d = -d
        p = a[rank][j]
        d *= p
        a[rank] = [x/p for x in a[rank]]
        for i in range(rank+1,n):
            c = a[i][j]
            if c:
                a[i] = [x-c*y for x,y in zip(a[i],a[rank])]
        rank += 1
        if rank == n:
            break
    return rank, d if n == m and rank == n else Fraction(0)
def rank(a): return eliminate(a)[0]
def minor(rows, cols): return eliminate([[M[i][j] for j in cols] for i in rows])[1]
J = (0,1,2,3,4,5,7,10)
assert rank(M) == 8 and minor((0,1,2,3,4,5,7,13), J) == 1
assert all(sum(row) > 1 for row in M)  # no isolated support edge
for ids, cap, r_basis, c_basis, det in [
    ([1,8,9,10,16,17,18,24], 6, [1,8,9,10,16,18], [0,1,2,3,4,7], 1),
    ([2,3,8,11,14,17,23], 5, [2,3,8,11,14], [0,1,2,4,5], -1),
]:
    red = [M[i] for i in ids]
    blue = [M[i] for i in range(26) if i not in ids]
    assert rank(red) == cap and rank(blue) == 7
    assert minor(r_basis,c_basis) == det
    print('EXACT asymmetric row ranks', cap, 7, 'red rows', ids)
ids = [1,8,9,10,16,17,18,24]
A = [r[:] if i in ids else [0]*22 for i,r in enumerate(M)]
B = [r[:] if i not in ids else [0]*22 for i,r in enumerate(M)]
A = [r+[0] for r in A]+[[0]*22+[1]]
B = [r+[0] for r in B]+[[0]*23]
assert rank(A) == rank(B) == 7
assert all(a+b in (0,1) for ar,br in zip(A,B) for a,b in zip(ar,br))
print('PASS rank 8 and explicit balanced rank-7 split of isolated-edge lift')
