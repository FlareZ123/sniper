"""Exact finite split-graph checks for the closed-neighbourhood activity inequality.

Proof is analytic; this is regression only. Reproduce the 5050 labelled
incidence matrices and 10100 exact integer-activity cases used by Agent 31.
"""
from fractions import Fraction
from itertools import product

def test(c, a, mask, weights):
    n = c+a
    adj = [0]*n
    for i in range(c):
        for k in range(c):
            if k != i:
                adj[i] |= 1 << k
        for j in range(a):
            if mask & (1 << (i*a+j)):
                adj[i] |= 1 << (c+j)
                adj[c+j] |= 1 << i
    z = m = 0
    for S in range(1 << n):
        if any((S >> i) & 1 and adj[i] & S for i in range(n)):
            continue
        w = 1
        for i in range(n):
            if (S >> i) & 1:
                w *= weights[i]
        z += w
        m += S.bit_count()*w
    bound = sum(Fraction(weights[i], 1+sum(
        weights[j] for j in range(n) if j==i or ((adj[i] >> j)&1)))
        for i in range(n))
    mu = Fraction(m,z)
    cluster = all((adj[i] | (1 << i)) == (adj[j] | (1 << j))
                  for i in range(n) for j in range(n) if (adj[i] >> j)&1)
    assert mu >= bound, (c,a,mask,weights,mu,bound)
    assert (mu==bound)==cluster, (c,a,mask,weights)

if __name__ == "__main__":
    count = 0
    for c,a in product(range(1,4),range(1,5)):
        for mask in range(1 << (c*a)):
            test(c,a,mask,[1]*(c+a))
            test(c,a,mask,[1+2*i for i in range(c)]+[2+3*j for j in range(a)])
            count += 1
    print(f"PASS: {count} incidence matrices, {2*count} exact activity cases")
