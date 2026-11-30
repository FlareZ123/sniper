"""Exact certificate for the failure of the arm-only inequality."""
from itertools import combinations
Q = [[0,18,7,19,9],[18,0,19,7,13],[7,19,0,18,12],[19,7,18,0,14],[9,13,12,14,0]]
x = [2,4,4,3,2]
n = len(x)
assert all(Q[i][j] <= Q[i][k]+Q[k][j] for i in range(n) for j in range(n) for k in range(n))
W = sum(Q[i][j]*x[i]*x[j] for i,j in combinations(range(n),2))
def maximum(U, prefix=()):
    if len(prefix)==len(U):
        return sum(prefix)
    i = U[len(prefix)]
    cap = min([max(Q[i])+1]+[Q[i][j]+1-v for j,v in zip(U,prefix)])
    return max((maximum(U,prefix+(v,)) for v in range(1,cap+1)),default=-1)
ans = [max(maximum(U) for U in combinations(range(n),s)) for s in range(1,n+1)]
assert ans == [20,20,23,23,23]
assert W == 1238 > (sum(x)**2//4)*(max(ans)-1) == 1232
print("arm maxima",ans,"W",W,"arm-only upper",1232)
