#!/usr/bin/env python3
"""Exact arithmetic checks for the shifted geometric-node coefficient lemma.
The analytic proof gives the infinite-dimensional result; finite checks do not replace it.
"""
from fractions import Fraction as F
from math import prod


def poch(p, n):
    return prod((1-p**j for j in range(1, n+1)), start=F(1))


def mul_linear(poly, a, b):
    out = [F(0)]*(len(poly)+1)
    for i, t in enumerate(poly):
        out[i] += a*t
        out[i+1] += b*t
    return out


def cardinal(q, c, K, j, N):
    nodes = [c*q**(K+l) for l in range(N+1)]
    z = [F(1)]
    for l, x in enumerate(nodes):
        if l != j:
            z = mul_linear(z, -x/(nodes[j]-x), F(1)/(nodes[j]-x))
    return z


def check():
    count = 0
    for q in [F(3,2), F(2), F(3), F(16)]:
        p = 1/q
        for c, v in [(F(2), F(1)), (F(1), F(3,2)), (F(1), F(1))]:
            D = v/c
            for s in [0,1]:
                for N in range(1,9):
                    for i in range(N+1):
                        K = i+s
                        for j in range(N+1):
                            coeff = cardinal(q,c,K,j,N)
                            assert abs(coeff[0]) == p**(j*(j+1)//2)/(poch(p,j)*poch(p,N-j))
                            ub = abs(coeff[0])*p**(K*i+i*(i-1)//2)/(c**i*poch(p,i))
                            assert abs(coeff[i]) <= ub
                            k = K+j
                            d = k-2*i
                            m = s+2*i
                            # Squared normalized coefficient bound with Lmax=C0=1.
                            lhs = v**m*q**(m*(m-1)//2)*ub**2/(c**s*D**k*q**(s*k)*p**(k*(k+1)//2))
                            rhs = D**(s-d)*p**(d*(d+1-2*s)//2)/(poch(p,j)*poch(p,N-j)*poch(p,i))**2
                            assert lhs == rhs
                            count += 1
    # q=16, x=1,a=b=15,y=0: exact sufficient gap and removal certificate.
    h=F(14,15); U=1/h
    G=2+2*F(1,4)/(1-F(1,16))
    B=1+2*(F(1,4)*(1+F(1,4))/(1-F(1,4))**3-F(1,4))
    gap=F(1,2)*h**9/G**2
    t_upper=F(3,2)  # log(16)/2=2log(2)<3/2
    eps=F(1,160)
    assert 2*U*t_upper*B*eps < gap
    print(f'{count} exact cardinal coefficient/exponent checks passed')
    print(f'Certified q=16,x=1,a=b=15: alpha >= {1+eps}; gap >= {gap}')


if __name__ == '__main__':
    check()
