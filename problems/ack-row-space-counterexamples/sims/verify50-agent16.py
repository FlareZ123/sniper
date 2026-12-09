"""Exact certificate for a 50-vertex, rank-14 ACK counterexample.
Run Python 3; no dependencies, SAT solver, or floating point required.
Masks are little endian: bit i is coordinate i (0 <= i < 14).
"""
from fractions import Fraction
from math import lcm

BASE = [10520,11792,1544,6165,14923,5120,11408,3392,1665,8470,14822,5339,3128,1619]
EXTRA = [24,31,567,1040,1160,1288,1689,2057,2340,2364,2376,2565,4171,4679,5144,5867,6196,7248,7496,8650,10496,10664,11656,12951,13259,13462,13770,14352,14359,14678,14846,15047,15488,15512,16017,16040]
r = len(BASE)
S = BASE + EXTRA
assert len(S) == 50 and len(set(S)) == len(S)
assert all(0 < x < 1<<r for x in S)
def vec(x): return [(x>>i)&1 for i in range(r)]
A = [vec(x) for x in BASE]
assert all(A[i][i] == 0 and A[i][j] == A[j][i] for i in range(r) for j in range(r))
# Exact Gauss-Jordan on [A|I]; nonzero pivot in each column proves invertibility.
M = [[Fraction(x) for x in row] + [Fraction(i==j) for j in range(r)] for i,row in enumerate(A)]
for j in range(r):
    p = next(i for i in range(j,r) if M[i][j])
    M[j],M[p] = M[p],M[j]
    M[j] = [x/M[j][j] for x in M[j]]
    for i in range(r):
        if i != j:
            v = M[i][j]
            M[i] = [a-v*b for a,b in zip(M[i],M[j])]
assert all(M[i][j] == (i==j) for i in range(r) for j in range(r))
d = lcm(*(x.denominator for row in M for x in row[r:]))
B = [[int(d*x) for x in row[r:]] for row in M]
assert all(sum(A[i][k]*B[k][j] for k in range(r)) == d*(i==j) for i in range(r) for j in range(r))
assert all(B[i][j]==B[j][i] for i in range(r) for j in range(r))
weights = [[sum(B[i][j]*v for j,v in enumerate(vec(s))) for i in range(r)] for s in S]
def pairing(w,x): return sum(t for i,t in enumerate(w) if (x>>i)&1)
G = [[pairing(w,x) for x in S] for w in weights]
assert all(G[i][i] == 0 and G[i][j] == G[j][i] and G[i][j] in (0,d) for i in range(len(S)) for j in range(len(S)))
# The first r coordinates of row w are the prescribed mask, so rows are distinct.
assert all(G[i][:r] == [d*v for v in vec(s)] for i,s in enumerate(S))
# Exact exhaustive row-space intersection: all 2^14 base-coordinate projections.
allowed = {x for x in range(1<<r) if all(pairing(w,x) in (0,d) for w in weights[r:])}
assert allowed == {0,*S}
# Connectivity and diameter are ancillary, not needed for the counterexample.
maxdist = 0
for u in range(len(S)):
    seen={u:0}; q=[u]
    for v in q:
        for w,a in enumerate(G[v]):
            if a and w not in seen:seen[w]=seen[v]+1;q.append(w)
    assert len(seen)==len(S)
    maxdist=max(maxdist,max(seen.values()))
print(f'order={len(S)} rank={r} edges={sum(map(sum,G))//(2*d)} diameter={maxdist} denominator={d} allowed={len(allowed)} tested={1<<r}')
