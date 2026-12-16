#!/usr/bin/env python3
"""Independent reversed h*-calculation by interior lattice point counts.
Also exact finite arithmetic for the limiting entire-function certificate.
Only Python standard library. See companion manuscript for analytic proof.
"""
from fractions import Fraction
from math import comb, factorial


def row(k, m):
    a = [1]
    for i in range(1, m + 1):
        a.append(a[-1] * (k + i) // i)
    return a


def reversed_hstar(sizes):
    """Use Ehrhart reciprocity; no exterior Ehrhart count is used."""
    n = sum(sizes)
    codegree = max(max(sizes) + 1, n // 2 + 1)
    d = n + 1 - codegree
    max_total = n + 1
    unrestricted = row(n, max_total)
    blocks = [(a, row(a-1, max_total), row(n-a, max_total)) for a in sizes]
    interior = []
    for j in range(d + 1):
        t = codegree + j
        T = 2*t-1-n
        # All pairwise class-cap violations are disjoint after subtracting 1
        # from every coordinate: their required total exceeds T.
        z = unrestricted[T]
        for a,u,v in blocks:
            z -= sum(u[s]*v[T-s] for s in range(t-a, T+1))
        interior.append(z)
    coeff = [sum((-1)**i * comb(n+1,i) * interior[j-i] for i in range(j+1))
             for j in range(d+1)]
    assert coeff[-1] == 1 and coeff[0] > 0 and min(coeff) >= 0
    return coeff


def eval_integer(coeff, p, q):
    """Direct sum with cleared denominator, unlike Horner in author script."""
    d = len(coeff)-1
    return sum(a*p**j*q**(d-j) for j,a in enumerate(coeff))


def finite_certificate():
    R = reversed_hstar((3,561,600))
    assert len(R)==565 and R[0]==comb(601,37)
    assert R[-6:][::-1]==[1,340083,28815485040,1081372167992840,
                          22747969057601200050,305199074904140644867640]
    p,q = -120341,79524000
    dR=[j*R[j] for j in range(1,len(R))]
    ddR=[j*dR[j] for j in range(1,len(dR))]
    A,B,C=[eval_integer(a,p,q) for a in (R,dR,ddR)]
    assert (A>>14920,B>>14920,C>>14920)==(1240764685398,2476049,92488300)
    assert B*B<A*C
    print('Independent interior count: degree',len(R)-1,'Laguerre determinant negative')


def limit_certificate():
    c=lambda j: sum((Fraction(factorial(27),factorial(27+j+i)*factorial(j-i))
                     for i in range(min(2,j)+1)),Fraction(0))
    W=lambda k,j: (1,j,j*(j-1))[k]
    S=[sum((c(j)*(-292)**j*W(k,j) for j in range(51)),Fraction(0))
       for k in range(3)]
    assert 2*292*52**2 < 79*50*51**2
    err=2*51**2*292**51*c(51)
    assert err < Fraction(1,10**20)
    assert S[0]-err > Fraction(3,10**9)
    assert abs(S[1])+err < Fraction(3,10**7)
    assert S[2]-err > Fraction(5,10**5)
    assert Fraction(3,10**7)**2 < Fraction(3,10**9)*Fraction(5,10**5)
    print('Infinite family limit: F,zFprime,z2Fdoubleprime:',*[float(s) for s in S])
    print('All exact limit interval inequalities pass; tail < 1e-20')

if __name__=='__main__':
    finite_certificate()
    limit_certificate()
