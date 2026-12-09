"""Exact rational certificate, Python 3 standard library only."""
from fractions import Fraction as F
from itertools import combinations

r, p, a, b, c = F(17,30), F(1,28), F(1,4), F(3,10), F(12,25)
B = [[1,r,-2,-2,-2], [r,1,-p,0,-p], [-a,-a,1,r,r],
     [-b,0,r,1,r], [-c,-c,r,r,1]]

def det(A):
    A = [[F(x) for x in row] for row in A]
    result = F(1)
    for i in range(len(A)):
        j = next((j for j in range(i,len(A)) if A[j][i]), None)
        if j is None:
            return F(0)
        if j != i:
            A[i], A[j] = A[j], A[i]
            result = -result
        v = A[i][i]
        result *= v
        for j in range(i+1,len(A)):
            q = A[j][i]/v
            for k in range(i+1,len(A)):
                A[j][k] -= q*A[i][k]
            A[j][i] = F(0)
    return result

def minors(A,k):
    return [det([[A[i][j] for j in S] for i in S])
            for S in combinations(range(len(A)),k)]

def hurwitz(A):
    n = len(A)
    coeff = [F(1)] + [sum(minors(A,k)) for k in range(1,n+1)]
    H = [[coeff[2*j-i+1] if 0 <= 2*j-i+1 <= n else F(0)
          for j in range(n)] for i in range(n)]
    return coeff, [det([row[:k] for row in H[:k]]) for k in range(1,n+1)]

mins = [min(minors(B,k)) for k in range(1,6)]
assert mins == [1,F(1,25),F(13,4500),F(1859,135000),F(13401037,340200000)]
coeff, delta = hurwitz(B)
assert all(x > 0 for x in delta)
D = [200,1,1,500,10]
coeffD, deltaD = hurwitz([[D[i]*x for x in row] for i,row in enumerate(B)])
assert deltaD[3] == F(-464845648642735907280736997,300056400000)
assert deltaD[3] < 0
print('principal-minor minima:', [str(x) for x in mins])
print('det(sI+B):', [str(x) for x in coeff])
print('Hurwitz minors B:', [str(x) for x in delta])
print('det(sI+DB):', [str(x) for x in coeffD])
print('Hurwitz minors DB:', [str(x) for x in deltaD])
