"""Exact scalar regression for two permitted facets of a simplex.

All r and u^r are rational: choose r=p/q>=1, u=t^q, v=t^p.
This tests the analytic density bounds, not a proof over all real parameters.
"""
from fractions import Fraction as F
from math import comb, factorial


def integ(i, j, m, A, B):
    """Integral s^i(1-s)^j [A*s+B*(1-s)]^m ds, 0<=s<=1."""
    return sum((F(comb(m,k)*factorial(i+k)*factorial(j+m-k),
                  factorial(i+j+m+1))*A**k*B**(m-k)
                for k in range(m+1)), F(0))


def verify(m, r, u, v):
    q = (1-v)/(1-u)
    assert 1 <= q <= r
    if r > 1:
        h = (1-1/q)/(1-1/r)
        assert u < h <= 1
    else:
        assert u == v and q == 1
    # Normalizing K/U and K/V cancels separately.
    A = integ(1,0,m,F(1),r)
    B = integ(0,1,m,1/r,F(1))
    DA = v*(integ(2,0,m-1,F(1),q)+r*integ(1,1,m-1,F(1),q))
    DB = u*(integ(1,1,m-1,1/q,F(1))/r+integ(0,2,m-1,1/q,F(1)))
    assert DA < A and DB < B
    n = m+1
    J = integ(0,0,n,F(1),r)
    assert A+r**n*B == J
    assert J == sum(r**j for j in range(n+1))/F(n+1)


def main():
    count=0
    for m in range(1,11):
        for p in range(1,10):
            for q in range(1,p+1):
                for t in (F(1,10), F(1,3), F(1,2), F(2,3), F(9,10), F(99,100)):
                    verify(m,F(p,q),t**q,t**p)
                    count+=1
    print(f'PASS: {count} exact rational parameter cases; density and polynomial identities.')


if __name__ == '__main__':
    main()
