#!/usr/bin/env python3
"""Finite diagnostics for the analytic constant-alphabet theorem."""
from itertools import product


def count(r, d):
    p = [1] + [0] * r
    for j in range(1, r):
        if j != d:
            for k in range(r, j - 1, -1):
                p[k] += p[k-j]
    return p[r]


def phase(r):
    if r in (4, 5, 6):
        return {4: 2, 5: 1, 6: 5}[r]
    return next(r-d for d in (r-1, r-3) if count(r,d) % 2)


def a(i,j,r,h):
    return (2*(2 if i % r == h else 1)) // (2 if (i-j)%r == h else 1)


for r in range(4, 401):
    h = phase(r)
    assert count(r, r-h) % 2 == 1
    assert all(a(i,j,r,h) in (1,2,4) for i in range(r) for j in (1,r-1,r,r+1))
print('PASS: subset parity and coefficient alphabet, r=4..400')

cases = 0
for r in range(4, 13):
    h = phase(r)
    m = r+1
    u = [1]*m
    for n in range(m, 4*m*r):
        u.append(2*sum(u[-m:]))
    q = [x*(2 if i % r == h else 1) for i,x in enumerate(u)]
    assert all(q[n] == sum(a(n,j,r,h)*q[n-j] for j in range(1,m+1)) for n in range(m,len(q)))
    # Enumerate only odd-product choices: each row chooses lag zero or its
    # unique odd positive lag <= r. Compare actual and source conditions.
    opts = [[0] + [j for j in range(1,r+1) if a(i,j,r,h)%2] for i in range(r)]
    source = actual = 0
    for t in product(*opts):
        if sum(t) != r:
            continue
        sig = [(i-j)%r for i,j in enumerate(t)]
        source += all(s != sig[0] for s in sig[1:])
        actual += len(set(sig)) == r
    assert source == count(r,r-h) and source%2 == 1 and actual == 0
    cases += 1
print(f'PASS: exact recurrence and direct tuple enumeration in {cases} cases')
