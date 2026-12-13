"""Exact residual-tile countermodel; not an achievement-set construction."""
tile = [
    [0, 0, 2, 0, 0],
    [0, 1, 2, 1, 0],
    [2, 2, 0, 2, 2],
    [0, 1, 2, 1, 0],
    [0, 0, 2, 0, 0],
]
def t(i, j):
    return tile[i][j] if 0 <= i < 5 and 0 <= j < 5 else 0
def counts(i, j):
    return {(e,d): t(i-e,j-d) for e in (0,1) for d in (0,1)}
def f(i, j):
    return sum(counts(i,j).values())
def sign(i, j, axis):
    assert f(i,j) == 5
    zeros = sum(c for bits,c in counts(i,j).items() if bits[axis] == 0)
    return 1 if zeros >= 3 else -1
assert {f(i,j) for i in range(-1,7) for j in range(-1,7)} == {0,1,2,5}
for i in range(6):
    for j in range(6):
        if f(i,j) != 5: continue
        for axis in (0,1):
            s = sign(i,j,axis)
            ni,nj = (i+s,j) if axis == 0 else (i,j+s)
            assert f(ni,nj) == 5 and sign(ni,nj,axis) == -s
assert sign(3,3,0) == sign(3,3,1) == 1
assert sign(4,3,1) == -1
print("PASS: exact 0/1/2/5 tile spectrum, involutions, cross-sign change")
