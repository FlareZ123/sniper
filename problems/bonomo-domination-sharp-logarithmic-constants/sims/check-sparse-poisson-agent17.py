"""Exact certificate for the sparse W_k factor 39/25; Python 3, stdlib only.

The table rows are lambda numerator, lambda denominator, 10*alpha,
20*beta, and 10^9 times mixture weight. No optimizer is required.
"""
from pathlib import Path
from math import factorial
from fractions import Fraction as F

D = 10**9
N = 200
J = 24
rows = [tuple(map(int, line.split())) for line in
        Path(__file__).with_name("sparse-poisson-agent17.tsv").read_text().splitlines()]
assert len(rows) == 121
assert all(0 < d <= l <= 3*d and 0 <= a <= 50 and
           0 <= b <= 20 and w >= 0 for l, d, a, b, w in rows)
assert sum(row[4] for row in rows) == D
assert D*5**25 <= 20*factorial(25)

def ceildiv(a, b):
    assert a >= 0 and b > 0
    return (a+b-1)//b

def terms(a, i):
    # Term j = J! * 2000^J * (a*i/2000)^j/j!.
    T = 2000
    return [factorial(J)//factorial(j)*(a*i)**j*T**(J-j)
            for j in range(J+1)]

def upper(i, row):
    l, d, a, b, w = row
    if l*i >= N*d:
        return 0
    if b == 0:
        return D
    r = ceildiv(20*(N*d-l*i), N*d*b)
    assert 1 <= r <= 20
    t = terms(a, i)
    return min(D, ceildiv(D*sum(t[:r]), sum(t))+20)

cost = sum(w*(ceildiv(D*l,d)+(D//200)*a*b)
           for l,d,a,b,w in rows)
assert 25*cost <= 39*D**2
worst = F(0)
for i in range(N):
    total = sum(row[4]*upper(i,row) for row in rows)
    assert 25*N*total <= 39*(N-i-1)*D**2, i
    if i < N-1:
        worst=max(worst,F(N*total,(N-i-1)*D**2))
print("PASS: 121 strategies, 200 intervals, exact rational arithmetic")
print("Cost upper bound:", float(F(cost,D**2)))
print("Worst interval factor:", float(worst))
