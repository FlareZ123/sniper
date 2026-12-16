#!/usr/bin/env python3
"""Exact finite regression checks, not a proof of the analytic theorems."""
from fractions import Fraction as F
from math import comb


def weight(k, m):
    return F(m, m + 2) + F(k * (k - m) * (4 * m + 2), m * (m + 1) * (m + 2))


def coefficients(n, k):
    return [comb(k, m) * comb(n-k, k-m) if k-m <= n-k else 0 for m in range(k+1)]


def signed_weight(n, k):
    a = coefficients(n, k)
    return sum(((-1)**m * a[m] * weight(k,m) for m in range(2,k+1)), F(0))


def root_bound_check(n, k):
    # z0 = -(n^2-B)/B. All coefficients of B^k F(z0+x/B)
    # positive imply F(z)>0 for z>=z0; its negative real roots are
    # therefore all strictly below z0, i.e. p_i<B/n^2.
    b = 4*k*(n-k)
    a = n*n-b
    coeff = coefficients(n,k)
    power_a = [(-a)**j for j in range(k+1)]
    power_b = [b**j for j in range(k+1)]
    for j in range(k+1):
        assert sum(coeff[m]*comb(m,j)*power_a[m-j]*power_b[k-m] for m in range(j,k+1)) > 0, (n,k,j)


def exact_decomposition(n, k):
    a = coefficients(n,k)
    p0 = a[0]
    q = F(a[1],p0)
    assert q == F(k*k,n-2*k+1)
    # A(s)=F(-s)/F(0); integrate monomials exactly.
    A = [F((-1)**m*a[m],p0) for m in range(k+1)]
    j = -sum((A[m]*(F(1,m)+F(2,m+1)-F(3,m+2)) for m in range(1,k+1)),F(0))
    r1 = sum((x*(F(2,m+1)-F(6,m+2)) for m,x in enumerate(A)),F(0))
    r2 = sum((x*F(1,m+2) for m,x in enumerate(A)),F(0))
    rhs = (k*k-k+F(1,3))*q-k*k*j+k+k*r1+sum(A)-2*r2
    assert rhs == signed_weight(n,k)/p0, (n,k)


def main():
    roots=signs=upper=decomp=0
    for n in range(2,101):
        for k in range(1,n//2+1):
            root_bound_check(n,k); roots+=1
            if k>=2 and 5*k<=n:
                exact_decomposition(n,k); decomp+=1
    for n in range(2,301):
        for k in range(2,n//2+1):
            # p_max<2/3 when 12*k*(n-k)<=2*n^2.
            if 6*k*(n-k)<=n*n:
                assert signed_weight(n,k)>0, (n,k)
                signs+=1
        for c in range(n//12+1):
            k=n-c
            a=coefficients(n,k)
            kernel=sum((-1)**m*x for m,x in enumerate(a))
            s=signed_weight(n,k)
            assert (-1)**n*kernel>0, (n,c)
            assert abs(s/kernel-1)<=F(16*(c+1),n), (n,c)
            upper+=1
    print(f'PASS: {roots} exact root bounds; {signs} strict signs; {upper} relative upper bounds; {decomp} exact integral decompositions')

if __name__ == '__main__':
    main()
