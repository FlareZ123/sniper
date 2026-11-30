"""Exact certificate for integer-ratio classification. Python standard library only."""
from fractions import Fraction as Q
from itertools import product

v = [(Q(5),Q(7),Q(5)),
     (Q(-3,2),Q(-11,6),Q(-3,2)),
     (Q(-19,20),Q(-21,20),Q(-19,20)),
     (Q(-3,5),Q(-3,5),Q(-3,5))]
def value(digits):
    total = Q(0)
    for k in range(1,5):
        term = Q((1,0,-1)[digits[k]])
        for j in range(k):
            term *= v[k-1-j][digits[j]]
        total += term
    return total
F = [value(d) for d in product(range(3),repeat=5)]
N = len(F)
assert N == 243 and all(F[i] == -F[N-1-i] for i in range(N))
def at(i):
    return F[i] if 0 <= i < N else Q(0)
Y = sum(x*x for x in F)/N
D = sum((at(i)-at(i-N//3))**2 for i in range(N+N//3))/N
C = sum(F[i]*F[i//3] for i in range(N))/N
S = 2*Y+27*D+24*C
assert S == Q(-313393,40500)
print("S_3 =", S)

def matrix(lo,hi,l):
    lo,hi = Q(lo),Q(hi)
    c=(4*lo-2)/lo**3
    q=1-2/lo
    k=(4*hi-Q(1,2))/hi**3
    A=[[Q(0) for _ in range(l+1)] for _ in range(l+1)]
    for j in range(l-1):
        A[j][j]+=1
        A[j+1][j+1]+=1
        A[j][j+1]-=1
        A[j+1][j]-=1
    for j in range(l):
        A[j][j]-=c
    for j,sgn in [(0,1),(l-1,-1)]:
        A[j][j]+=q
        A[j][l]+=q*sgn/2
        A[l][j]+=q*sgn/2
        A[l][l]+=q/4
    A[l][l]+=l*k
    return A

def pivots(A):
    for i in range(len(A)):
        p=A[i][i]
        assert p>0, (i,p)
        yield p
        for j in range(i+1,len(A)):
            for k in range(i+1,len(A)):
                A[j][k]-=A[j][i]*A[i][k]/p
cases=[(4,4,4)]
for lo,hi in [(Q(9,2),5)]+[(i,i+1) for i in range(5,17)]:
    cases.extend([(lo,hi,hi-1),(lo,hi,hi)])
m=min(p for lo,hi,l in cases for p in pivots(matrix(lo,hi,l)))
assert len(cases)==27 and m==Q(2625,1051424)
print("27 positive-definite rational checks; minimum pivot =",m)
