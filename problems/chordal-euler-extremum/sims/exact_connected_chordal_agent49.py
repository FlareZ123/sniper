#!/usr/bin/env python3
"""Finite arithmetic parts of the connected chordal |I(-1)| theorem.
No external libraries. Pareto pruning is exact for nonnegative objectives.
"""
N = 119
A = [0] * (N + 1)
A[0] = 1
for n in range(2, N + 1):
    A[n] = max((k-1)*A[n-k] for k in range(2, n+1))

def pareto(points):
    ans = []
    ymax = -1
    for p,q in sorted(set(points), reverse=True):
        if q > ymax:
            ans.append((p,q))
            ymax = q
    return ans

L = [[] for _ in range(N+1)]
L[0] = [(1,1)]
C = [0]*(N+1)
P = [0]*(N+1)
for n in range(2,N+1):
    C[n],P[n] = max(((k-2)*p+q,(k-2)*p)
                    for k in range(2,n+1) for p,q in L[n-k])
    L[n] = pareto(((j-1)*p,(j-2)*q)
                  for j in range(2,n+1) for p,q in L[n-j])
    if n>=3:
        assert 36*P[n]>=35*A[n-1], (n,C[n],P[n],A[n-1])

def formula(n):
    m=n-1
    q,r=divmod(m,5)
    if r==0:
        return 4**q,3**(q-1)
    t=5-r
    j=(m-4*t)//5
    assert j>=0
    return 3**t*4**j,2**(t-1)*3**j

for n in range(42,120):
    a,b=formula(n)
    assert a==A[n-1] and a+b==C[n], (n,a,b,C[n])
print('Finite deletion-rich lemma: n=3..119 PASS')
print('Eventual formula: n=42..119 PASS')
print('C(2),...,C(41):')
print(C[2:42])
print('n=17..41 exceptions to partition-optimal formula:')
print([(n,C[n],sum(formula(n))) for n in range(17,42) if C[n]!=sum(formula(n))])
