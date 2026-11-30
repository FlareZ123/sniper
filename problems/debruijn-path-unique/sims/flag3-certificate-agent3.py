"""Exact arithmetic certificates: weighted construction and 3-vertex flag bound."""
from itertools import product, permutations
from fractions import Fraction
Q = [[454129,166667,37458,37458,-219961,-333333,166667,-74927,-219961],[166667,287454,-45876,45885,166667,-120791,-120791,-45876,-333333],[37458,-45876,29044,8414,-74927,-45876,45885,8414,37458],[37458,45885,8414,29044,37458,-45876,-45876,8414,-74927],[-219961,166667,-74927,37458,454129,166667,-333333,37458,-219961],[-333333,-120791,-45876,-45876,166667,287454,-120791,45885,166667],[166667,-120791,45885,-45876,-333333,-120791,287454,-45876,166667],[-74927,-45876,8414,8414,37458,45885,-45876,29044,37458],[-219961,-333333,37458,-74927,-219961,166667,166667,37458,454129]]
F = [list(map(int, row)) for row in ["221000000","220000000","222222202","221211000","221221200","221222202","221211200","221221212","111111110"]]
W = [89,66,65,63,80,65,63,240,269]
assert sum(W) == 1000
num = sum(W[i]*W[j]*W[k] for i,j,k in product(range(9),repeat=3)
          if F[i][j] < F[j][k])
assert num == 448167587
print("lower =", Fraction(num, sum(W)**3))
assert all(Q[i][j] == Q[j][i] for i,j in product(range(9),repeat=2))
A = [[Fraction(x) for x in row] for row in Q]
n = 0
while A:
    pivot = A[0][0]
    assert pivot > 0
    n += 1
    A = [[A[i][j]-A[i][0]*A[0][j]/pivot
          for j in range(1,len(A))] for i in range(1,len(A))]
print("positive pivots:", n)
arcs = [(i,j) for i,j in product(range(3),repeat=2) if i!=j]
orders = list(permutations(range(3)))
mx, ties = -10**20, 0
for values in product(range(3),repeat=6):
    f = dict(zip(arcs,values))
    def flag(i,j): return 3*f[i,j]+f[j,i]
    s = sum(1000000*(f[i,j] < f[j,k]) + Q[flag(i,j)][flag(i,k)]
            for i,j,k in orders)
    assert s <= 6*454129
    if s > mx: mx, ties = s, 1
    elif s == mx: ties += 1
assert mx == 6*454129 and ties == 3
print("729 cases, max =", mx, "ties =", ties, "upper =", Fraction(454129,1000000))
