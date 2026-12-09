"""Exact integer certificate for the complete representation cone."""
from bisect import bisect_right
from itertools import product

s = [0,19,23,28,31,38,47,51,57,62]
V = [[1,2,8,5,2,8,4,5,4],[1,2,10,6,2,10,5,6,5],[1,3,12,7,3,12,6,7,6],[1,3,13,8,3,13,7,8,7],[1,4,16,10,4,16,8,10,8],[2,4,20,12,5,20,10,12,10],[2,5,22,13,5,21,11,13,11],[2,6,24,14,6,24,12,15,12],[2,6,26,16,6,26,14,16,13]]
T = [[bisect_right(s, a+b)-1 for b in s] for a in s]
def sl(x):
    a,b,c,d,e,f,g,h,i = x
    return [2*a-e, a+c-f, g-a-d-1, a+e-h, f-2*b-1,
            b+c-g, i-b-e-1, h-2*c-1, 2*d-i]
assert sl(s[1:]) == [0]*9
for i,j,k in product(range(10), repeat=3):
    assert T[T[i][j]][k] == T[i][T[j][k]]
assert T[1][4] < T[2][3]
assert T[3][3] < T[T[1][1]][1]
assert T[T[2][2]][2] < T[4][4]
for j in range(9):
    d = [0]+[row[j] for row in V]
    assert sl([s[i]+d[i] for i in range(1,10)]) == [int(k==j) for k in range(9)]
    for i in range(1,10):
        assert d[i] >= d[i-1]
        for k in range(i,10):
            a=T[i][k]
            assert d[i]+d[k] >= d[a]
            if a<9:
                assert d[a+1] >= d[i]+d[k]
print("PASS: 1000 associativity triples, inverse and every homogeneous inequality on nine rays")
