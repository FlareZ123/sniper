"""Exact rational certificate for the planar ellipse convexity threshold."""
from fractions import Fraction as F
from math import comb

def bounds(p, q, J):
    assert p > q > 0 and J >= 1
    e = F(p*p-q*q, p*p+q*q)
    factors = [F(1)]
    for k in range(1, J+1):
        m = 2*k
        A, B = (p+q)**m, (p-q)**m
        factors.append(F(p*q*m*(A+B)-p*p*(A-B), q*q*(A-B)))
    b, ep, s = F(1, 2), e, F(0)
    for j in range(1, J+1):
        mean = sum(F(comb(j, (j-k)//2)*(1 if k==0 else 2), 2**j)
                   * factors[k] for k in range(j % 2, j+1, 2))
        s += b * ep * mean
        b *= F(2*j-1, 2*(j+1))
        ep *= e
    tail = e**(J+1)*(1/(1-e)+F(4,3)*(F(J+1)/(1-e)+e/(1-e)**2))
    return s, s+tail

if __name__ == "__main__":
    for p, q, J, below in [(3,1,60,True), (31,10,60,False),
                           (30867,10000,100,True), (30869,10000,100,False)]:
        lo, hi = bounds(p,q,J)
        assert hi < 1 if below else lo > 1
        print(f"{p}/{q}, J={J}: exact {'upper < 1' if below else 'lower > 1'}; display [{float(lo):.12f}, {float(hi):.12f}]")
