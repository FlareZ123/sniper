"""Exact arithmetic for the rank-two simultaneous splitting bound.
The proofs of the vector-space and probabilistic statements are in the manuscript.
"""
from math import comb, factorial

# q, even truncation R, sufficient first height b.
CASES = [(3,56,324), (4,82,479), (5,116,683), (7,210,1243),
         (8,266,1579), (9,330,1962), (11,482,2871), (13,660,3938)]

def check(q, R, b):
    N = q**4 + q**2 + 1
    J = (N*q + q-2)//(q-1)
    T = R-1
    assert R >= 2 and R % 2 == 0 and b >= 4*T
    pn, pd = (q*q-1)**J, q**(2*J)
    assert 4*N**R*pd <= factorial(R)*(q*(q-1))**R*pn
    assert 32*comb(N+T,T)*pd <= q**(b-4*T)*pn
    return N,J,T

if __name__ == '__main__':
    for q,R,b in CASES:
        print(q, R, b, check(q,R,b))
    print('All exact threshold checks PASS')
