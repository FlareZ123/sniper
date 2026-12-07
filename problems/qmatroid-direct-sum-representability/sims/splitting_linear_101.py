"""Exact sufficient thresholds for the generalized simultaneous splitting theorem."""
from math import comb, factorial

# q, even truncation R, sufficient first height b.
CASES = [(3,56,194), (4,82,266), (5,116,367), (7,210,647),
         (8,266,816), (9,330,1008), (11,482,1465), (13,660,2001)]


def check(q, R, b):
    N = q**4 + q**2 + 1
    J = (N*q + q-2)//(q-1)
    T = R-1
    assert R >= 2 and R % 2 == 0 and b >= 2*T+1
    pn, pd = (q*q-1)**J, q**(2*J)
    # p0 is sufficient; no need to maximize with 4**(-N).
    assert 4*N**R*pd <= factorial(R)*(q*(q-1))**R*pn
    assert 32*comb(N+T,T)*(q*(q+1))**T*pd <= q**b*(q-1)**T*pn
    return N,J,T


if __name__ == '__main__':
    for q,R,b in CASES:
        print(q, R, b, check(q,R,b))
    print('All exact threshold checks PASS')
